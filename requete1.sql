DROP DATABASE IF EXISTS db_mini_faq;

CREATE DATABASE db_mini_faq

USE db_mini_faq;

CREATE TABLE Utilisateurs(
   user_id INT,
   nom VARCHAR(50),
   prenom VARCHAR(50),
   email VARCHAR(50),
   PRIMARY KEY(user_id)
);
CREATE TABLE Questions(
   question_id INT,
   pub_date DATE,
   question_text VARCHAR(500),
   question_answer VARCHAR(504),
   user_id INT NOT NULL,
   PRIMARY KEY(question_id),
   FOREIGN KEY(user_id) REFERENCES Utilisateurs(user_id)
);
CREATE TABLE Categories(
   categorie_id VARCHAR(50),
   categorie_name VARCHAR(50),
   categorie_description VARCHAR(500),
   PRIMARY KEY(categorie_id)
);

CREATE TABLE contient(
   question_id INT,
   categorie_id VARCHAR(50),
   PRIMARY KEY(question_id, categorie_id),
   FOREIGN KEY(question_id) REFERENCES Questions(question_id),
   FOREIGN KEY(categorie_id) REFERENCES Categories(categorie_id)
);

