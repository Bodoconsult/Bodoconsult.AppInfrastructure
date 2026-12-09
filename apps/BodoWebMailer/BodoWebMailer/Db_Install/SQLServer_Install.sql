
--
-- Database general
--
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = N'BodoWebMailer')
BEGIN
CREATE DATABASE [BodoWebMailer]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'BodoWebMailer', FILENAME = N'D:\SQLData\BodoWebMailer.mdf' , SIZE = 4096KB , MAXSIZE = UNLIMITED, FILEGROWTH = 1024KB )
 LOG ON 
( NAME = N'BodoWebMailer_log', FILENAME = N'D:\SQLData\BodoWebMailer_log.ldf' , SIZE = 3840KB , MAXSIZE = 2048GB , FILEGROWTH = 10%)
 COLLATE Latin1_General_CI_AS
 WITH CATALOG_COLLATION = DATABASE_DEFAULT, LEDGER = OFF
END


GO

IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [BodoWebMailer].[dbo].[sp_fulltext_database] @action = 'enable'
end

GO

ALTER DATABASE [BodoWebMailer] SET ANSI_NULL_DEFAULT OFF 

GO

ALTER DATABASE [BodoWebMailer] SET ANSI_NULLS OFF 

GO

ALTER DATABASE [BodoWebMailer] SET ANSI_PADDING OFF 

GO

ALTER DATABASE [BodoWebMailer] SET ANSI_WARNINGS OFF 

GO

ALTER DATABASE [BodoWebMailer] SET ARITHABORT OFF 

GO

ALTER DATABASE [BodoWebMailer] SET AUTO_CLOSE OFF 

GO

ALTER DATABASE [BodoWebMailer] SET AUTO_SHRINK OFF 

GO

ALTER DATABASE [BodoWebMailer] SET AUTO_UPDATE_STATISTICS ON 

GO

ALTER DATABASE [BodoWebMailer] SET CURSOR_CLOSE_ON_COMMIT OFF 

GO

ALTER DATABASE [BodoWebMailer] SET CURSOR_DEFAULT  GLOBAL 

GO

ALTER DATABASE [BodoWebMailer] SET CONCAT_NULL_YIELDS_NULL OFF 

GO

ALTER DATABASE [BodoWebMailer] SET NUMERIC_ROUNDABORT OFF 

GO

ALTER DATABASE [BodoWebMailer] SET QUOTED_IDENTIFIER OFF 

GO

ALTER DATABASE [BodoWebMailer] SET RECURSIVE_TRIGGERS OFF 

GO

ALTER DATABASE [BodoWebMailer] SET  DISABLE_BROKER 

GO

ALTER DATABASE [BodoWebMailer] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 

GO

ALTER DATABASE [BodoWebMailer] SET DATE_CORRELATION_OPTIMIZATION OFF 

GO

ALTER DATABASE [BodoWebMailer] SET TRUSTWORTHY OFF 

GO

ALTER DATABASE [BodoWebMailer] SET ALLOW_SNAPSHOT_ISOLATION OFF 

GO

ALTER DATABASE [BodoWebMailer] SET PARAMETERIZATION SIMPLE 

GO

ALTER DATABASE [BodoWebMailer] SET READ_COMMITTED_SNAPSHOT OFF 

GO

ALTER DATABASE [BodoWebMailer] SET HONOR_BROKER_PRIORITY OFF 

GO

ALTER DATABASE [BodoWebMailer] SET RECOVERY SIMPLE 

GO

ALTER DATABASE [BodoWebMailer] SET  MULTI_USER 

GO

ALTER DATABASE [BodoWebMailer] SET PAGE_VERIFY CHECKSUM  

GO

ALTER DATABASE [BodoWebMailer] SET DB_CHAINING OFF 

GO

ALTER DATABASE [BodoWebMailer] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 

GO

ALTER DATABASE [BodoWebMailer] SET TARGET_RECOVERY_TIME = 0 SECONDS 

GO

ALTER DATABASE [BodoWebMailer] SET DELAYED_DURABILITY = DISABLED 

GO

ALTER DATABASE [BodoWebMailer] SET ACCELERATED_DATABASE_RECOVERY = OFF  

GO

ALTER DATABASE [BodoWebMailer] SET QUERY_STORE = OFF

GO

ALTER DATABASE [BodoWebMailer] SET  READ_WRITE 

GO


--
-- Use database
--
USE [BodoWebMailer];

GO


--
-- Roles
--
IF NOT EXISTS (SELECT * FROM sys.database_principals WHERE name = N'db_accessadmin' AND type = 'R')
CREATE ROLE [db_accessadmin]

GO

IF NOT EXISTS (SELECT * FROM sys.database_principals WHERE name = N'db_backupoperator' AND type = 'R')
CREATE ROLE [db_backupoperator]

GO

IF NOT EXISTS (SELECT * FROM sys.database_principals WHERE name = N'db_datareader' AND type = 'R')
CREATE ROLE [db_datareader]

GO

IF NOT EXISTS (SELECT * FROM sys.database_principals WHERE name = N'db_datawriter' AND type = 'R')
CREATE ROLE [db_datawriter]

GO

IF NOT EXISTS (SELECT * FROM sys.database_principals WHERE name = N'db_ddladmin' AND type = 'R')
CREATE ROLE [db_ddladmin]

GO

IF NOT EXISTS (SELECT * FROM sys.database_principals WHERE name = N'db_denydatareader' AND type = 'R')
CREATE ROLE [db_denydatareader]

GO

IF NOT EXISTS (SELECT * FROM sys.database_principals WHERE name = N'db_denydatawriter' AND type = 'R')
CREATE ROLE [db_denydatawriter]

GO

IF NOT EXISTS (SELECT * FROM sys.database_principals WHERE name = N'db_owner' AND type = 'R')
CREATE ROLE [db_owner]

GO

IF NOT EXISTS (SELECT * FROM sys.database_principals WHERE name = N'db_securityadmin' AND type = 'R')
CREATE ROLE [db_securityadmin]

GO

IF NOT EXISTS (SELECT * FROM sys.database_principals WHERE name = N'MailSender' AND type = 'R')
CREATE ROLE [MailSender]

GO

IF NOT EXISTS (SELECT * FROM sys.database_principals WHERE name = N'MailUser' AND type = 'R')
CREATE ROLE [MailUser]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Settings]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[Settings](
	[S_ID] [uniqueidentifier] NOT NULL,
	[sKey] [varchar](255) COLLATE Latin1_General_CI_AS NOT NULL,
	[Value] [varchar](max) COLLATE Latin1_General_CI_AS NULL,
	[Description] [text] COLLATE Latin1_General_CI_AS NULL,
 CONSTRAINT [PK_Settings] PRIMARY KEY NONCLUSTERED 
(
	[S_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[Settings] TO [MailSender] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_Settings_S_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[Settings] ADD  CONSTRAINT [DF_Settings_S_ID]  DEFAULT (newid()) FOR [S_ID]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tMail]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tMail](
	[M_ID] [uniqueidentifier] NOT NULL,
	[M_From] [varchar](255) COLLATE Latin1_General_CI_AS NULL,
	[M_To] [varchar](max) COLLATE Latin1_General_CI_AS NOT NULL,
	[M_Subject] [varchar](255) COLLATE Latin1_General_CI_AS NOT NULL,
	[M_Body] [varchar](max) COLLATE Latin1_General_CI_AS NOT NULL,
	[M_Error] [bit] NOT NULL,
	[M_LogoPath] [varchar](900) COLLATE Latin1_General_CI_AS NULL,
	[M_SignatureTemplate] [varchar](255) COLLATE Latin1_General_CI_AS NULL,
	[M_Attachments] [varchar](max) COLLATE Latin1_General_CI_AS NULL,
	[M_Archive] [bit] NOT NULL,
	[M_Queries] [varchar](max) COLLATE Latin1_General_CI_AS NULL,
	[M_Zip] [bit] NOT NULL,
	[M_ZipPassword] [varchar](50) COLLATE Latin1_General_CI_AS NULL,
 CONSTRAINT [PK_tMail] PRIMARY KEY CLUSTERED 
(
	[M_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[tMail] TO [MailSender] AS [dbo]

GO

GRANT INSERT ON [dbo].[tMail] TO [MailSender] AS [dbo]

GO

GRANT SELECT ON [dbo].[tMail] TO [MailSender] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tMail] TO [MailSender] AS [dbo]

GO

GRANT INSERT ON [dbo].[tMail] TO [MailUser] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tMail_M_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tMail] ADD  CONSTRAINT [DF_tMail_M_ID]  DEFAULT (newid()) FOR [M_ID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tMail_M_Error]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tMail] ADD  CONSTRAINT [DF_tMail_M_Error]  DEFAULT ((0)) FOR [M_Error]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tMail__M_Archive__0BC6C43E]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tMail] ADD  CONSTRAINT [DF__tMail__M_Archive__0BC6C43E]  DEFAULT ((0)) FOR [M_Archive]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tMail__M_Zip__30F848ED]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tMail] ADD  DEFAULT ((0)) FOR [M_Zip]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tMailArchive]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tMailArchive](
	[M_ID] [uniqueidentifier] NOT NULL,
	[M_From] [varchar](255) COLLATE Latin1_General_CI_AS NULL,
	[M_To] [varchar](max) COLLATE Latin1_General_CI_AS NOT NULL,
	[M_Subject] [varchar](255) COLLATE Latin1_General_CI_AS NOT NULL,
	[M_Body] [varchar](max) COLLATE Latin1_General_CI_AS NOT NULL,
	[M_LogoPath] [varchar](900) COLLATE Latin1_General_CI_AS NULL,
	[M_SignatureTemplate] [varchar](255) COLLATE Latin1_General_CI_AS NULL,
	[M_Date] [datetime] NOT NULL,
	[M_Attachments] [varchar](max) COLLATE Latin1_General_CI_AS NULL,
	[M_Queries] [varchar](max) COLLATE Latin1_General_CI_AS NULL,
	[M_Zip] [bit] NOT NULL,
	[M_ZipPassword] [varchar](50) COLLATE Latin1_General_CI_AS NULL,
 CONSTRAINT [PK_tMailArchive] PRIMARY KEY CLUSTERED 
(
	[M_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[tMailArchive] TO [MailSender] AS [dbo]

GO

GRANT INSERT ON [dbo].[tMailArchive] TO [MailSender] AS [dbo]

GO

GRANT SELECT ON [dbo].[tMailArchive] TO [MailSender] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tMailArchive] TO [MailSender] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tMailArchive_M_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tMailArchive] ADD  CONSTRAINT [DF_tMailArchive_M_ID]  DEFAULT (newid()) FOR [M_ID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tMailArch__M_Dat__145C0A3F]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tMailArchive] ADD  CONSTRAINT [DF__tMailArch__M_Dat__145C0A3F]  DEFAULT (getdate()) FOR [M_Date]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tMailArch__M_Zip__31EC6D26]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tMailArchive] ADD  DEFAULT ((0)) FOR [M_Zip]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spHELP_Migration_DropOldUsers]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spHELP_Migration_DropOldUsers] AS' 
END

GO

ALTER proc [dbo].[spHELP_Migration_DropOldUsers]
as

declare @SQL nvarchar(max), @M varchar(255)

set @SQL=''


DECLARE UC CURSOR LOCAL READ_ONLY FOR
SELECT [name]
from sysusers 
where (issqluser=1 or isntuser=1 or isntgroup=1)
	and [uid]>4

OPEN UC

FETCH NEXT FROM UC
INTO @M

WHILE (@@FETCH_STATUS = 0)
BEGIN

	set @SQL= 'DROP USER ['+@M+'] '

	exec dbo.sp_executesql @SQL

    FETCH NEXT FROM UC
    INTO @M
END

CLOSE UC

DEALLOCATE UC

--exec [dbo].[spHELP_Migration_DropOldUsers]



GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spMail_Delete]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spMail_Delete] AS' 
END

GO


ALTER proc [dbo].[spMail_Delete]
@ID uniqueidentifier
/*
Mail nach Versand löschen

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

delete from tMail where M_ID=@ID




GO

GRANT EXECUTE ON [dbo].[spMail_Delete] TO [MailSender] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spMail_FetchAll]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spMail_FetchAll] AS' 
END

GO


ALTER proc [dbo].[spMail_FetchAll]
/*
Alle Mails holen

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try

SELECT [M_ID]
		, M_FROM
		, [M_To]
		, [M_Subject]
		, [M_Body]
		, [M_LogoPath]
		, [M_SignatureTemplate] 
		, M_Attachments
		, M_Archive
		, M_Queries
		, M_Zip
		, M_ZipPassword
FROM [dbo].[tMail]
where [M_Error]=0


--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
--end catch



GO

GRANT EXECUTE ON [dbo].[spMail_FetchAll] TO [MailSender] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spMail_MoveToArchive]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spMail_MoveToArchive] AS' 
END

GO


ALTER proc [dbo].[spMail_MoveToArchive]
@M_ID uniqueidentifier
/*

Move mails to archive

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try


	INSERT INTO [dbo].[tMailArchive]
			   ([M_ID]
			   ,[M_From]
			   ,[M_To]
			   ,[M_Subject]
			   ,[M_Body]
			   ,[M_LogoPath]
			   ,[M_SignatureTemplate]
			   ,[M_Attachments]
			   , M_Queries
				, M_Zip
			, M_ZipPassword)
	SELECT [M_ID]
		  ,[M_From]
		  ,[M_To]
		  ,[M_Subject]
		  ,[M_Body]
		  ,[M_LogoPath]
		  ,[M_SignatureTemplate]
		  ,[M_Attachments]
		  , M_Queries
		, M_Zip
		, M_ZipPassword
	FROM [dbo].[tMail]
	where M_ID=@M_ID

	delete from tMail where M_ID=@M_ID

--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
--end catch




GO

GRANT EXECUTE ON [dbo].[spMail_MoveToArchive] TO [MailSender] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spMail_SetError]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spMail_SetError] AS' 
END

GO


ALTER proc [dbo].[spMail_SetError]
@ID uniqueidentifier
/*
Nach fehlgeschlagenem Versand Fehlerflag für Mail setzen

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

update tMail
set M_Error=1
where M_ID=@ID




GO

GRANT EXECUTE ON [dbo].[spMail_SetError] TO [MailSender] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spMail_Test]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spMail_Test] AS' 
END

GO


ALTER proc [dbo].[spMail_Test]

/*

Send a test amil

© 2019 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

	INSERT INTO [dbo].[tMail]
           ([M_From]
           ,[M_To]
           ,[M_Subject]
           ,[M_Body]
           ,[M_Error]
           ,[M_LogoPath]
           ,[M_SignatureTemplate]
           )
     VALUES
           ('noreply@test.de'
           ,'info@bodoconsult.de'
           ,'Testmail'
           ,'This is a test mail from BodoWebMailer'
           ,0
		   ,'c:\bodoconsult\Logos\BodoConsult.gif'
           ,'BodoConsultSignature')


GO

GRANT EXECUTE ON [dbo].[spMail_Test] TO [MailUser] AS [dbo]

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('1ecbcdf6-7c1e-4480-9c9b-20604d4679ab', 'MailAccount', '{"Instance":"DUm6pzjyRmyrtVcfEBGAzLRe9eSzrlwvrqjTESZ9W\u002BD87kNJXJBhIaXsqOHxLxcN","Tenant":"pHv\u002Be528zhKzixLTeqxgRvxTPQnNSrpOKKRrV13m1esLhld40CleJ7NwOPUVLpjj","ClientId":"rTcORYFNTvFK5ibW62M5/3Wbgp9QKIvDmX5i02RoJFBTwYADDonFn0oKhw\u002BkHTd7","ClientSecret":"HizkqBBLbwOqZBdof/GILvdhaWSBvdTPd9zg5ObY80VbbgKQj/OBEvVlZi0hueQa","UserName":"2qowzyJxaMjJ0CebEItQknID5UM9AMNTjqWwaJxH060=","Scope":"cQbrjWGZA13/VWDtT3AqhBduyZKxfJNu7p6kMFFc5GULlgUiJOZpvFjXf4LjX8oG","MailAddressSender":"2qowzyJxaMjJ0CebEItQknID5UM9AMNTjqWwaJxH060="}', 'JSON string with mail acccount object')

GO

