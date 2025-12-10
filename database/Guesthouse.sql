
CREATE TABLE clienti (
    idclient INT NOT NULL AUTO_INCREMENT,
    nume VARCHAR(45),
    prenume VARCHAR(45),
    email VARCHAR(45),
    telefon VARCHAR(45),
    PRIMARY KEY (idclient)
);

CREATE TABLE rezervari (
    idrezervare INT NOT NULL AUTO_INCREMENT,
    idclient INT,
    idcamera INT,
    nrnopti INT,
    PRIMARY KEY (idrezervare)
);

CREATE TABLE camere (
    idcamera INT NOT NULL AUTO_INCREMENT,
    numar VARCHAR(45),
    pret DECIMAL(19,4),
    PRIMARY KEY (idcamera)
);

alter table rezervari add constraint FK1 foreign key (idclient) references clienti(idclient) on delete cascade;

alter table rezervari add constraint FK2 foreign key (idcamera) references camere(idcamera) on delete cascade;


insert into clienti (nume,prenume,email,telefon) values
('Popescu', 'Andrei', 'a.popescu@gmail.com','0722000111'); 

insert into clienti (nume,prenume,email,telefon) values
('Ionescu', 'Elena', 'e.ionescu@yahoo.com','0744000222');

insert into clienti (nume,prenume,email,telefon) values
('Dumitru', 'Dan', 'd.dumitru@proton.com','0766000333');  

insert into camere (numar,pret) values
('101', '150'); 

insert into camere (numar,pret) values
('102', '250'); 

insert into camere (numar,pret) values
('201', '350'); 

insert into rezervari (idclient, idcamera, nrnopti) values
('1','2','3');

insert into rezervari (idclient, idcamera, nrnopti) values
('2','1','1');

insert into rezervari (idclient, idcamera, nrnopti) values
('3','3','4');

insert into rezervari (idclient, idcamera, nrnopti) values
('2','2','2');

select clienti.nume, clienti.prenume, email
from
    clienti, rezervari, camere
    where
    clienti.idclient=rezervari.idclient and 
    rezervari.idcamera=camere.idcamera and
    camere.pret='250';

select c.nume, c.prenume, email
from
    clienti c, rezervari r, camere cam
    where
    c.idclient=r.idclient and 
    r.idcamera=cam.idcamera and
    cam.pret='250';
    
select clienti.nume, clienti.prenume, email
from
    clienti inner join rezervari on (clienti.idclient=rezervari.idclient)
    inner join camere on (rezervari.idcamera=camere.idcamera)
    where
    camere.pret='250';
    
select clienti.nume, clienti.prenume, email
from
    clienti inner join rezervari using(idclient)
    inner join camere using (idcamera)
    where
    camere.pret='250';