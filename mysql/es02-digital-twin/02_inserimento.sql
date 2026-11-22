USE digital_twin;

INSERT INTO ponte (nome, localita, anno_costruzione)
VALUES
('Ponte ferroviario Milano', 'Milano', 1995),
('Ponte ferroviario Torino', 'Torino', 2008);

INSERT INTO sensore (tipo, posizione, data_installazione, id_ponte)
VALUES
('Accelerometro', 'Centro ponte', '2026-09-15', 1),
('Temperatura', 'Lato nord', '2026-09-15', 1),
('Estensimetro', 'Pilastro principale', '2026-10-01', 2);

INSERT INTO misurazione (valore, data_ora, unita_misura, id_sensore)
VALUES
(0.35, '2026-11-16 10:00:00', 'm/s2', 1),
(0.42, '2026-11-16 11:00:00', 'm/s2', 1),
(18.50, '2026-11-16 10:00:00', 'C', 2),
(19.20, '2026-11-16 11:00:00', 'C', 2),
(2.15, '2026-11-16 10:00:00', 'mm', 3);

INSERT INTO manutenzione (data_intervento, descrizione, costo, id_ponte)
VALUES
('2026-10-10', 'Controllo struttura del ponte', 1200.00, 1),
('2026-11-05', 'Verifica dei sensori installati', 450.00, 2);
