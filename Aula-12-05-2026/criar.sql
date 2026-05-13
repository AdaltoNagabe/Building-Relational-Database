CREATE TABLE departamento 
    ( 
     id_departamento NUMBER (10)  NOT NULL , 
     nome            VARCHAR2 (60 CHAR) , 
     telefone        NUMBER (9) , 
     matricula       NUMBER (10)  NOT NULL 
    ) 
;
CREATE UNIQUE INDEX departamento__IDX ON departamento 
    ( 
     matricula ASC 
    ) 
;

ALTER TABLE departamento 
    ADD CONSTRAINT departamento_PK PRIMARY KEY ( id_departamento ) ;

CREATE TABLE dependente 
    ( 
     id_dependente NUMBER (10)  NOT NULL , 
     nome          VARCHAR2 (100 CHAR) , 
     parentesco    VARCHAR2 (30 CHAR) , 
     matricula     NUMBER (10)  NOT NULL 
    ) 
;

ALTER TABLE dependente 
    ADD CONSTRAINT dependente_PK PRIMARY KEY ( id_dependente ) ;

CREATE TABLE funcionario 
    ( 
     matricula        NUMBER (10)  NOT NULL , 
     nome             VARCHAR2 (100 CHAR) , 
     sexo             CHAR (1 CHAR) , 
     salario          NUMBER (7,2) , 
     iid_departamento NUMBER (10)  NOT NULL 
    ) 
;
CREATE UNIQUE INDEX Funcionario__IDX ON funcionario 
    ( 
     iid_departamento ASC 
    ) 
;

ALTER TABLE funcionario 
    ADD CONSTRAINT Funcionario_PK PRIMARY KEY ( matricula ) ;

CREATE TABLE funcionario_projeto 
    ( 
     matricula   NUMBER (10)  NOT NULL , 
     id_projeto  NUMBER (10)  NOT NULL , 
     data_inicio DATE 
    ) 
;

ALTER TABLE funcionario_projeto 
    ADD CONSTRAINT funcionario_projeto_PK PRIMARY KEY ( matricula, id_projeto ) ;

CREATE TABLE projeto 
    ( 
     id_projeto NUMBER (10)  NOT NULL , 
     nome       VARCHAR2 (100 CHAR) , 
     descricao  VARCHAR2 (255) 
    ) 
;

ALTER TABLE projeto 
    ADD CONSTRAINT projeto_PK PRIMARY KEY ( id_projeto ) ;

ALTER TABLE departamento 
    ADD CONSTRAINT departamento_Funcionario_FK FOREIGN KEY 
    ( 
     matricula
    ) 
    REFERENCES funcionario 
    ( 
     matricula
    ) 
;

ALTER TABLE dependente 
    ADD CONSTRAINT dependente_Funcionario_FK FOREIGN KEY 
    ( 
     matricula
    ) 
    REFERENCES funcionario 
    ( 
     matricula
    ) 
;

ALTER TABLE funcionario_projeto 
    ADD CONSTRAINT func_projeto_Funcionario_FK FOREIGN KEY 
    ( 
     matricula
    ) 
    REFERENCES funcionario 
    ( 
     matricula
    ) 
;

ALTER TABLE funcionario 
    ADD CONSTRAINT Funcionario_departamento_FK FOREIGN KEY 
    ( 
     iid_departamento
    ) 
    REFERENCES departamento 
    ( 
     id_departamento
    ) 
;

ALTER TABLE funcionario_projeto 
    ADD CONSTRAINT funcionario_projeto_FK FOREIGN KEY 
    ( 
     id_projeto
    ) 
    REFERENCES projeto 
    ( 
     id_projeto
    ) 
;