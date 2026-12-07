-- SOF309: Khoi phuc database theo Entity Java cua hung_ASM2
-- Khong xoa database hay bang da ton tai. Chay trong SSMS.
IF DB_ID(N'hung_ASM2') IS NULL
    CREATE DATABASE hung_ASM2;
	use hung_ASM2;
GO
USE hung_ASM2;
GO

IF OBJECT_ID(N'dbo.Users', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Users (
        Id NVARCHAR(255) NOT NULL PRIMARY KEY,
        [Password] NVARCHAR(255) NULL,
        Email NVARCHAR(255) NULL,
        Fullname NVARCHAR(255) NULL,
        [Admin] BIT NOT NULL DEFAULT (0)
    );
END;
GO

IF OBJECT_ID(N'dbo.Videos', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Videos (
        Id NVARCHAR(255) NOT NULL PRIMARY KEY,
        Title NVARCHAR(255) NULL,
        Poster NVARCHAR(255) NULL,
        [Views] INT NOT NULL DEFAULT (0),
        [Description] NVARCHAR(255) NULL,
        Active BIT NOT NULL DEFAULT (1)
    );
END;
GO

IF OBJECT_ID(N'dbo.Favorites', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Favorites (
        Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        UserId NVARCHAR(255) NULL,
        VideoId NVARCHAR(255) NULL,
        LikeDate DATE NULL,
        CONSTRAINT UQ_Favorites_User_Video UNIQUE (UserId, VideoId),
        CONSTRAINT FK_Favorites_Users FOREIGN KEY (UserId) REFERENCES dbo.Users(Id),
        CONSTRAINT FK_Favorites_Videos FOREIGN KEY (VideoId) REFERENCES dbo.Videos(Id)
    );
END;
GO

IF OBJECT_ID(N'dbo.Shares', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Shares (
        Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        UserId NVARCHAR(255) NULL,
        VideoId NVARCHAR(255) NULL,
        Emails NVARCHAR(255) NULL,
        ShareDate DATE NULL,
        CONSTRAINT FK_Shares_Users FOREIGN KEY (UserId) REFERENCES dbo.Users(Id),
        CONSTRAINT FK_Shares_Videos FOREIGN KEY (VideoId) REFERENCES dbo.Videos(Id)
    );
END;
GO

SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'dbo' AND TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;
GO