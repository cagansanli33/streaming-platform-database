-- Created by Vertabelo (http://vertabelo.com)
-- Last modification date: 2024-01-12 17:55:42.467

-- tables
-- Table: Category
CREATE TABLE Category (
    ID integer  NOT NULL,
    Name varchar2(50)  NOT NULL,
    CONSTRAINT Category_pk PRIMARY KEY (ID)
) ;

-- Table: Channel
CREATE TABLE Channel (
    ID integer  NOT NULL,
    Name varchar2(50)  NOT NULL,
    User_ID integer  NOT NULL,
    CONSTRAINT Channel_pk PRIMARY KEY (ID)
) ;

-- Table: Comment
CREATE TABLE "Comment" (
    ID integer  NOT NULL,
    User_ID integer  NOT NULL,
    Video_ID integer  NOT NULL,
    CONSTRAINT Comment_pk PRIMARY KEY (ID)
) ;

-- Table: Donation
CREATE TABLE Donation (
    ID integer  NOT NULL,
    User_ID integer  NOT NULL,
    Amount_USD varchar2(10)  NOT NULL,
    Donation_Date date  NULL,
    CONSTRAINT Donation_pk PRIMARY KEY (ID)
) ;

-- Table: Follow
CREATE TABLE Follow (
    Follower_ID integer  NOT NULL,
    Following_ID integer  NOT NULL,
    CONSTRAINT Follow_pk PRIMARY KEY (Following_ID,Follower_ID)
) ;

-- Table: Game
CREATE TABLE Game (
    ID integer  NOT NULL,
    Name varchar2(50)  NOT NULL,
    CONSTRAINT Game_pk PRIMARY KEY (ID)
) ;

-- Table: Like
CREATE TABLE "Like" (
    ID integer  NOT NULL,
    User_ID integer  NOT NULL,
    Video_ID integer  NOT NULL,
    CONSTRAINT Like_pk PRIMARY KEY (ID)
) ;

-- Table: Stream
CREATE TABLE Stream (
    ID integer  NOT NULL,
    Title varchar2(100)  NOT NULL,
    Start_time timestamp  NULL,
    End_time timestamp  NULL,
    Channel_ID integer  NOT NULL,
    CONSTRAINT Stream_pk PRIMARY KEY (ID)
) ;

-- Table: Stream_Game
CREATE TABLE Stream_Game (
    Game_ID integer  NOT NULL,
    Stream_ID integer  NOT NULL,
    CONSTRAINT Stream_Game_pk PRIMARY KEY (Game_ID,Stream_ID)
) ;

-- Table: Stream_Viewer
CREATE TABLE Stream_Viewer (
    User_ID integer  NOT NULL,
    Stream_ID integer  NOT NULL,
    CONSTRAINT Stream_Viewer_pk PRIMARY KEY (User_ID,Stream_ID)
) ;

-- Table: Subscription
CREATE TABLE Subscription (
    ID integer  NOT NULL,
    Subscribe_Date date  NULL,
    User_ID integer  NOT NULL,
    Channel_ID integer  NOT NULL,
    CONSTRAINT Subscription_pk PRIMARY KEY (ID)
) ;

-- Table: User
CREATE TABLE "User" (
    ID integer  NOT NULL,
    Username varchar2(50)  NOT NULL,
    Email varchar2(100)  NOT NULL,
    Password varchar2(100)  NOT NULL,
    Create_Date date  NULL,
    CONSTRAINT User_pk PRIMARY KEY (ID)
) ;

-- Table: Video
CREATE TABLE Video (
    ID integer  NOT NULL,
    Title varchar2(100)  NOT NULL,
    Channel_ID integer  NOT NULL,
    CONSTRAINT Video_pk PRIMARY KEY (ID)
) ;

-- Table: Video_Category
CREATE TABLE Video_Category (
    Category_ID integer  NOT NULL,
    Video_ID integer  NOT NULL,
    CONSTRAINT Video_Category_pk PRIMARY KEY (Video_ID,Category_ID)
) ;

-- foreign keys
-- Reference: Channel_User (table: Channel)
ALTER TABLE Channel ADD CONSTRAINT Channel_User
    FOREIGN KEY (User_ID)
    REFERENCES "User" (ID);

-- Reference: Comment_User (table: Comment)
ALTER TABLE "Comment" ADD CONSTRAINT Comment_User
    FOREIGN KEY (User_ID)
    REFERENCES "User" (ID);

-- Reference: Comment_Video (table: Comment)
ALTER TABLE "Comment" ADD CONSTRAINT Comment_Video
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

-----User
INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (1, 'JohnDoe', 'john.doe@email.com', 'password1', TO_DATE('2023-01-01', 'YYYY-MM-DD'));

INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (2, 'JaneSmith', 'jane.smith@email.com', 'password2', TO_DATE('2023-02-02', 'YYYY-MM-DD'));

INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (3, 'AlexJohnson', 'alex.johnson@email.com', 'password3', TO_DATE('2023-03-03', 'YYYY-MM-DD'));

INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (4, 'EmilyClark', 'emily.clark@email.com', 'password4', TO_DATE('2023-04-04', 'YYYY-MM-DD'));

INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (5, 'MichaelTaylor', 'michael.taylor@email.com', 'password5', TO_DATE('2023-05-05', 'YYYY-MM-DD'));

INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (6, 'OliviaBrown', 'olivia.brown@email.com', 'password6', TO_DATE('2023-06-06', 'YYYY-MM-DD'));

INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (7, 'WilliamMiller', 'william.miller@email.com', 'password7', TO_DATE('2023-07-07', 'YYYY-MM-DD'));

INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (8, 'SophiaJones', 'sophia.jones@email.com', 'password8', TO_DATE('2023-08-08', 'YYYY-MM-DD'));

INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (9, 'DanielLee', 'daniel.lee@email.com', 'password9', TO_DATE('2023-09-09', 'YYYY-MM-DD'));

INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (10, 'AvaSmith', 'ava.smith@email.com', 'password10', TO_DATE('2023-10-10', 'YYYY-MM-DD'));

INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (11, 'MauroIcardi', 'mauro.icardi@email.com', 'password11', TO_DATE('2023-11-11', 'YYYY-MM-DD'));

INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (12, 'TolgaAvci', 'tolga.avci@email.com', 'password12', TO_DATE('2023-12-12', 'YYYY-MM-DD'));

INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (13, 'EmmaJohnson', 'emma.johnson@email.com', 'password13', TO_DATE('2024-01-13', 'YYYY-MM-DD'));

INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (14, 'LiamMiller', 'liam.miller@email.com', 'password14', TO_DATE('2024-02-14', 'YYYY-MM-DD'));

INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (15, 'SophieBrown', 'sophie.brown@email.com', 'password15', TO_DATE('2024-03-15', 'YYYY-MM-DD'));

INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (16, 'NoahTaylor', 'noah.taylor@email.com', 'password16', TO_DATE('2024-04-16', 'YYYY-MM-DD'));

INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (17, 'AriaClark', 'aria.clark@email.com', 'password17', TO_DATE('2024-05-17', 'YYYY-MM-DD'));

INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (18, 'EthanSmith', 'ethan.smith@email.com', 'password18', TO_DATE('2024-06-18', 'YYYY-MM-DD'));

INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (19, 'OliviaLee', 'olivia.lee@email.com', 'password19', TO_DATE('2024-07-19', 'YYYY-MM-DD'));

INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (20, 'MiaJones', 'mia.jones@email.com', 'password20', TO_DATE('2024-08-20', 'YYYY-MM-DD'));

-----Category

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

-----Donation

INSERT INTO Donation (ID, User_ID, Amount_USD, Donation_Date) VALUES (1, 1, '10.00', TO_DATE('2024-01-15', 'YYYY-MM-DD'));   -- User 1 donates $10.00 on 2024-01-15
INSERT INTO Donation (ID, User_ID, Amount_USD, Donation_Date) VALUES (2, 2, '20.00', TO_DATE('2024-01-16', 'YYYY-MM-DD'));   -- User 2 donates $20.00 on 2024-01-16
INSERT INTO Donation (ID, User_ID, Amount_USD, Donation_Date) VALUES (3, 3, '15.00', TO_DATE('2024-01-17', 'YYYY-MM-DD'));   -- User 3 donates $15.00 on 2024-01-17
INSERT INTO Donation (ID, User_ID, Amount_USD, Donation_Date) VALUES (4, 4, '7.50', TO_DATE('2024-01-18', 'YYYY-MM-DD'));    -- User 4 donates $7.50 on 2024-01-18
INSERT INTO Donation (ID, User_ID, Amount_USD, Donation_Date) VALUES (5, 5, '5.00', TO_DATE('2024-01-19', 'YYYY-MM-DD'));    -- User 5 donates $5.00 on 2024-01-19
INSERT INTO Donation (ID, User_ID, Amount_USD, Donation_Date) VALUES (6, 6, '10.00', TO_DATE('2024-01-20', 'YYYY-MM-DD'));   -- User 6 donates $10.00 on 2024-01-20
INSERT INTO Donation (ID, User_ID, Amount_USD, Donation_Date) VALUES (7, 7, '8.00', TO_DATE('2024-01-21', 'YYYY-MM-DD'));    -- User 7 donates $8.00 on 2024-01-21
INSERT INTO Donation (ID, User_ID, Amount_USD, Donation_Date) VALUES (8, 8, '15.00', TO_DATE('2024-01-22', 'YYYY-MM-DD'));   -- User 8 donates $15.00 on 2024-01-22
INSERT INTO Donation (ID, User_ID, Amount_USD, Donation_Date) VALUES (9, 9, '25.00', TO_DATE('2024-01-23', 'YYYY-MM-DD'));   -- User 9 donates $25.00 on 2024-01-23
INSERT INTO Donation (ID, User_ID, Amount_USD, Donation_Date) VALUES (10, 10, '12.00', TO_DATE('2024-01-24', 'YYYY-MM-DD')); -- User 10 donates $12.00 on 2024-01-24
INSERT INTO Donation (ID, User_ID, Amount_USD, Donation_Date) VALUES (21, 1, '1000.00', TO_DATE('2024-01-25', 'YYYY-MM-DD')); -- User 1 donates $1000.00 on 2024-01-25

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

-----Subscription

INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID) VALUES (1, TO_DATE('2024-01-26', 'YYYY-MM-DD'), 1, 21);
INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID) VALUES (11, TO_DATE('2024-01-26', 'YYYY-MM-DD'), 2, 21);
INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID) VALUES (12, TO_DATE('2024-01-26', 'YYYY-MM-DD'), 3, 21);
INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID) VALUES (13, TO_DATE('2024-01-26', 'YYYY-MM-DD'), 4, 21);
INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID) VALUES (2, TO_DATE('2024-01-27', 'YYYY-MM-DD'), 2, 22);   
INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID) VALUES (3, TO_DATE('2024-01-28', 'YYYY-MM-DD'), 3, 23);   
INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID) VALUES (4, TO_DATE('2024-01-29', 'YYYY-MM-DD'), 4, 24); 
INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID) VALUES (5, TO_DATE('2024-01-30', 'YYYY-MM-DD'), 5, 25);  
INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID) VALUES (6, TO_DATE('2024-01-31', 'YYYY-MM-DD'), 6, 26);  
INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID) VALUES (7, TO_DATE('2024-02-01', 'YYYY-MM-DD'), 7, 27); 
INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID) VALUES (8, TO_DATE('2024-02-02', 'YYYY-MM-DD'), 8, 28);   
INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID) VALUES (9, TO_DATE('2024-02-03', 'YYYY-MM-DD'), 9, 29);   
INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID) VALUES (10, TO_DATE('2024-02-04', 'YYYY-MM-DD'), 10, 30); 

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

-----Stream

INSERT INTO Stream (ID, Title, Start_time, End_time, Channel_ID) VALUES (1, 'Live Gaming Session', TO_TIMESTAMP('2024-02-05 15:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-02-05 17:00:00', 'YYYY-MM-DD HH24:MI:SS'), 21);
INSERT INTO Stream (ID, Title, Start_time, End_time, Channel_ID) VALUES (2, 'Tech Talk Show', TO_TIMESTAMP('2024-02-06 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-02-06 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), 22);
INSERT INTO Stream (ID, Title, Start_time, End_time, Channel_ID) VALUES (3, 'Around the World Travel', TO_TIMESTAMP('2024-02-07 18:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-02-07 20:00:00', 'YYYY-MM-DD HH24:MI:SS'), 23);
INSERT INTO Stream (ID, Title, Start_time, End_time, Channel_ID) VALUES (4, 'Cooking Live', TO_TIMESTAMP('2024-02-08 16:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-02-08 18:00:00', 'YYYY-MM-DD HH24:MI:SS'), 24);
INSERT INTO Stream (ID, Title, Start_time, End_time, Channel_ID) VALUES (5, 'Fitness Workout Challenge', TO_TIMESTAMP('2024-02-09 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-02-09 16:00:00', 'YYYY-MM-DD HH24:MI:SS'), 25);
INSERT INTO Stream (ID, Title, Start_time, End_time, Channel_ID) VALUES (6, 'Live Art Showcase', TO_TIMESTAMP('2024-02-10 19:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-02-10 21:00:00', 'YYYY-MM-DD HH24:MI:SS'), 26);
INSERT INTO Stream (ID, Title, Start_time, End_time, Channel_ID) VALUES (7, 'Fashion Trends Review', TO_TIMESTAMP('2024-02-11 15:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-02-11 17:00:00', 'YYYY-MM-DD HH24:MI:SS'), 27);
INSERT INTO Stream (ID, Title, Start_time, End_time, Channel_ID) VALUES (8, 'Educational Webinar', TO_TIMESTAMP('2024-02-12 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-02-12 13:00:00', 'YYYY-MM-DD HH24:MI:SS'), 28);
INSERT INTO Stream (ID, Title, Start_time, End_time, Channel_ID) VALUES (9, 'Sports Commentary', TO_TIMESTAMP('2024-02-13 17:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-02-13 19:00:00', 'YYYY-MM-DD HH24:MI:SS'), 29);
INSERT INTO Stream (ID, Title, Start_time, End_time, Channel_ID) VALUES (10, 'Comedy Night Live', TO_TIMESTAMP('2024-02-14 20:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-02-14 22:00:00', 'YYYY-MM-DD HH24:MI:SS'), 30);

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

-- Created by Vertabelo (http://vertabelo.com)
-- Last modification date: 2024-01-12 17:55:42.467

-- tables
-- Table: Category
CREATE TABLE Category (
    ID integer  NOT NULL,
    Name varchar2(50)  NOT NULL,
    CONSTRAINT Category_pk PRIMARY KEY (ID)
) ;

-- Table: Channel
CREATE TABLE Channel (
    ID integer  NOT NULL,
    Name varchar2(50)  NOT NULL,
    User_ID integer  NOT NULL,
    CONSTRAINT Channel_pk PRIMARY KEY (ID)
) ;

-- Table: Comment
CREATE TABLE "Comment" (
    ID integer  NOT NULL,
    User_ID integer  NOT NULL,
    Video_ID integer  NOT NULL,
    CONSTRAINT Comment_pk PRIMARY KEY (ID)
) ;

-- Table: Donation
CREATE TABLE Donation (
    ID integer  NOT NULL,
    User_ID integer  NOT NULL,
    Amount_USD varchar2(10)  NOT NULL,
    Donation_Date date  NULL,
    CONSTRAINT Donation_pk PRIMARY KEY (ID)
) ;

-- Table: Follow
CREATE TABLE Follow (
    Follower_ID integer  NOT NULL,
    Following_ID integer  NOT NULL,
    CONSTRAINT Follow_pk PRIMARY KEY (Following_ID,Follower_ID)
) ;

-- Table: Game
CREATE TABLE Game (
    ID integer  NOT NULL,
    Name varchar2(50)  NOT NULL,
    CONSTRAINT Game_pk PRIMARY KEY (ID)
) ;

-- Table: Like
CREATE TABLE "Like" (
    ID integer  NOT NULL,
    User_ID integer  NOT NULL,
    Video_ID integer  NOT NULL,
    CONSTRAINT Like_pk PRIMARY KEY (ID)
) ;

-- Table: Stream
CREATE TABLE Stream (
    ID integer  NOT NULL,
    Title varchar2(100)  NOT NULL,
    Start_time timestamp  NULL,
    End_time timestamp  NULL,
    Channel_ID integer  NOT NULL,
    CONSTRAINT Stream_pk PRIMARY KEY (ID)
) ;

-- Table: Stream_Game
CREATE TABLE Stream_Game (
    Game_ID integer  NOT NULL,
    Stream_ID integer  NOT NULL,
    CONSTRAINT Stream_Game_pk PRIMARY KEY (Game_ID,Stream_ID)
) ;

-- Table: Stream_Viewer
CREATE TABLE Stream_Viewer (
    User_ID integer  NOT NULL,
    Stream_ID integer  NOT NULL,
    CONSTRAINT Stream_Viewer_pk PRIMARY KEY (User_ID,Stream_ID)
) ;

-- Table: Subscription
CREATE TABLE Subscription (
    ID integer  NOT NULL,
    Subscribe_Date date  NULL,
    User_ID integer  NOT NULL,
    Channel_ID integer  NOT NULL,
    CONSTRAINT Subscription_pk PRIMARY KEY (ID)
) ;

-- Table: User
CREATE TABLE "User" (
    ID integer  NOT NULL,
    Username varchar2(50)  NOT NULL,
    Email varchar2(100)  NOT NULL,
    Password varchar2(100)  NOT NULL,
    Create_Date date  NULL,
    CONSTRAINT User_pk PRIMARY KEY (ID)
) ;

-- Table: Video
CREATE TABLE Video (
    ID integer  NOT NULL,
    Title varchar2(100)  NOT NULL,
    Channel_ID integer  NOT NULL,
    CONSTRAINT Video_pk PRIMARY KEY (ID)
) ;

-- Table: Video_Category
CREATE TABLE Video_Category (
    Category_ID integer  NOT NULL,
    Video_ID integer  NOT NULL,
    CONSTRAINT Video_Category_pk PRIMARY KEY (Video_ID,Category_ID)
) ;

-- foreign keys
-- Reference: Channel_User (table: Channel)
ALTER TABLE Channel ADD CONSTRAINT Channel_User
    FOREIGN KEY (User_ID)
    REFERENCES "User" (ID);

-- Reference: Comment_User (table: Comment)
ALTER TABLE "Comment" ADD CONSTRAINT Comment_User
    FOREIGN KEY (User_ID)
    REFERENCES "User" (ID);

-- Reference: Comment_Video (table: Comment)
ALTER TABLE "Comment" ADD CONSTRAINT Comment_Video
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

-----User
INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (1, 'JohnDoe', 'john.doe@email.com', 'password1', TO_DATE('2023-01-01', 'YYYY-MM-DD'));

INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (2, 'JaneSmith', 'jane.smith@email.com', 'password2', TO_DATE('2023-02-02', 'YYYY-MM-DD'));

INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (3, 'AlexJohnson', 'alex.johnson@email.com', 'password3', TO_DATE('2023-03-03', 'YYYY-MM-DD'));

INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (4, 'EmilyClark', 'emily.clark@email.com', 'password4', TO_DATE('2023-04-04', 'YYYY-MM-DD'));

INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (5, 'MichaelTaylor', 'michael.taylor@email.com', 'password5', TO_DATE('2023-05-05', 'YYYY-MM-DD'));

INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (6, 'OliviaBrown', 'olivia.brown@email.com', 'password6', TO_DATE('2023-06-06', 'YYYY-MM-DD'));

INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (7, 'WilliamMiller', 'william.miller@email.com', 'password7', TO_DATE('2023-07-07', 'YYYY-MM-DD'));

INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (8, 'SophiaJones', 'sophia.jones@email.com', 'password8', TO_DATE('2023-08-08', 'YYYY-MM-DD'));

INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (9, 'DanielLee', 'daniel.lee@email.com', 'password9', TO_DATE('2023-09-09', 'YYYY-MM-DD'));

INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (10, 'AvaSmith', 'ava.smith@email.com', 'password10', TO_DATE('2023-10-10', 'YYYY-MM-DD'));

INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (11, 'MauroIcardi', 'mauro.icardi@email.com', 'password11', TO_DATE('2023-11-11', 'YYYY-MM-DD'));

INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (12, 'TolgaAvci', 'tolga.avci@email.com', 'password12', TO_DATE('2023-12-12', 'YYYY-MM-DD'));

INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (13, 'EmmaJohnson', 'emma.johnson@email.com', 'password13', TO_DATE('2024-01-13', 'YYYY-MM-DD'));

INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (14, 'LiamMiller', 'liam.miller@email.com', 'password14', TO_DATE('2024-02-14', 'YYYY-MM-DD'));

INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (15, 'SophieBrown', 'sophie.brown@email.com', 'password15', TO_DATE('2024-03-15', 'YYYY-MM-DD'));

INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (16, 'NoahTaylor', 'noah.taylor@email.com', 'password16', TO_DATE('2024-04-16', 'YYYY-MM-DD'));

INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (17, 'AriaClark', 'aria.clark@email.com', 'password17', TO_DATE('2024-05-17', 'YYYY-MM-DD'));

INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (18, 'EthanSmith', 'ethan.smith@email.com', 'password18', TO_DATE('2024-06-18', 'YYYY-MM-DD'));

INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (19, 'OliviaLee', 'olivia.lee@email.com', 'password19', TO_DATE('2024-07-19', 'YYYY-MM-DD'));

INSERT INTO "User" (ID, Username, Email, Password, Create_Date) VALUES
    (20, 'MiaJones', 'mia.jones@email.com', 'password20', TO_DATE('2024-08-20', 'YYYY-MM-DD'));

-----Category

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

-----Donation

INSERT INTO Donation (ID, User_ID, Amount_USD, Donation_Date) VALUES (1, 1, '10.00', TO_DATE('2024-01-15', 'YYYY-MM-DD'));   -- User 1 donates $10.00 on 2024-01-15
INSERT INTO Donation (ID, User_ID, Amount_USD, Donation_Date) VALUES (2, 2, '20.00', TO_DATE('2024-01-16', 'YYYY-MM-DD'));   -- User 2 donates $20.00 on 2024-01-16
INSERT INTO Donation (ID, User_ID, Amount_USD, Donation_Date) VALUES (3, 3, '15.00', TO_DATE('2024-01-17', 'YYYY-MM-DD'));   -- User 3 donates $15.00 on 2024-01-17
INSERT INTO Donation (ID, User_ID, Amount_USD, Donation_Date) VALUES (4, 4, '7.50', TO_DATE('2024-01-18', 'YYYY-MM-DD'));    -- User 4 donates $7.50 on 2024-01-18
INSERT INTO Donation (ID, User_ID, Amount_USD, Donation_Date) VALUES (5, 5, '5.00', TO_DATE('2024-01-19', 'YYYY-MM-DD'));    -- User 5 donates $5.00 on 2024-01-19
INSERT INTO Donation (ID, User_ID, Amount_USD, Donation_Date) VALUES (6, 6, '10.00', TO_DATE('2024-01-20', 'YYYY-MM-DD'));   -- User 6 donates $10.00 on 2024-01-20
INSERT INTO Donation (ID, User_ID, Amount_USD, Donation_Date) VALUES (7, 7, '8.00', TO_DATE('2024-01-21', 'YYYY-MM-DD'));    -- User 7 donates $8.00 on 2024-01-21
INSERT INTO Donation (ID, User_ID, Amount_USD, Donation_Date) VALUES (8, 8, '15.00', TO_DATE('2024-01-22', 'YYYY-MM-DD'));   -- User 8 donates $15.00 on 2024-01-22
INSERT INTO Donation (ID, User_ID, Amount_USD, Donation_Date) VALUES (9, 9, '25.00', TO_DATE('2024-01-23', 'YYYY-MM-DD'));   -- User 9 donates $25.00 on 2024-01-23
INSERT INTO Donation (ID, User_ID, Amount_USD, Donation_Date) VALUES (10, 10, '12.00', TO_DATE('2024-01-24', 'YYYY-MM-DD')); -- User 10 donates $12.00 on 2024-01-24
INSERT INTO Donation (ID, User_ID, Amount_USD, Donation_Date) VALUES (21, 1, '1000.00', TO_DATE('2024-01-25', 'YYYY-MM-DD')); -- User 1 donates $1000.00 on 2024-01-25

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

-----Subscription

INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID) VALUES (1, TO_DATE('2024-01-26', 'YYYY-MM-DD'), 1, 21);
INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID) VALUES (11, TO_DATE('2024-01-26', 'YYYY-MM-DD'), 2, 21);
INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID) VALUES (12, TO_DATE('2024-01-26', 'YYYY-MM-DD'), 3, 21);
INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID) VALUES (13, TO_DATE('2024-01-26', 'YYYY-MM-DD'), 4, 21);
INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID) VALUES (2, TO_DATE('2024-01-27', 'YYYY-MM-DD'), 2, 22);
INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID) VALUES (3, TO_DATE('2024-01-28', 'YYYY-MM-DD'), 3, 23);
INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID) VALUES (4, TO_DATE('2024-01-29', 'YYYY-MM-DD'), 4, 24);
INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID) VALUES (5, TO_DATE('2024-01-30', 'YYYY-MM-DD'), 5, 25);
INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID) VALUES (6, TO_DATE('2024-01-31', 'YYYY-MM-DD'), 6, 26);
INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID) VALUES (7, TO_DATE('2024-02-01', 'YYYY-MM-DD'), 7, 27);
INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID) VALUES (8, TO_DATE('2024-02-02', 'YYYY-MM-DD'), 8, 28);
INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID) VALUES (9, TO_DATE('2024-02-03', 'YYYY-MM-DD'), 9, 29);
INSERT INTO Subscription (ID, Subscribe_Date, User_ID, Channel_ID) VALUES (10, TO_DATE('2024-02-04', 'YYYY-MM-DD'), 10, 30);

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

-----Stream

INSERT INTO Stream (ID, Title, Start_time, End_time, Channel_ID) VALUES (1, 'Live Gaming Session', TO_TIMESTAMP('2024-02-05 15:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-02-05 17:00:00', 'YYYY-MM-DD HH24:MI:SS'), 21);
INSERT INTO Stream (ID, Title, Start_time, End_time, Channel_ID) VALUES (2, 'Tech Talk Show', TO_TIMESTAMP('2024-02-06 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-02-06 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), 22);
INSERT INTO Stream (ID, Title, Start_time, End_time, Channel_ID) VALUES (3, 'Around the World Travel', TO_TIMESTAMP('2024-02-07 18:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-02-07 20:00:00', 'YYYY-MM-DD HH24:MI:SS'), 23);
INSERT INTO Stream (ID, Title, Start_time, End_time, Channel_ID) VALUES (4, 'Cooking Live', TO_TIMESTAMP('2024-02-08 16:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-02-08 18:00:00', 'YYYY-MM-DD HH24:MI:SS'), 24);
INSERT INTO Stream (ID, Title, Start_time, End_time, Channel_ID) VALUES (5, 'Fitness Workout Challenge', TO_TIMESTAMP('2024-02-09 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-02-09 16:00:00', 'YYYY-MM-DD HH24:MI:SS'), 25);
INSERT INTO Stream (ID, Title, Start_time, End_time, Channel_ID) VALUES (6, 'Live Art Showcase', TO_TIMESTAMP('2024-02-10 19:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-02-10 21:00:00', 'YYYY-MM-DD HH24:MI:SS'), 26);
INSERT INTO Stream (ID, Title, Start_time, End_time, Channel_ID) VALUES (7, 'Fashion Trends Review', TO_TIMESTAMP('2024-02-11 15:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-02-11 17:00:00', 'YYYY-MM-DD HH24:MI:SS'), 27);
INSERT INTO Stream (ID, Title, Start_time, End_time, Channel_ID) VALUES (8, 'Educational Webinar', TO_TIMESTAMP('2024-02-12 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-02-12 13:00:00', 'YYYY-MM-DD HH24:MI:SS'), 28);
INSERT INTO Stream (ID, Title, Start_time, End_time, Channel_ID) VALUES (9, 'Sports Commentary', TO_TIMESTAMP('2024-02-13 17:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-02-13 19:00:00', 'YYYY-MM-DD HH24:MI:SS'), 29);
INSERT INTO Stream (ID, Title, Start_time, End_time, Channel_ID) VALUES (10, 'Comedy Night Live', TO_TIMESTAMP('2024-02-14 20:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-02-14 22:00:00', 'YYYY-MM-DD HH24:MI:SS'), 30);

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

--1--Average amount of all the Twitch donations ever made
SELECT AVG(Amount_USD) AS AverageDonation
FROM Donation;

--2--Highest Donation ever + Their Username (not ID)
SELECT u.Username AS Donor, d.Amount_USD AS DonationAmount
FROM "User" u
JOIN Donation d ON u.ID = d.User_ID
ORDER BY DonationAmount DESC;

--3--First ever account created in Twitch and the date
SELECT Username, Create_Date
FROM "User"
ORDER BY Create_Date
FETCH FIRST 1 ROW ONLY;

--4--The Channel that uploaded most videos on Twitch + How many they uploaded
SELECT c.Name AS ChannelName, COUNT(v.ID) AS VideoCount
FROM Channel c
JOIN Video v ON c.ID = v.Channel_ID
GROUP BY c.Name
ORDER BY VideoCount DESC
FETCH FIRST 1 ROW ONLY;

--5--Most Subscribed Channel and how many subscriptions it has
SELECT c.Name AS ChannelName, COUNT(s.ID) AS SubscriberCount
FROM Channel c
JOIN Subscription s ON c.ID = s.Channel_ID
GROUP BY c.Name
ORDER BY SubscriberCount DESC
FETCH FIRST 1 ROW ONLY;

----------------------------------------

--This procedure simply adds new User
CREATE OR REPLACE PROCEDURE InsertUser(
    p_ID IN NUMBER,
    p_Username IN VARCHAR2,
    p_Email IN VARCHAR2,
    p_Password IN VARCHAR2,
    p_Create_Date IN DATE
)
AS
BEGIN
    INSERT INTO "User" (ID, Username, Email, Password, Create_Date)
    VALUES (p_ID, p_Username, p_Email, p_Password, p_Create_Date);
END InsertUser;
/
BEGIN
    InsertUser(99, 'NewUser', 'new.user@email.com', 'newpassword', SYSDATE);
END;
/
SELECT * from "User";
-------------------------------------------------------------------------------------------
--This procedure retrieves all users and prints their usernames.
CREATE OR REPLACE PROCEDURE PrintUsernames
AS
    CURSOR user_cursor IS
        SELECT Username FROM "User";

    v_Username "User".Username%TYPE;
BEGIN
    OPEN user_cursor;
    LOOP
        FETCH user_cursor INTO v_Username;
        EXIT WHEN user_cursor%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE('Username: ' || v_Username);
    END LOOP;
    CLOSE user_cursor;
END PrintUsernames;
/
-- Execute the procedure
BEGIN
    PrintUsernames;
END;
/
----------------------------------------------
--Trigger to enforce a minimum donation amount of $5:
CREATE OR REPLACE TRIGGER EnforceMinDonation
BEFORE INSERT ON Donation
FOR EACH ROW
BEGIN
    IF :NEW.Amount_USD < 5.00 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Donation amount must be at least $5.00');
    END IF;
END;
/
-- Try inserting a donation with an amount less than $5.00
INSERT INTO Donation (ID, User_ID, Amount_USD, Donation_Date)
VALUES (100, 1, 4.50, TO_DATE('2024-05-01', 'YYYY-MM-DD'));
------------------------------------------------------------------------------------------------------
--This trigger doesnt allow passwords under 5 characters
CREATE OR REPLACE TRIGGER EnforcePasswordLength
BEFORE INSERT OR UPDATE ON "User"
FOR EACH ROW
DECLARE
    MinPasswordLength CONSTANT NUMBER := 5;
BEGIN
    IF LENGTH(:NEW.Password) < MinPasswordLength THEN
        RAISE_APPLICATION_ERROR(-20001, 'Password must be at least ' || MinPasswordLength || ' characters long.');
    END IF;
END;
/
INSERT INTO "User" (ID, Username, Email, Password, Create_Date)
VALUES (88, 'ShortPasswordUser', 'short.password@email.com', '123', TO_DATE('2024-09-21', 'YYYY-MM-DD'));












