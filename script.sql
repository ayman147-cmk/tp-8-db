USE universite;
EXPLAIN SELECT * FROM EXAMEN WHERE score > 15;
CREATE INDEX idx_score_examen ON EXAMEN(score);
EXPLAIN SELECT * FROM EXAMEN WHERE score > 15;	
ALTER TABLE INSCRIPTION ADD INDEX idx_dt_inscr (date_inscription);