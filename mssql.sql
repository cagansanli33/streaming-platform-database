-- Created by Vertabelo (http://vertabelo.com)
-- Last modification date: 2024-01-12 21:11:41.77

-- tables
-- Table: Category
CREATE TABLE Category (
    ID int  NOT NULL,
    Name varchar(50)  NOT NULL,
    CONSTRAINT Category_pk PRIMARY KEY  (ID)
);

-- Table: Channel
CREATE TABLE Channel (
    ID int  NOT NULL,
    Name varchar(50)  NOT NULL,
    User_ID int  NOT NULL,
    CONSTRAINT Channel_pk PRIMARY KEY  (ID)
);

-- Table: Comment
CREATE TABLE Comment (
    ID int  NOT NULL,
    User_ID int  NOT NULL,
    Video_ID int  NOT NULL,
    CONSTRAINT Comment_pk PRIMARY KEY  (ID)
);

-- Table: Donation
CREATE TABLE Donation (
    ID int  NOT NULL,
    User_ID int  NOT NULL,
    Amount_USD money  NOT NULL,
    Donation_Date date  NULL,
    CONSTRAINT Donation_pk PRIMARY KEY  (ID)
);

-- Table: Follow
CREATE TABLE Follow (
    Follower_ID int  NOT NULL,
    Following_ID int  NOT NULL,
    CONSTRAINT Follow_pk PRIMARY KEY  (Following_ID,Follower_ID)
);

-- Table: Game
CREATE TABLE Game (
    ID int  NOT NULL,
    Name varchar(50)  NOT NULL,
    CONSTRAINT Game_pk PRIMARY KEY  (ID)
);

-- Table: Like
CREATE TABLE "Like" (
    ID int  NOT NULL,
    User_ID int  NOT NULL,
    Video_ID int  NOT NULL,
    CONSTRAINT Like_pk PRIMARY KEY  (ID)
);

-- Table: Stream
CREATE TABLE Stream (
    ID int  NOT NULL,
    Title varchar(100)  NOT NULL,
    Start_time datetime2(7)  NULL,
    End_time datetime2(7)  NULL,
    Channel_ID int  NOT NULL,
    CONSTRAINT Stream_pk PRIMARY KEY  (ID)
);

-- Table: Stream_Game
CREATE TABLE Stream_Game (
    Game_ID int  NOT NULL,
    Stream_ID int  NOT NULL,
    CONSTRAINT Stream_Game_pk PRIMARY KEY  (Game_ID,Stream_ID)
);

-- Table: Stream_Viewer
CREATE TABLE Stream_Viewer (
    User_ID int  NOT NULL,
    Stream_ID int  NOT NULL,
    CONSTRAINT Stream_Viewer_pk PRIMARY KEY  (User_ID,Stream_ID)
);

-- Table: Subscription
CREATE TABLE Subscription (
    ID int  NOT NULL,
    Subscribe_Date date  NULL,
    User_ID int  NOT NULL,
    Channel_ID int  NOT NULL,
    CONSTRAINT Subscription_pk PRIMARY KEY  (ID)
);

-- Table: User
CREATE TABLE "User" (
    ID int  NOT NULL,
    Username varchar(50)  NOT NULL,
    Email varchar(100)  NOT NULL,
    Password varchar(100)  NOT NULL,
    Create_Date date  NULL,
    CONSTRAINT User_pk PRIMARY KEY  (ID)
);

-- Table: Video
CREATE TABLE Video (
    ID int  NOT NULL,
    Title varchar(100)  NOT NULL,
    Channel_ID int  NOT NULL,
    CONSTRAINT Video_pk PRIMARY KEY  (ID)
);

-- Table: Video_Category
CREATE TABLE Video_Category (
    Category_ID int  NOT NULL,
    Video_ID int  NOT NULL,
    CONSTRAINT Video_Category_pk PRIMARY KEY  (Video_ID,Category_ID)
);

-- foreign keys
-- Reference: Channel_User (table: Channel)
ALTER TABLE Channel ADD CONSTRAINT Channel_User
    FOREIGN KEY (User_ID)
    REFERENCES "User" (ID);

-- Reference: Comment_User (table: Comment)
ALTER TABLE Comment ADD CONSTRAINT Comment_User
    FOREIGN KEY (User_ID)
    REFERENCES "User" (ID);

-- Reference: Comment_Video (table: Comment)
ALTER TABLE Comment ADD CONSTRAINT Comment_Video
    FOREIGN KEY (Video_ID)
    REFERENCES Video (ID);

-- Reference: Donation_User (table: Donation)
ALTER TABLE Donation ADD CONSTRAINT Donation_User
    FOREIGN KEY (User_ID)
    REFERENCES "User" (ID);

-- Reference: Follow_User1 (table: Follow)
ALTER TABLE Follow ADD CONSTRAINT Follow_User1
    FOREIGN KEY (Follower_ID)
    REFERENCES "User" (ID);

-- Reference: Follow_User2 (table: Follow)
ALTER TABLE Follow ADD CONSTRAINT Follow_User2
    FOREIGN KEY (Following_ID)
    REFERENCES "User" (ID);

-- Reference: Like_User (table: Like)
ALTER TABLE "Like" ADD CONSTRAINT Like_User
    FOREIGN KEY (User_ID)
    REFERENCES "User" (ID);

-- Reference: Like_Video (table: Like)
ALTER TABLE "Like" ADD CONSTRAINT Like_Video
    FOREIGN KEY (Video_ID)
    REFERENCES Video (ID);

-- Reference: Stream_Channel (table: Stream)
ALTER TABLE Stream ADD CONSTRAINT Stream_Channel
    FOREIGN KEY (Channel_ID)
    REFERENCES Channel (ID);

-- Reference: Stream_Game_Game (table: Stream_Game)
ALTER TABLE Stream_Game ADD CONSTRAINT Stream_Game_Game
    FOREIGN KEY (Game_ID)
    REFERENCES Game (ID);

-- Reference: Stream_Game_Stream (table: Stream_Game)
ALTER TABLE Stream_Game ADD CONSTRAINT Stream_Game_Stream
    FOREIGN KEY (Stream_ID)
    REFERENCES Stream (ID);

-- Reference: Stream_Viewer_Stream (table: Stream_Viewer)
ALTER TABLE Stream_Viewer ADD CONSTRAINT Stream_Viewer_Stream
    FOREIGN KEY (Stream_ID)
    REFERENCES Stream (ID);

-- Reference: Stream_Viewer_User (table: Stream_Viewer)
ALTER TABLE Stream_Viewer ADD CONSTRAINT Stream_Viewer_User
    FOREIGN KEY (User_ID)
    REFERENCES "User" (ID);

-- Reference: Subscription_Channel (table: Subscription)
ALTER TABLE Subscription ADD CONSTRAINT Subscription_Channel
    FOREIGN KEY (Channel_ID)
    REFERENCES Channel (ID);

-- Reference: Subscription_User (table: Subscription)
ALTER TABLE Subscription ADD CONSTRAINT Subscription_User
    FOREIGN KEY (User_ID)
    REFERENCES "User" (ID);

-- Reference: Video_Category_Category (table: Video_Category)
ALTER TABLE Video_Category ADD CONSTRAINT Video_Category_Category
    FOREIGN KEY (Category_ID)
    REFERENCES Category (ID);

-- Reference: Video_Category_Video (table: Video_Category)
ALTER TABLE Video_Category ADD CONSTRAINT Video_Category_Video
    FOREIGN KEY (Video_ID)
    REFERENCES Video (ID);

-- Reference: Video_Channel (table: Video)
ALTER TABLE Video ADD CONSTRAINT Video_Channel
    FOREIGN KEY (Channel_ID)
    REFERENCES Channel (ID);

-- End of file.

-- User
INSERT INTO [User] (ID, Username, Email, Password, Create_Date) VALUES
    (1, 'JohnDoe', 'john.doe@email.com', 'password1', '2023-01-01');

INSERT INTO [User] (ID, Username, Email, Password, Create_Date) VALUES
    (2, 'JaneSmith', 'jane.smith@email.com', 'password2', '2023-02-02');

INSERT INTO [User] (ID, Username, Email, Password, Create_Date) VALUES
    (3, 'AlexJohnson', 'alex.johnson@email.com', 'password3', '2023-03-03');

INSERT INTO [User] (ID, Username, Email, Password, Create_Date) VALUES
    (4, 'EmilyClark', 'emily.clark@email.com', 'password4', '2023-04-04');

INSERT INTO [User] (ID, Username, Email, Password, Create_Date) VALUES
    (5, 'MichaelTaylor', 'michael.taylor@email.com', 'password5', '2023-05-05');

INSERT INTO [User] (ID, Username, Email, Password, Create_Date) VALUES
    (6, 'OliviaBrown', 'olivia.brown@email.com', 'password6', '2023-06-06');

INSERT INTO [User] (ID, Username, Email, Password, Create_Date) VALUES
    (7, 'WilliamMiller', 'william.miller@email.com', 'password7', '2023-07-07');

INSERT INTO [User] (ID, Username, Email, Password, Create_Date) VALUES
    (8, 'SophiaJones', 'sophia.jones@email.com', 'password8', '2023-08-08');

INSERT INTO [User] (ID, Username, Email, Password, Create_Date) VALUES
    (9, 'DanielLee', 'daniel.lee@email.com', 'password9', '2023-09-09');

INSERT INTO [User] (ID, Username, Email, Password, Create_Date) VALUES
    (10, 'AvaSmith', 'ava.smith@email.com', 'password10', '2023-10-10');

INSERT INTO [User] (ID, Username, Email, Password, Create_Date) VALUES
    (11, 'MauroIcardi', 'mauro.icardi@email.com', 'password11', '2023-11-11');

INSERT INTO [User] (ID, Username, Email, Password, Create_Date) VALUES
    (12, 'TolgaAvci', 'tolga.avci@email.com', 'password12', '2023-12-12');

INSERT INTO [User] (ID, Username, Email, Password, Create_Date) VALUES
    (13, 'EmmaJohnson', 'emma.johnson@email.com', 'password13', '2024-01-13');

INSERT INTO [User] (ID, Username, Email, Password, Create_Date) VALUES
    (14, 'LiamMiller', 'liam.miller@email.com', 'password14', '2024-02-14');

INSERT INTO [User] (ID, Username, Email, Password, Create_Date) VALUES
    (15, 'SophieBrown', 'sophie.brown@email.com', 'password15', '2024-03-15');

INSERT INTO [User] (ID, Username, Email, Password, Create_Date) VALUES
    (16, 'NoahTaylor', 'noah.taylor@email.com', 'password16', '2024-04-16');

INSERT INTO [User] (ID, Username, Email, Password, Create_Date) VALUES
    (17, 'AriaClark', 'aria.clark@email.com', 'password17', '2024-05-17');

INSERT INTO [User] (ID, Username, Email, Password, Create_Date) VALUES
    (18, 'EthanSmith', 'ethan.smith@email.com', 'password18', '2024-06-18');

INSERT INTO [User] (ID, Username, Email, Password, Create_Date) VALUES
    (19, 'OliviaLee', 'olivia.lee@email.com', 'password19', '2024-07-19');

INSERT INTO [User] (ID, Username, Email, Password, Create_Date) VALUES
    (20, 'MiaJones', 'mia.jones@email.com', 'password20', '2024-08-20');

-- Category
INSERT INTO Category (ID, Name) VALUES (1, 'Gaming');
INSERT INTO Category (ID, Name) VALUES (2, 'Technology');
INSERT INTO Category (ID, Name) VALUES (3, 'Travel');
INSERT INTO Category (ID, Name) VALUES (4, 'Food');
INSERT INTO Category (ID, Name) VALUES (5, 'Fitness');
INSERT INTO Category (ID, Name) VALUES (6, 'Music');
INSERT INTO Category (ID, Name) VALUES (7, 'Fashion');
INSERT INTO Category (ID, Name) VALUES (8, 'Education');
INSERT INTO Category (ID, Name) VALUES (9, 'Sports');
INSERT INTO Category (ID, Name) VALUES (10, 'Comedy');
INSERT INTO Category (ID, Name) VALUES (11, 'Science');
INSERT INTO Category (ID, Name) VALUES (12, 'Art');
INSERT INTO Category (ID, Name) VALUES (13, 'Health');
INSERT INTO Category (ID, Name) VALUES (14, 'News');
INSERT INTO Category (ID, Name) VALUES (15, 'Pets');
INSERT INTO Category (ID, Name) VALUES (16, 'Business');
INSERT INTO Category (ID, Name) VALUES (17, 'Movies');
INSERT INTO Category (ID, Name) VALUES (18, 'Books');
INSERT INTO Category (ID, Name) VALUES (19, 'DIY');
INSERT INTO Category (ID, Name) VALUES (20, 'Cooking');
-----Game

INSERT INTO Game (ID, Name) VALUES (1, 'Fortnite');
INSERT INTO Game (ID, Name) VALUES (2, 'Minecraft');
INSERT INTO Game (ID, Name) VALUES (3, 'League of Legends');
INSERT INTO Game (ID, Name) VALUES (4, 'Call of Duty: Warzone');
INSERT INTO Game (ID, Name) VALUES (5, 'Among Us');
INSERT INTO Game (ID, Name) VALUES (6, 'Valorant');
INSERT INTO Game (ID, Name) VALUES (7, 'Apex Legends');
INSERT INTO Game (ID, Name) VALUES (8, 'Genshin Impact');
INSERT INTO Game (ID, Name) VALUES (9, 'Cyberpunk 2077');
INSERT INTO Game (ID, Name) VALUES (10, 'The Sims 4');
INSERT INTO Game (ID, Name) VALUES (11, 'Overwatch');
INSERT INTO Game (ID, Name) VALUES (12, 'FIFA 22');
INSERT INTO Game (ID, Name) VALUES (13, 'Assassins Creed: Valhalla');
INSERT INTO Game (ID, Name) VALUES (14, 'Rocket League');
INSERT INTO Game (ID, Name) VALUES (15, 'World of Warcraft');
INSERT INTO Game (ID, Name) VALUES (16, 'Dota 2');
INSERT INTO Game (ID, Name) VALUES (17, 'Animal Crossing: New Horizons');
INSERT INTO Game (ID, Name) VALUES (18, 'Counter-Strike: Global Offensive');
INSERT INTO Game (ID, Name) VALUES (19, 'Battlefield V');
INSERT INTO Game (ID, Name) VALUES (20, 'Rainbow Six Siege');

-----Channel
INSERT INTO Channel (ID, Name, User_ID) VALUES (21, 'GamingPro', 11);
INSERT INTO Channel (ID, Name, User_ID) VALUES (22, 'TechGeeks', 12);
INSERT INTO Channel (ID, Name, User_ID) VALUES (23, 'WanderlustAdventures', 13);
INSERT INTO Channel (ID, Name, User_ID) VALUES (24, 'CulinaryDelights', 14);
INSERT INTO Channel (ID, Name, User_ID) VALUES (25, 'FitFam', 15);
INSERT INTO Channel (ID, Name, User_ID) VALUES (26, 'MelodyMakers', 16);
INSERT INTO Channel (ID, Name, User_ID) VALUES (27, 'FashionistaHub', 17);
INSERT INTO Channel (ID, Name, User_ID) VALUES (28, 'LearnWithUs', 18);
INSERT INTO Channel (ID, Name, User_ID) VALUES (29, 'SportsMania', 19);
INSERT INTO Channel (ID, Name, User_ID) VALUES (30, 'ComedyCentral', 20);

-----Video
INSERT INTO Video (ID, Title, Channel_ID) VALUES (23, 'Pro Gaming Tips and Tricks', 21);
INSERT INTO Video (ID, Title, Channel_ID) VALUES (24, 'Latest Tech Innovations', 22);
INSERT INTO Video (ID, Title, Channel_ID) VALUES (25, 'Exotic Destinations: Travel Vlog', 23);
INSERT INTO Video (ID, Title, Channel_ID) VALUES (26, 'Delicious Recipes from Around the World', 24);
INSERT INTO Video (ID, Title, Channel_ID) VALUES (27, '30-Minute Full Body Workout', 25);
INSERT INTO Video (ID, Title, Channel_ID) VALUES (28, 'Music Jam Session', 26);
INSERT INTO Video (ID, Title, Channel_ID) VALUES (29, 'Fashion Trends 2024', 27);
INSERT INTO Video (ID, Title, Channel_ID) VALUES (30, 'Mastering Python Programming', 28);
INSERT INTO Video (ID, Title, Channel_ID) VALUES (31, 'Best Sports Highlights', 29);
INSERT INTO Video (ID, Title, Channel_ID) VALUES (32, 'Laugh Riot: Stand-up Comedy Special', 30);
INSERT INTO Video (ID, Title, Channel_ID) VALUES (33, 'Rocket League highlights', 21);
INSERT INTO Video (ID, Title, Channel_ID) VALUES (34, 'How I won a million dollar in Fortnite', 21);

----- Video-Category associations

INSERT INTO Video_Category (Category_ID, Video_ID) VALUES (1, 23);  -- Pro Gaming Tips and Tricks (Gaming)
INSERT INTO Video_Category (Category_ID, Video_ID) VALUES (2, 24);  -- Latest Tech Innovations (Technology)
INSERT INTO Video_Category (Category_ID, Video_ID) VALUES (3, 25);  -- Exotic Destinations: Travel Vlog (Travel)
INSERT INTO Video_Category (Category_ID, Video_ID) VALUES (4, 26);  -- Delicious Recipes from Around the World (Food)
INSERT INTO Video_Category (Category_ID, Video_ID) VALUES (5, 27);  -- 30-Minute Full Body Workout (Fitness)
INSERT INTO Video_Category (Category_ID, Video_ID) VALUES (6, 28);  -- Music Jam Session (Music)
INSERT INTO Video_Category (Category_ID, Video_ID) VALUES (7, 29);  -- Fashion Trends 2024 (Fashion)
INSERT INTO Video_Category (Category_ID, Video_ID) VALUES (8, 30);  -- Mastering Python Programming (Education)
INSERT INTO Video_Category (Category_ID, Video_ID) VALUES (9, 31);  -- Best Sports Highlights (Sports)
INSERT INTO Video_Category (Category_ID, Video_ID) VALUES (10, 32); -- Laugh Riot: Stand-up Comedy Special (Comedy)

-----Follow

INSERT INTO Follow (Follower_ID, Following_ID) VALUES (1, 11);   -- User 1 follows User 11
INSERT INTO Follow (Follower_ID, Following_ID) VALUES (2, 12);   -- User 2 follows User 12
INSERT INTO Follow (Follower_ID, Following_ID) VALUES (3, 13);   -- User 3 follows User 13
INSERT INTO Follow (Follower_ID, Following_ID) VALUES (4, 14);   -- User 4 follows User 14
INSERT INTO Follow (Follower_ID, Following_ID) VALUES (5, 15);   -- User 5 follows User 15
INSERT INTO Follow (Follower_ID, Following_ID) VALUES (6, 16);   -- User 6 follows User 16
INSERT INTO Follow (Follower_ID, Following_ID) VALUES (7, 17);   -- User 7 follows User 17
INSERT INTO Follow (Follower_ID, Following_ID) VALUES (8, 18);   -- User 8 follows User 18
INSERT INTO Follow (Follower_ID, Following_ID) VALUES (9, 19);   -- User 9 follows User 19
INSERT INTO Follow (Follower_ID, Following_ID) VALUES (10, 20);  -- User 10 follows User 20

-- Donation
INSERT INTO Donation (ID, User_ID, Amount_USD, Donation_Date) VALUES (1, 1, '10.00', '2024-01-15');   -- User 1 donates $10.00 on 2024-01-15
INSERT INTO Donation (ID, User_ID, Amount_USD, Donation_Date) VALUES (2, 2, '20.00', '2024-01-16');   -- User 2 donates $20.00 on 2024-01-16
INSERT INTO Donation (ID, User_ID, Amount_USD, Donation_Date) VALUES (3, 3, '15.00', '2024-01-17');   -- User 3 donates $15.00 on 2024-01-17
INSERT INTO Donation (ID, User_ID, Amount_USD, Donation_Date) VALUES (4, 4, '7.50', '2024-01-18');    -- User 4 donates $7.50 on 2024-01-18
INSERT INTO Donation (ID, User_ID, Amount_USD, Donation_Date) VALUES (5, 5, '5.00', '2024-01-19');    -- User 5 donates $5.00 on 2024-01-19
INSERT INTO Donation (ID, User_ID, Amount_USD, Donation_Date) VALUES (6, 6, '10.00', '2024-01-20');   -- User 6 donates $10.00 on 2024-01-20
INSERT INTO Donation (ID, User_ID, Amount_USD, Donation_Date) VALUES (7, 7, '8.00', '2024-01-21');    -- User 7 donates $8.00 on 2024-01-21
INSERT INTO Donation (ID, User_ID, Amount_USD, Donation_Date) VALUES (8, 8, '15.00', '2024-01-22');   -- User 8 donates $15.00 on 2024-01-22
INSERT INTO Donation (ID, User_ID, Amount_USD, Donation_Date) VALUES (9, 9, '25.00', '2024-01-23');   -- User 9 donates $25.00 on 2024-01-23
INSERT INTO Donation (ID, User_ID, Amount_USD, Donation_Date) VALUES (10, 10, '12.00', '2024-01-24'); -- User 10 donates $12.00 on 2024-01-24
INSERT INTO Donation (ID, User_ID, Amount_USD, Donation_Date) VALUES (21, 1, '1000.00', '2024-01-25'); -- User 1 donates $1000.00 on 2024-01-25

-----Comment

INSERT INTO "Comment" (ID, User_ID, Video_ID) VALUES (1, 1, 23);  -- User 1 comments on Video 23
INSERT INTO "Comment" (ID, User_ID, Video_ID) VALUES (2, 2, 24);  -- User 2 comments on Video 24
INSERT INTO "Comment" (ID, User_ID, Video_ID) VALUES (3, 3, 25);  -- User 3 comments on Video 25
INSERT INTO "Comment" (ID, User_ID, Video_ID) VALUES (4, 4, 26);  -- User 4 comments on Video 26
INSERT INTO "Comment" (ID, User_ID, Video_ID) VALUES (5, 5, 27);  -- User 5 comments on Video 27
INSERT INTO "Comment" (ID, User_ID, Video_ID) VALUES (6, 6, 28);  -- User 6 comments on Video 28
INSERT INTO "Comment" (ID, User_ID, Video_ID) VALUES (7, 7, 29);  -- User 7 comments on Video 29
INSERT INTO "Comment" (ID, User_ID, Video_ID) VALUES (8, 8, 30);  -- User 8 comments on Video 30
INSERT INTO "Comment" (ID, User_ID, Video_ID) VALUES (9, 9, 31);  -- User 9 comments on Video 31
INSERT INTO "Comment" (ID, User_ID, Video_ID) VALUES (10, 10, 32); -- User 10 comments on Video 32

-- Subscription
INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID) VALUES (1, '2024-01-26', 1, 21);
INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID) VALUES (11, '2024-01-26', 2, 21);
INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID) VALUES (12, '2024-01-26', 3, 21);
INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID) VALUES (13, '2024-01-26', 4, 21);
INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID) VALUES (2, '2024-01-27', 2, 22);
INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID) VALUES (3, '2024-01-28', 3, 23);
INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID) VALUES (4, '2024-01-29', 4, 24);
INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID) VALUES (5, '2024-01-30', 5, 25);
INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID) VALUES (6, '2024-01-31', 6, 26);
INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID) VALUES (7, '2024-02-01', 7, 27);
INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID) VALUES (8, '2024-02-02', 8, 28);
INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID) VALUES (9, '2024-02-03', 9, 29);
INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID) VALUES (10, '2024-02-04', 10, 30);

-----Like

INSERT INTO "Like" (ID, User_ID, Video_ID) VALUES (1, 1, 23);  -- User 1 likes Video 23
INSERT INTO "Like" (ID, User_ID, Video_ID) VALUES (2, 2, 24);  -- User 2 likes Video 24
INSERT INTO "Like" (ID, User_ID, Video_ID) VALUES (3, 3, 25);  -- User 3 likes Video 25
INSERT INTO "Like" (ID, User_ID, Video_ID) VALUES (4, 4, 26);  -- User 4 likes Video 26
INSERT INTO "Like" (ID, User_ID, Video_ID) VALUES (5, 5, 27);  -- User 5 likes Video 27
INSERT INTO "Like" (ID, User_ID, Video_ID) VALUES (6, 6, 28);  -- User 6 likes Video 28
INSERT INTO "Like" (ID, User_ID, Video_ID) VALUES (7, 7, 29);  -- User 7 likes Video 29
INSERT INTO "Like" (ID, User_ID, Video_ID) VALUES (8, 8, 30);  -- User 8 likes Video 30
INSERT INTO "Like" (ID, User_ID, Video_ID) VALUES (9, 9, 31);  -- User 9 likes Video 31
INSERT INTO "Like" (ID, User_ID, Video_ID) VALUES (10, 10, 32); -- User 10 likes Video 32

-- Stream
INSERT INTO Stream (ID, Title, Start_time, End_time, Channel_ID) VALUES (1, 'Live Gaming Session', '2024-02-05T15:00:00.0000000', '2024-02-05T17:00:00.0000000', 21);
INSERT INTO Stream (ID, Title, Start_time, End_time, Channel_ID) VALUES (2, 'Tech Talk Show', '2024-02-06T12:00:00.0000000', '2024-02-06T14:00:00.0000000', 22);
INSERT INTO Stream (ID, Title, Start_time, End_time, Channel_ID) VALUES (3, 'Around the World Travel', '2024-02-07T18:00:00.0000000', '2024-02-07T20:00:00.0000000', 23);
INSERT INTO Stream (ID, Title, Start_time, End_time, Channel_ID) VALUES (4, 'Cooking Live', '2024-02-08T16:00:00.0000000', '2024-02-08T18:00:00.0000000', 24);
INSERT INTO Stream (ID, Title, Start_time, End_time, Channel_ID) VALUES (5, 'Fitness Workout Challenge', '2024-02-09T14:00:00.0000000', '2024-02-09T16:00:00.0000000', 25);
INSERT INTO Stream (ID, Title, Start_time, End_time, Channel_ID) VALUES (6, 'Live Art Showcase', '2024-02-10T19:00:00.0000000', '2024-02-10T21:00:00.0000000', 26);
INSERT INTO Stream (ID, Title, Start_time, End_time, Channel_ID) VALUES (7, 'Fashion Trends Review', '2024-02-11T15:00:00.0000000', '2024-02-11T17:00:00.0000000', 27);
INSERT INTO Stream (ID, Title, Start_time, End_time, Channel_ID) VALUES (8, 'Educational Webinar', '2024-02-12T11:00:00.0000000', '2024-02-12T13:00:00.0000000', 28);
INSERT INTO Stream (ID, Title, Start_time, End_time, Channel_ID) VALUES (9, 'Sports Commentary', '2024-02-13T17:00:00.0000000', '2024-02-13T19:00:00.0000000', 29);
INSERT INTO Stream (ID, Title, Start_time, End_time, Channel_ID) VALUES (10, 'Comedy Night Live', '2024-02-14T20:00:00.0000000', '2024-02-14T22:00:00.0000000', 30);

-----StreamViewer
INSERT INTO Stream_Viewer (User_ID, Stream_ID) VALUES (1, 1);
INSERT INTO Stream_Viewer (User_ID, Stream_ID) VALUES (2, 2);
INSERT INTO Stream_Viewer (User_ID, Stream_ID) VALUES (3, 3);
INSERT INTO Stream_Viewer (User_ID, Stream_ID) VALUES (4, 4);
INSERT INTO Stream_Viewer (User_ID, Stream_ID) VALUES (5, 5);
INSERT INTO Stream_Viewer (User_ID, Stream_ID) VALUES (6, 6);
INSERT INTO Stream_Viewer (User_ID, Stream_ID) VALUES (7, 7);
INSERT INTO Stream_Viewer (User_ID, Stream_ID) VALUES (8, 8);
INSERT INTO Stream_Viewer (User_ID, Stream_ID) VALUES (9, 9);
INSERT INTO Stream_Viewer (User_ID, Stream_ID) VALUES (10, 10);

-----StreamGame
INSERT INTO Stream_Game (Game_ID, Stream_ID) VALUES (1, 1);
INSERT INTO Stream_Game (Game_ID, Stream_ID) VALUES (2, 2);
INSERT INTO Stream_Game (Game_ID, Stream_ID) VALUES (3, 3);
INSERT INTO Stream_Game (Game_ID, Stream_ID) VALUES (4, 4);
INSERT INTO Stream_Game (Game_ID, Stream_ID) VALUES (5, 5);
INSERT INTO Stream_Game (Game_ID, Stream_ID) VALUES (6, 6);
INSERT INTO Stream_Game (Game_ID, Stream_ID) VALUES (7, 7);
INSERT INTO Stream_Game (Game_ID, Stream_ID) VALUES (8, 8);
INSERT INTO Stream_Game (Game_ID, Stream_ID) VALUES (9, 9);
INSERT INTO Stream_Game (Game_ID, Stream_ID) VALUES (10, 10);


--This procedure retrieves information about a specific user by their ID.
CREATE PROCEDURE GetUserById
    @UserId INT
AS
BEGIN
    SELECT * FROM [User] WHERE ID = @UserId;
END;


-- Declare a variable to hold the user ID you want to retrieve
DECLARE @UserIdToRetrieve INT;

-- Assign the desired user ID
SET @UserIdToRetrieve = 3;  -- Change this to the desired user ID

-- Execute the stored procedure
EXEC GetUserById @UserId = @UserIdToRetrieve;


-------------------------------------------------------------------------------


---This procedure updates the title of a specific video.
CREATE PROCEDURE UpdateVideoTitle
    @VideoId INT,
    @NewTitle NVARCHAR(100)
AS
BEGIN
    UPDATE Video
    SET Title = @NewTitle
    WHERE ID = @VideoId;
END;

-- Execute the stored procedure with the desired video ID and new title
EXEC UpdateVideoTitle @VideoID = 24, @NewTitle = 'YAYAYAYAYAYAYA';

SELECT * from Video;


---------------------------------------------------------------------------------

--This Trigger with a Cursor prints out a message after a new
--Subscription has been made.
CREATE TRIGGER trg_AfterInsertSubscription
ON Subscription
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @UserID INT, @ChannelID INT;

    -- Declare and open the cursor
    DECLARE SubscriptionCursor CURSOR FOR
    SELECT User_ID, Channel_ID
    FROM inserted;

    OPEN SubscriptionCursor;

    -- Fetch the first row
    FETCH NEXT FROM SubscriptionCursor INTO @UserID, @ChannelID;

    WHILE @@FETCH_STATUS = 0
    BEGIN
        -- Your logic here, for example, print a message
        PRINT 'New subscription added: User ' + CAST(@UserID AS NVARCHAR(10)) + ' subscribed to Channel ' + CAST(@ChannelID AS NVARCHAR(10));

        -- Fetch the next row
        FETCH NEXT FROM SubscriptionCursor INTO @UserID, @ChannelID;
    END

    -- Close and deallocate the cursor
    CLOSE SubscriptionCursor;
    DEALLOCATE SubscriptionCursor;
END;

-- Insert a new subscription
INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID)
VALUES (21, '2024-03-01', 14, 21); -- Assuming User 14 subscribing to Channel 21

---------------------------------------------------------------------------------
    
--For this trigger I created a Videolog Table and When a new video is uploaded
--There is information about the video in the Table VideoLog
CREATE TABLE VideoLog (
    Log_ID INT IDENTITY(1,1) PRIMARY KEY,
    Video_ID INT,
    Log_Message VARCHAR(MAX),
    Log_Date DATETIME
);

CREATE TRIGGER trg_LogNewVideo
ON Video
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO VideoLog (Video_ID, Log_Message, Log_Date)
    SELECT ID, 'New video inserted: ' + Title + ' (Channel ID: ' + CAST(Channel_ID AS VARCHAR(10)) + ')', GETDATE()
    FROM inserted;
END;

INSERT INTO Video (ID, Title, Channel_ID) VALUES (35, 'About the new RTX 5080', 22);
SELECT * FROM VideoLog;


