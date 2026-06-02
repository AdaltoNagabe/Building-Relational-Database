-- Gerado por Oracle SQL Developer Data Modeler 24.3.1.351.0831
--   em:        2026-06-02 14:51:47 BRT
--   site:      Oracle Database 11g
--   tipo:      Oracle Database 11g



DROP TABLE piloto CASCADE CONSTRAINTS 
;

DROP TABLE piloto_veiculo CASCADE CONSTRAINTS 
;

DROP TABLE plano_voo CASCADE CONSTRAINTS 
;

DROP TABLE restricao_espaco CASCADE CONSTRAINTS 
;

DROP TABLE rota CASCADE CONSTRAINTS 
;

DROP TABLE rota_restricao CASCADE CONSTRAINTS 
;

DROP TABLE telemetria CASCADE CONSTRAINTS 
;

DROP TABLE tipo_veiculo CASCADE CONSTRAINTS 
;

DROP TABLE veiculo CASCADE CONSTRAINTS 
;

DROP TABLE veiculo_especificacao CASCADE CONSTRAINTS 
;

DROP TABLE veiculo_telemetria CASCADE CONSTRAINTS 
;

DROP TABLE zn_rodoaeroportuaria CASCADE CONSTRAINTS 
;

DROP TABLE zona_restricao CASCADE CONSTRAINTS 
;

-- predefined type, no DDL - MDSYS.SDO_GEOMETRY

-- predefined type, no DDL - XMLTYPE

CREATE TABLE piloto 
    ( 
     id_piloto         NUMBER (10)  NOT NULL , 
     nome              VARCHAR2 (100 CHAR) , 
     empresa           VARCHAR2 (100 CHAR) , 
     nivel_autorizacao NUMBER (1) , 
     licenca           VARCHAR2 (50 CHAR) 
    ) 
;

ALTER TABLE piloto 
    ADD CONSTRAINT piloto_PK PRIMARY KEY ( id_piloto ) ;

CREATE TABLE piloto_veiculo 
    ( 
     piloto_id_piloto   NUMBER (10)  NOT NULL , 
     veiculo_id_veiculo NUMBER (10)  NOT NULL 
    ) 
;

ALTER TABLE piloto_veiculo 
    ADD CONSTRAINT Relation_3_PK PRIMARY KEY ( piloto_id_piloto, veiculo_id_veiculo ) ;

CREATE TABLE plano_voo 
    ( 
     id_plano           NUMBER (10)  NOT NULL , 
     coord_origem       NUMBER (20) , 
     coord_destino      NUMBER (20) , 
     dt_partida         DATE , 
     hora_partida       DATE , 
     dt_chegada         DATE , 
     hora_chegada       DATE , 
     status             VARCHAR2 (10 CHAR) , 
     veiculo_id_veiculo NUMBER (10)  NOT NULL 
    ) 
;

ALTER TABLE plano_voo 
    ADD CONSTRAINT plano_voo_PK PRIMARY KEY ( id_plano ) ;

CREATE TABLE restricao_espaco 
    ( 
     id_restricao   NUMBER (10)  NOT NULL , 
     tipo_restricao VARCHAR2 (50 CHAR) , 
     coordenadas    VARCHAR2 (20 CHAR) , 
     teto_bloqueio  NUMBER (20,2) , 
     piso_bloqueio  NUMBER (20,2) , 
     dt_inicio      DATE , 
     hora_inicio    DATE , 
     dt_fim         DATE , 
     hora_fim       DATE , 
     status         VARCHAR2 (10 CHAR) 
    ) 
;

ALTER TABLE restricao_espaco 
    ADD CONSTRAINT restricao_espaco_PK PRIMARY KEY ( id_restricao ) ;

CREATE TABLE rota 
    ( 
     id_rota     NUMBER (10) , 
     nome_rota   VARCHAR2 (50 CHAR) , 
     tipo_rota   VARCHAR2 (50 CHAR) , 
     camada_zona VARCHAR2 (10 CHAR) , 
     status      VARCHAR2 (10 CHAR) , 
     rota_ID     NUMBER  NOT NULL 
    ) 
;

ALTER TABLE rota 
    ADD CONSTRAINT rota_PK PRIMARY KEY ( rota_ID ) ;

CREATE TABLE rota_restricao 
    ( 
     rota_rota_ID                  NUMBER  NOT NULL , 
     restricao_espaco_id_restricao NUMBER (10)  NOT NULL 
    ) 
;

ALTER TABLE rota_restricao 
    ADD CONSTRAINT Relation_8_PK PRIMARY KEY ( rota_rota_ID, restricao_espaco_id_restricao ) ;

CREATE TABLE telemetria 
    ( 
     id_telemetria     NUMBER (10)  NOT NULL , 
     dt_registro       DATE , 
     coord_registro    VARCHAR2 (20 CHAR) , 
     altitude          NUMBER (10,2) , 
     velocidade        NUMBER (10,2) , 
     nivel_combustivel NUMBER (10,2) 
    ) 
;

ALTER TABLE telemetria 
    ADD CONSTRAINT telemetria_PK PRIMARY KEY ( id_telemetria ) ;

CREATE TABLE tipo_veiculo 
    ( 
     id_tipo    NUMBER (10)  NOT NULL , 
     tipo       VARCHAR2 (50 CHAR) , 
     prioridade NUMBER (1) 
    ) 
;

ALTER TABLE tipo_veiculo 
    ADD CONSTRAINT tipo_veiculo_PK PRIMARY KEY ( id_tipo ) ;

CREATE TABLE veiculo 
    ( 
     id_veiculo                   NUMBER (10)  NOT NULL , 
     nome                         VARCHAR2 (50 CHAR) , 
     prefixo                      VARCHAR2 (20 CHAR) , 
     prorietario                  VARCHAR2 (100 CHAR) , 
     veic_espec_id_especificacao  NUMBER (10)  NOT NULL , 
     tipo_veiculo_id_tipo         NUMBER (10)  NOT NULL , 
     zn_rodoaeroportuaria_id_zona NUMBER (10)  NOT NULL , 
     rota_rota_ID                 NUMBER  NOT NULL 
    ) 
;
CREATE UNIQUE INDEX veiculo__IDX ON veiculo 
    ( 
     veic_espec_id_especificacao ASC 
    ) 
;

ALTER TABLE veiculo 
    ADD CONSTRAINT veiculo_PK PRIMARY KEY ( id_veiculo ) ;

CREATE TABLE veiculo_especificacao 
    ( 
     id_especificacao   NUMBER (10)  NOT NULL , 
     modelo             VARCHAR2 (50 CHAR) , 
     fabricante         VARCHAR2 (100 CHAR) , 
     propulsao          VARCHAR2 (20 CHAR) , 
     peso               NUMBER (7,1) , 
     fabricacao         DATE , 
     veiculo_id_veiculo NUMBER (10)  NOT NULL 
    ) 
;
CREATE UNIQUE INDEX veiculo_especificacao__IDX ON veiculo_especificacao 
    ( 
     veiculo_id_veiculo ASC 
    ) 
;

ALTER TABLE veiculo_especificacao 
    ADD CONSTRAINT veiculo_especificacao_PK PRIMARY KEY ( id_especificacao ) ;

CREATE TABLE veiculo_telemetria 
    ( 
     veiculo_id_veiculo       NUMBER (10)  NOT NULL , 
     telemetria_id_telemetria NUMBER (10)  NOT NULL 
    ) 
;

ALTER TABLE veiculo_telemetria 
    ADD CONSTRAINT Relation_4_PK PRIMARY KEY ( veiculo_id_veiculo, telemetria_id_telemetria ) ;

CREATE TABLE zn_rodoaeroportuaria 
    ( 
     id_zona     NUMBER (10)  NOT NULL , 
     nome_zona   VARCHAR2 (50 CHAR) , 
     tipo_zona   VARCHAR2 (50 CHAR) , 
     capacidade  NUMBER (10) , 
     coordenadas VARCHAR2 (20 CHAR) 
    ) 
;

ALTER TABLE zn_rodoaeroportuaria 
    ADD CONSTRAINT zn_rodoaeroportuaria_PK PRIMARY KEY ( id_zona ) ;

CREATE TABLE zona_restricao 
    ( 
     zn_rodoaeroportuaria_id_zona  NUMBER (10)  NOT NULL , 
     restricao_espaco_id_restricao NUMBER (10)  NOT NULL 
    ) 
;

ALTER TABLE zona_restricao 
    ADD CONSTRAINT Relation_7_PK PRIMARY KEY ( zn_rodoaeroportuaria_id_zona, restricao_espaco_id_restricao ) ;

ALTER TABLE piloto_veiculo 
    ADD CONSTRAINT piloto_veiculo_FK FOREIGN KEY 
    ( 
     veiculo_id_veiculo
    ) 
    REFERENCES veiculo 
    ( 
     id_veiculo
    ) 
;

ALTER TABLE plano_voo 
    ADD CONSTRAINT plano_voo_veiculo_FK FOREIGN KEY 
    ( 
     veiculo_id_veiculo
    ) 
    REFERENCES veiculo 
    ( 
     id_veiculo
    ) 
;

ALTER TABLE rota_restricao 
    ADD CONSTRAINT restricao_espaco_rota_FK FOREIGN KEY 
    ( 
     rota_rota_ID
    ) 
    REFERENCES rota 
    ( 
     rota_ID
    ) 
;

ALTER TABLE zona_restricao 
    ADD CONSTRAINT restricao_espaco_zona_FK FOREIGN KEY 
    ( 
     zn_rodoaeroportuaria_id_zona
    ) 
    REFERENCES zn_rodoaeroportuaria 
    ( 
     id_zona
    ) 
;

ALTER TABLE rota_restricao 
    ADD CONSTRAINT rota_restricao_espaco_FK FOREIGN KEY 
    ( 
     restricao_espaco_id_restricao
    ) 
    REFERENCES restricao_espaco 
    ( 
     id_restricao
    ) 
;

ALTER TABLE veiculo_telemetria 
    ADD CONSTRAINT telemetria_veiculo_FK FOREIGN KEY 
    ( 
     veiculo_id_veiculo
    ) 
    REFERENCES veiculo 
    ( 
     id_veiculo
    ) 
;

ALTER TABLE veiculo_especificacao 
    ADD CONSTRAINT veiculo_espec_veiculo_FK FOREIGN KEY 
    ( 
     veiculo_id_veiculo
    ) 
    REFERENCES veiculo 
    ( 
     id_veiculo
    ) 
;

ALTER TABLE piloto_veiculo 
    ADD CONSTRAINT veiculo_piloto_FK FOREIGN KEY 
    ( 
     piloto_id_piloto
    ) 
    REFERENCES piloto 
    ( 
     id_piloto
    ) 
;

ALTER TABLE veiculo 
    ADD CONSTRAINT veiculo_rota_FK FOREIGN KEY 
    ( 
     rota_rota_ID
    ) 
    REFERENCES rota 
    ( 
     rota_ID
    ) 
;

ALTER TABLE veiculo_telemetria 
    ADD CONSTRAINT veiculo_telemetria_FK FOREIGN KEY 
    ( 
     telemetria_id_telemetria
    ) 
    REFERENCES telemetria 
    ( 
     id_telemetria
    ) 
;

ALTER TABLE veiculo 
    ADD CONSTRAINT veiculo_tipo_veiculo_FK FOREIGN KEY 
    ( 
     tipo_veiculo_id_tipo
    ) 
    REFERENCES tipo_veiculo 
    ( 
     id_tipo
    ) 
;

ALTER TABLE veiculo 
    ADD CONSTRAINT veiculo_veiculo_espec_FK FOREIGN KEY 
    ( 
     veic_espec_id_especificacao
    ) 
    REFERENCES veiculo_especificacao 
    ( 
     id_especificacao
    ) 
;

ALTER TABLE veiculo 
    ADD CONSTRAINT veiculo_zn_rodoaero_FK FOREIGN KEY 
    ( 
     zn_rodoaeroportuaria_id_zona
    ) 
    REFERENCES zn_rodoaeroportuaria 
    ( 
     id_zona
    ) 
;

ALTER TABLE zona_restricao 
    ADD CONSTRAINT zona_restricao_espaco_FK FOREIGN KEY 
    ( 
     restricao_espaco_id_restricao
    ) 
    REFERENCES restricao_espaco 
    ( 
     id_restricao
    ) 
;

CREATE SEQUENCE rota_rota_ID_SEQ 
START WITH 1 
    NOCACHE 
    ORDER ;

CREATE OR REPLACE TRIGGER rota_rota_ID_TRG 
BEFORE INSERT ON rota 
FOR EACH ROW 
WHEN (NEW.rota_ID IS NULL) 
BEGIN 
    :NEW.rota_ID := rota_rota_ID_SEQ.NEXTVAL; 
END;
/
