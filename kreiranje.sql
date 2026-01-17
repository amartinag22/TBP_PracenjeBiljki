CREATE TYPE stanje_biljke AS ENUM ('kriticno', 'zdrava', 'uvenula');
CREATE TYPE tip_dogadaja AS ENUM ('zalijevanje', 'gnojenje', 'presadivanje');

CREATE TABLE biljka (
    biljka_id SERIAL PRIMARY KEY,
    naziv TEXT NOT NULL,
    vrsta TEXT NOT NULL,
    datum_sadnje DATE NOT NULL,
    visina_cm NUMERIC(6,2) NOT NULL,
    stanje stanje_biljke NOT NULL,
    created_at TIMESTAMP DEFAULT now()
);

CREATE TABLE biljeska (
    biljeska_id SERIAL PRIMARY KEY,
    biljka_id INT NOT NULL REFERENCES biljka(biljka_id) ON DELETE CASCADE,
    sadrzaj TEXT,
    azurirano TIMESTAMP DEFAULT now(),
    CONSTRAINT uq_biljeska_biljka UNIQUE (biljka_id)
);

CREATE TABLE slika (
    slika_id SERIAL PRIMARY KEY,
    biljka_id INT NOT NULL REFERENCES biljka(biljka_id) ON DELETE CASCADE,
    opis TEXT,
    putanja TEXT NOT NULL,
    dodano TIMESTAMP DEFAULT now(),
    CONSTRAINT slika_biljka_id_unique UNIQUE (biljka_id)
);

CREATE TABLE dogadaj (
    dogadaj_id SERIAL PRIMARY KEY,
    biljka_id INT NOT NULL REFERENCES biljka(biljka_id) ON DELETE CASCADE,
    tip tip_dogadaja NOT NULL,
    opis TEXT,
    dogadaj_vrijeme TIMESTAMP DEFAULT now()
);

CREATE TABLE dnevnik_dogadaja (
    dnevnik_id SERIAL PRIMARY KEY,
    tip TEXT NOT NULL,
    referenca_id INT,
    poruka TEXT,
    zapisano TIMESTAMP DEFAULT now()
);

CREATE TABLE biljka_povijest (
    povijest_id SERIAL PRIMARY KEY,
    biljka_id INT NOT NULL REFERENCES biljka(biljka_id) ON DELETE CASCADE,
    naziv TEXT NOT NULL,
    vrsta TEXT NOT NULL,
    visina_cm NUMERIC(6,2) NOT NULL,
    stanje stanje_biljke NOT NULL,
    valid_from TIMESTAMP NOT NULL,
    valid_to TIMESTAMP,
    CONSTRAINT biljka_povijest_check CHECK (valid_to IS NULL OR valid_to > valid_from)
);

CREATE OR REPLACE FUNCTION fn_spremi_povijest_biljke()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE biljka_povijest
    SET valid_to = now()
    WHERE biljka_id = NEW.biljka_id
      AND valid_to IS NULL;

    INSERT INTO biljka_povijest (
        biljka_id, naziv, vrsta, visina_cm, stanje, valid_from
    )
    VALUES (
        NEW.biljka_id, NEW.naziv, NEW.vrsta, NEW.visina_cm, NEW.stanje, now()
    );

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_biljka_povijest
AFTER INSERT OR UPDATE ON biljka
FOR EACH ROW
EXECUTE FUNCTION fn_spremi_povijest_biljke();

CREATE OR REPLACE FUNCTION fn_log_dogadaj()
RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO dnevnik_dogadaja (tip, referenca_id, poruka)
    VALUES ('DOGADAJ', NEW.dogadaj_id, NEW.opis);
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_log_dogadaj
AFTER INSERT ON dogadaj
FOR EACH ROW
EXECUTE FUNCTION fn_log_dogadaj();

INSERT INTO biljka (naziv, vrsta, datum_sadnje, visina_cm, stanje)
VALUES
('Bosiljak', 'Ocimum basilicum', '2024-03-01', 12.5, 'zdrava'),
('Aloe', 'Aloe vera', '2024-02-15', 25.0, 'zdrava'),
('Kaktus', 'Cactaceae', '2023-11-10', 8.0, 'kriticno');

INSERT INTO biljeska (biljka_id, sadrzaj)
VALUES
(1, 'Dobro napreduje'),
(2, 'Treba manje vode'),
(3, 'Premjestiti na svjetlo');

INSERT INTO slika (biljka_id, opis, putanja)
VALUES
(1, 'Bosiljak u tegli', 'C:\BiljkeSlike\bosiljak.jpg'),
(2, 'Aloe na prozoru', 'C:\BiljkeSlike\aloe.jpg'),
(3, 'Kaktus mali', 'C:\BiljkeSlike\kaktus.jpg');

INSERT INTO dogadaj (biljka_id, tip, opis)
VALUES
(1, 'zalijevanje', 'Zaliven ujutro'),
(2, 'gnojenje', 'Dodano gnojivo'),
(3, 'presadivanje', 'Presadjen u vecu teglu');
