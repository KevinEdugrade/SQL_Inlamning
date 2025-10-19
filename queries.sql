--Skapar Tabell med spel och info
CREATE TABLE Games (
    GameID INTEGER PRIMARY KEY AUTOINCREMENT,
    Title TEXT NOT NULL,
    Developer TEXT NOT NULL,
    ReleaseYear INTEGER CHECK (ReleaseYear >= 1972),
    Genre TEXT NOT NULL
);
--Skapar tabell med utvecklare och info
CREATE TABLE Developers(
    DeveloperID INTEGER PRIMARY KEY AUTOINCREMENT,
    Name TEXT NOT NULL,
    FoundingYear INTEGER DEFAULT NULL,
    Country TEXT NOT NULL,
    Employees TEXT DEFAULT NULL,
    FOREIGN KEY (Name) REFERENCES Games(Developer),
    FOREIGN KEY (DeveloperID) REFERENCES Games(GameID)
);


--Lägger till data i speltabellen
INSERT INTO Games (Title, Developer, ReleaseYear, Genre) VALUES
('World of Warcraft','Blizzard Entertainment',2004,'Massively Multiplayer Online Role playing Game'),
('Diablo 2','Blizzard Entertainment',2000,'Action Role-playing Game'),
('Starcraft 2','Blizzard Entertainment',2010,'Real-time Strategy'),
('Hearthstone','Blizzard Entertainment',2014,'Online Digital Collectible Card Game'),
('System Shock','Looking Glass Studios',1994,'Action-Adventure'),
('System Shock 2','Looking Glass Studios',1999,'Action Role-Playing Survival Horror'),
('Thief: The Dark Project','Looking Glass Studios',1999,'Stealth'),
('Thief II: The Metal Age','Looking Glass Studios',1999,'Stealth'),
('Thief: Deadly Shadows','Ion Storm',2004,'Stealth'),
('Deus Ex','Ion Storm',2000,'Action Role-Playing Game'),
('League of Legends','Riot Games',2009,'Multiplayer Online Battle Arena'),
('Valorant','Riot Games',2020,'First-Person Tactical Hero Shooter'),
('2XKO','Riot Games',2025,'Fighting Game');

--Lägger till data i utvecklartabellen
INSERT INTO Developers (Name, FoundingYear, Country, Employees) VALUES
('Blizzard Entertainment',1991,'United States',13000),
('Looking Glass Studios',1990,'United States','Defunct'),
('Ion Storm',1996,'United States','Defunct'),
('Riot Games',2006,'United States',4200);

--Kollar efter spel som kom ut 1999
SELECT Games.Developer,Title
FROM Games
WHERE ReleaseYear = 1999;

--Kollar efter utvecklare som kommer från USA
SELECT Developers.Name, Country
FROM Developers
WHERE Country = 'United States';

--Sätter ihop spel och utvecklartabellerna
SELECT *
FROM Developers
INNER JOIN Games ON Games.Developer = Developers.Name;

--Uppdaterar ett spel så året det släpptes blir rätt
UPDATE Games
SET ReleaseYear = 1998
WHERE GameID = 7;

--Tar bort ett spel
DELETE FROM Games
WHERE Title = 'League of Legends';

--Lägger tillbaka spelet jag tog bort
INSERT INTO Games(Title, Developer, ReleaseYear, Genre) VALUES
('League of Legends','Riot Games',2009,'Multiplayer Online Battle Arena');