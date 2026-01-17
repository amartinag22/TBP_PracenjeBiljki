DROP TRIGGER IF EXISTS trg_log_dogadaj ON dogadaj;
DROP TRIGGER IF EXISTS trg_biljka_povijest ON biljka;

DROP FUNCTION IF EXISTS fn_log_dogadaj();
DROP FUNCTION IF EXISTS fn_spremi_povijest_biljke();

DROP TABLE IF EXISTS dnevnik_dogadaja CASCADE;
DROP TABLE IF EXISTS dogadaj CASCADE;
DROP TABLE IF EXISTS slika CASCADE;
DROP TABLE IF EXISTS biljeska CASCADE;
DROP TABLE IF EXISTS biljka_povijest CASCADE;
DROP TABLE IF EXISTS biljka CASCADE;

DROP TYPE IF EXISTS tip_dogadaja;
DROP TYPE IF EXISTS stanje_biljke;
