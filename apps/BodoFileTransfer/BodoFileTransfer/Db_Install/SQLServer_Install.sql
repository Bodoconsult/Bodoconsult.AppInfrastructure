
--
-- Database general
--
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = N'Faktura')
BEGIN
CREATE DATABASE [Faktura]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'FakturaDB_dat', FILENAME = N'D:\SQLData\faktura.mdf' , SIZE = 11456KB , MAXSIZE = UNLIMITED, FILEGROWTH = 10%)
 LOG ON 
( NAME = N'FakturaDB_log', FILENAME = N'D:\SQLData\Faktura_1.ldf' , SIZE = 1280KB , MAXSIZE = UNLIMITED, FILEGROWTH = 10%)
 COLLATE SQL_Latin1_General_CP1_CI_AS
 WITH CATALOG_COLLATION = DATABASE_DEFAULT, LEDGER = OFF
END


GO

IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [Faktura].[dbo].[sp_fulltext_database] @action = 'disable'
end

GO

ALTER DATABASE [Faktura] SET ANSI_NULL_DEFAULT OFF 

GO

ALTER DATABASE [Faktura] SET ANSI_NULLS OFF 

GO

ALTER DATABASE [Faktura] SET ANSI_PADDING OFF 

GO

ALTER DATABASE [Faktura] SET ANSI_WARNINGS OFF 

GO

ALTER DATABASE [Faktura] SET ARITHABORT OFF 

GO

ALTER DATABASE [Faktura] SET AUTO_CLOSE OFF 

GO

ALTER DATABASE [Faktura] SET AUTO_SHRINK ON 

GO

ALTER DATABASE [Faktura] SET AUTO_UPDATE_STATISTICS ON 

GO

ALTER DATABASE [Faktura] SET CURSOR_CLOSE_ON_COMMIT OFF 

GO

ALTER DATABASE [Faktura] SET CURSOR_DEFAULT  GLOBAL 

GO

ALTER DATABASE [Faktura] SET CONCAT_NULL_YIELDS_NULL OFF 

GO

ALTER DATABASE [Faktura] SET NUMERIC_ROUNDABORT OFF 

GO

ALTER DATABASE [Faktura] SET QUOTED_IDENTIFIER OFF 

GO

ALTER DATABASE [Faktura] SET RECURSIVE_TRIGGERS OFF 

GO

ALTER DATABASE [Faktura] SET  DISABLE_BROKER 

GO

ALTER DATABASE [Faktura] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 

GO

ALTER DATABASE [Faktura] SET DATE_CORRELATION_OPTIMIZATION OFF 

GO

ALTER DATABASE [Faktura] SET TRUSTWORTHY OFF 

GO

ALTER DATABASE [Faktura] SET ALLOW_SNAPSHOT_ISOLATION OFF 

GO

ALTER DATABASE [Faktura] SET PARAMETERIZATION SIMPLE 

GO

ALTER DATABASE [Faktura] SET READ_COMMITTED_SNAPSHOT OFF 

GO

ALTER DATABASE [Faktura] SET HONOR_BROKER_PRIORITY OFF 

GO

ALTER DATABASE [Faktura] SET RECOVERY SIMPLE 

GO

ALTER DATABASE [Faktura] SET  MULTI_USER 

GO

ALTER DATABASE [Faktura] SET PAGE_VERIFY NONE  

GO

ALTER DATABASE [Faktura] SET DB_CHAINING OFF 

GO

ALTER DATABASE [Faktura] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 

GO

ALTER DATABASE [Faktura] SET TARGET_RECOVERY_TIME = 0 SECONDS 

GO

ALTER DATABASE [Faktura] SET DELAYED_DURABILITY = DISABLED 

GO

ALTER DATABASE [Faktura] SET ACCELERATED_DATABASE_RECOVERY = OFF  

GO

ALTER DATABASE [Faktura] SET QUERY_STORE = OFF

GO

ALTER DATABASE [Faktura] SET  READ_WRITE 

GO


--
-- Use database
--
USE [Faktura];

GO


--
-- Roles
--
IF NOT EXISTS (SELECT * FROM sys.database_principals WHERE name = N'Admin' AND type = 'R')
CREATE ROLE [Admin]

GO

IF NOT EXISTS (SELECT * FROM sys.database_principals WHERE name = N'D_View' AND type = 'R')
CREATE ROLE [D_View]

GO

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

IF NOT EXISTS (SELECT * FROM sys.database_principals WHERE name = N'EÜRechnung' AND type = 'R')
CREATE ROLE [EÜRechnung]

GO

IF NOT EXISTS (SELECT * FROM sys.database_principals WHERE name = N'Faktura' AND type = 'R')
CREATE ROLE [Faktura]

GO

IF NOT EXISTS (SELECT * FROM sys.database_principals WHERE name = N'Mitarbeiter' AND type = 'R')
CREATE ROLE [Mitarbeiter]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[AK_Aktion]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[AK_Aktion](
	[AK_ID] [uniqueidentifier] NOT NULL,
	[AK_O_ID] [uniqueidentifier] NOT NULL,
	[AK_Datum] [smalldatetime] NOT NULL,
	[AK_Owner] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[AK_Aktion] [text] COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[AK_Wer] [char](1) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
 CONSTRAINT [PK_AK_Aktion] PRIMARY KEY NONCLUSTERED 
(
	[AK_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 100, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[AK_Aktion] TO [Admin] AS [dbo]

GO

GRANT SELECT ON [dbo].[AK_Aktion] TO [EÜRechnung] AS [dbo]

GO

GRANT UPDATE ON [dbo].[AK_Aktion] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[AK_Aktion] TO [Faktura] AS [dbo]

GO

GRANT UPDATE ON [dbo].[AK_Aktion] TO [Faktura] AS [dbo]

GO

GRANT SELECT ON [dbo].[AK_Aktion] TO [Mitarbeiter] AS [dbo]

GO

GRANT UPDATE ON [dbo].[AK_Aktion] TO [Mitarbeiter] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_AK_Aktion_AK_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[AK_Aktion] ADD  CONSTRAINT [DF_AK_Aktion_AK_ID]  DEFAULT (newid()) FOR [AK_ID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_AK_Aktion_AK_Datum]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[AK_Aktion] ADD  CONSTRAINT [DF_AK_Aktion_AK_Datum]  DEFAULT (getdate()) FOR [AK_Datum]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_AK_Aktion_AK_Owner]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[AK_Aktion] ADD  CONSTRAINT [DF_AK_Aktion_AK_Owner]  DEFAULT (user_name()) FOR [AK_Owner]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_AK_Aktion_AK_Wer]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[AK_Aktion] ADD  CONSTRAINT [DF_AK_Aktion_AK_Wer]  DEFAULT ('I') FOR [AK_Wer]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[HELP_Scripting]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[HELP_Scripting](
	[HS_Table] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
 CONSTRAINT [PK_HELP_Scripting] PRIMARY KEY CLUSTERED 
(
	[HS_Table] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[HELP_Scripting] TO [Admin] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Settings]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[Settings](
	[S_ID] [uniqueidentifier] ROWGUIDCOL  NOT NULL,
	[sKey] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[Value] [varchar](max) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[Description] [text] COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
 CONSTRAINT [PK_Settings] PRIMARY KEY NONCLUSTERED 
(
	[S_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[Settings] TO [Admin] AS [dbo]

GO

GRANT DELETE ON [dbo].[Settings] TO [EÜRechnung] AS [dbo]

GO

GRANT INSERT ON [dbo].[Settings] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[Settings] TO [EÜRechnung] AS [dbo]

GO

GRANT UPDATE ON [dbo].[Settings] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[Settings] TO [Faktura] AS [dbo]

GO

GRANT SELECT ON [dbo].[Settings] TO [Mitarbeiter] AS [dbo]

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

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[ST_Dokument]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[ST_Dokument](
	[D_ID] [uniqueidentifier] NOT NULL,
	[D_O_ID] [uniqueidentifier] NOT NULL,
	[D_Typ] [varchar](10) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[D_Path] [varchar](2000) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[D_Datum] [datetime] NOT NULL,
	[D_User] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[D_Count] [bit] NOT NULL,
	[D_Show] [bit] NOT NULL,
 CONSTRAINT [PK_ST_Dokumente] PRIMARY KEY CLUSTERED 
(
	[D_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[ST_Dokument] TO [Admin] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_ST_Dokumente_D_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[ST_Dokument] ADD  CONSTRAINT [DF_ST_Dokumente_D_ID]  DEFAULT (newid()) FOR [D_ID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_ST_Dokumente_D_Datum]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[ST_Dokument] ADD  CONSTRAINT [DF_ST_Dokumente_D_Datum]  DEFAULT (getdate()) FOR [D_Datum]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_ST_Dokumente_D_User]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[ST_Dokument] ADD  CONSTRAINT [DF_ST_Dokumente_D_User]  DEFAULT (user_name()) FOR [D_User]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__st_dokume__D_Cou__0D7ACDDD]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[ST_Dokument] ADD  DEFAULT (1) FOR [D_Count]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__st_dokume__D_Sho__634F89E7]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[ST_Dokument] ADD  DEFAULT (0) FOR [D_Show]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[ST_DokumentExtension]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[ST_DokumentExtension](
	[DE_ID] [uniqueidentifier] NOT NULL,
	[DE_ExtAlt] [varchar](10) COLLATE Latin1_General_CI_AS NOT NULL,
	[DE_ExtNeu] [varchar](10) COLLATE Latin1_General_CI_AS NOT NULL,
 CONSTRAINT [PK_ST_DokumentExtension] PRIMARY KEY CLUSTERED 
(
	[DE_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[ST_DokumentExtension] TO [Admin] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_ST_DokumentExtension_DE_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[ST_DokumentExtension] ADD  CONSTRAINT [DF_ST_DokumentExtension_DE_ID]  DEFAULT (newid()) FOR [DE_ID]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[ST_DokumentIdentifier]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[ST_DokumentIdentifier](
	[DI_ID] [uniqueidentifier] NOT NULL,
	[DI_Name] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[DI_Path] [varchar](900) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
 CONSTRAINT [PK_ST_DokumentIdentifier] PRIMARY KEY NONCLUSTERED 
(
	[DI_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[ST_DokumentIdentifier] TO [Admin] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_Table_1_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[ST_DokumentIdentifier] ADD  CONSTRAINT [DF_Table_1_ID]  DEFAULT (newid()) FOR [DI_ID]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[ST_DokumentKill]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[ST_DokumentKill](
	[DK_ID] [uniqueidentifier] NOT NULL,
	[DK_Name] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
 CONSTRAINT [PK_ST_DokumentKill] PRIMARY KEY CLUSTERED 
(
	[DK_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[ST_DokumentKill] TO [Admin] AS [dbo]

GO

GRANT DELETE ON [dbo].[ST_DokumentKill] TO [D_View] AS [dbo]

GO

GRANT INSERT ON [dbo].[ST_DokumentKill] TO [D_View] AS [dbo]

GO

GRANT SELECT ON [dbo].[ST_DokumentKill] TO [D_View] AS [dbo]

GO

GRANT UPDATE ON [dbo].[ST_DokumentKill] TO [D_View] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_ST_DokumentKill_SK_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[ST_DokumentKill] ADD  CONSTRAINT [DF_ST_DokumentKill_SK_ID]  DEFAULT (newid()) FOR [DK_ID]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[ST_DokumentTyp]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[ST_DokumentTyp](
	[DT_ID] [uniqueidentifier] NOT NULL,
	[DT_Typ] [varchar](10) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[DT_Bezeichnung] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[DT_Find] [text] COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[DT_FindStandard] [bit] NOT NULL,
 CONSTRAINT [PK_ST_DokumentTyp] PRIMARY KEY CLUSTERED 
(
	[DT_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[ST_DokumentTyp] TO [Admin] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_ST_DokumentTyp_DT_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[ST_DokumentTyp] ADD  CONSTRAINT [DF_ST_DokumentTyp_DT_ID]  DEFAULT (newid()) FOR [DT_ID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__ST_Dokume__DT_Fi__7A67F969]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[ST_DokumentTyp] ADD  DEFAULT (0) FOR [DT_FindStandard]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[t_Auswertungen]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[t_Auswertungen](
	[A_ID] [int] NOT NULL,
	[A_Kurz] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[A_Titel] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[A_SQL] [varchar](1000) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[A_Format] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[A_Paper] [bit] NOT NULL,
	[A_GUID] [uniqueidentifier] NOT NULL,
	[A_StartColSum] [tinyint] NULL,
	[A_Remark] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[A_VBA] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[A_Report] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[A_Form] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[A_FormModus] [tinyint] NULL,
	[A_Tmp] [bit] NOT NULL,
	[A_Vorlage] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
 CONSTRAINT [PK_t_Auswertung] PRIMARY KEY NONCLUSTERED 
(
	[A_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[t_Auswertungen] TO [Admin] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_t_Auswertungen_A_Format]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_Auswertungen] ADD  CONSTRAINT [DF_t_Auswertungen_A_Format]  DEFAULT ('#,##0.00') FOR [A_Format]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_t_Auswertungen_A_Paper]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_Auswertungen] ADD  CONSTRAINT [DF_t_Auswertungen_A_Paper]  DEFAULT (0) FOR [A_Paper]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_t_Auswertungen_A_GUID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_Auswertungen] ADD  CONSTRAINT [DF_t_Auswertungen_A_GUID]  DEFAULT (newid()) FOR [A_GUID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__t_Auswert__A_Tmp__6ECC298B]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_Auswertungen] ADD  DEFAULT ((0)) FOR [A_Tmp]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[t_Menu]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[t_Menu](
	[M_Sort] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[M_ID] [int] NOT NULL,
	[m_user] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
 CONSTRAINT [PK_t_Menu] PRIMARY KEY NONCLUSTERED 
(
	[M_ID] ASC,
	[m_user] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[t_Menu] TO [Admin] AS [dbo]

GO

GRANT SELECT ON [dbo].[t_Menu] TO [Mitarbeiter] AS [dbo]

GO

GRANT DELETE ON [dbo].[t_Menu] TO [public] AS [dbo]

GO

GRANT INSERT ON [dbo].[t_Menu] TO [public] AS [dbo]

GO

GRANT SELECT ON [dbo].[t_Menu] TO [public] AS [dbo]

GO

GRANT UPDATE ON [dbo].[t_Menu] TO [public] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__t_menu__m_user__1DE37608]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_Menu] ADD  CONSTRAINT [DF__t_menu__m_user__1DE37608]  DEFAULT ('master') FOR [m_user]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[t_MenuFavorites]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[t_MenuFavorites](
	[MF_ID] [uniqueidentifier] NOT NULL,
	[MF_User] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[MF_MS_ID] [int] NULL,
 CONSTRAINT [PK_t_MenuFavorites] PRIMARY KEY CLUSTERED 
(
	[MF_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[t_MenuFavorites] TO [Admin] AS [dbo]

GO

GRANT DELETE ON [dbo].[t_MenuFavorites] TO [public] AS [dbo]

GO

GRANT INSERT ON [dbo].[t_MenuFavorites] TO [public] AS [dbo]

GO

GRANT SELECT ON [dbo].[t_MenuFavorites] TO [public] AS [dbo]

GO

GRANT UPDATE ON [dbo].[t_MenuFavorites] TO [public] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_t_MenuFavorites_MF_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_MenuFavorites] ADD  CONSTRAINT [DF_t_MenuFavorites_MF_ID]  DEFAULT (newid()) FOR [MF_ID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_t_MenuFavorites_MF_User]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_MenuFavorites] ADD  CONSTRAINT [DF_t_MenuFavorites_MF_User]  DEFAULT (user_name()) FOR [MF_User]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[t_MenuRibbons]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[t_MenuRibbons](
	[RIB_GUID] [uniqueidentifier] NOT NULL,
	[RIB_Name] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[RIB_XML] [varchar](max) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
 CONSTRAINT [PK_t_MenuRibbons] PRIMARY KEY CLUSTERED 
(
	[RIB_GUID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[t_MenuRibbons] TO [Admin] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_t_MenuRibbons_RIB_GUID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_MenuRibbons] ADD  CONSTRAINT [DF_t_MenuRibbons_RIB_GUID]  DEFAULT (newid()) FOR [RIB_GUID]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[t_MenuStructure]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[t_MenuStructure](
	[MS_ID] [int] NOT NULL,
	[MS_Buttontext] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[MS_Title] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[MS_Description] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[MS_RelatedToMenuID] [int] NULL,
	[MS_GUID] [uniqueidentifier] NOT NULL,
	[MS_SortID] [int] NULL,
	[MS_Form] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[MS_Modus] [tinyint] NULL,
	[MS_DataSheet] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[MS_Function] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[MS_Active] [bit] NOT NULL,
	[MS_User] [varchar](4000) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[MS_FormModus] [tinyint] NULL,
	[MS_Start] [int] NULL,
	[MS_Favorite] [bit] NOT NULL,
 CONSTRAINT [PK_t_MenuStructure] PRIMARY KEY CLUSTERED 
(
	[MS_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[t_MenuStructure] TO [Admin] AS [dbo]

GO

GRANT SELECT ON [dbo].[t_MenuStructure] TO [Mitarbeiter] AS [dbo]

GO

GRANT SELECT ON [dbo].[t_MenuStructure] TO [public] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_t_MenuStructure_MS_GUID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_MenuStructure] ADD  CONSTRAINT [DF_t_MenuStructure_MS_GUID]  DEFAULT (newid()) FOR [MS_GUID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_t_MenuStructure_MS_Active]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_MenuStructure] ADD  CONSTRAINT [DF_t_MenuStructure_MS_Active]  DEFAULT (1) FOR [MS_Active]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__t_MenuStr__MS_Fa__6E971F61]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_MenuStructure] ADD  DEFAULT ((0)) FOR [MS_Favorite]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[t_MenuUser]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[t_MenuUser](
	[MU_User] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[MU_Prozent] [float] NOT NULL,
	[MU_Color10] [int] NOT NULL,
	[MU_Color11] [int] NOT NULL,
	[MU_Color20] [int] NOT NULL,
	[MU_Color21] [int] NOT NULL,
	[MU_Color30] [int] NOT NULL,
	[MU_Color31] [int] NOT NULL,
	[MU_RibbonXML] [varchar](max) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[MU_Color12] [int] NOT NULL,
 CONSTRAINT [PK_t_MenuUser] PRIMARY KEY CLUSTERED 
(
	[MU_User] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[t_MenuUser] TO [Admin] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_t_MenuUser_MU_Prozent]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_MenuUser] ADD  CONSTRAINT [DF_t_MenuUser_MU_Prozent]  DEFAULT (0.37) FOR [MU_Prozent]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__t_menuUse__MU_Co__623B6A1D]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_MenuUser] ADD  DEFAULT (12632256) FOR [MU_Color10]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__t_menuUse__MU_Co__632F8E56]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_MenuUser] ADD  DEFAULT (0) FOR [MU_Color11]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__t_menuUse__MU_Co__6423B28F]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_MenuUser] ADD  DEFAULT (12632256) FOR [MU_Color20]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__t_menuUse__MU_Co__6517D6C8]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_MenuUser] ADD  DEFAULT (0) FOR [MU_Color21]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__t_menuUse__MU_Co__660BFB01]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_MenuUser] ADD  DEFAULT (12632256) FOR [MU_Color30]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__t_menuUse__MU_Co__67001F3A]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_MenuUser] ADD  DEFAULT (0) FOR [MU_Color31]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__t_MenuUse__MU_Co__3F3D11FA]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_MenuUser] ADD  DEFAULT ((15918812)) FOR [MU_Color12]
END


GO

/****** Cannot script Unresolved Entities : Server[@Name='BCGS03DS']/Database[@Name='Faktura']/UnresolvedEntity[@Name='inserted'] ******/

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tAbrechnung]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tAbrechnung](
	[AB_ID] [uniqueidentifier] ROWGUIDCOL  NOT NULL,
	[AB_A_ID] [uniqueidentifier] NULL,
	[AB_Leistung] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[AB_MwST] [money] NULL,
	[AB_Netto] [money] NULL,
	[AB_Menge] [money] NULL,
	[AB_Bemerkung] [varchar](500) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[AB_MA_ID] [uniqueidentifier] NULL,
	[AB_Einheit] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[AB_IstRechnung] [bit] NULL,
	[AB_KID] [uniqueidentifier] NULL,
	[AB_R_ID] [uniqueidentifier] NULL,
	[AB_Datum] [datetime] NOT NULL,
	[AB_TimeStamp] [timestamp] NOT NULL,
	[AB_DateCreated] [datetime] NOT NULL,
	[AB_LastUpdated] [datetime] NOT NULL,
 CONSTRAINT [PK_tAbrechnung] PRIMARY KEY NONCLUSTERED 
(
	[AB_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[tAbrechnung] TO [Admin] AS [dbo]

GO

GRANT DELETE ON [dbo].[tAbrechnung] TO [EÜRechnung] AS [dbo]

GO

GRANT INSERT ON [dbo].[tAbrechnung] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[tAbrechnung] TO [EÜRechnung] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tAbrechnung] TO [EÜRechnung] AS [dbo]

GO

GRANT DELETE ON [dbo].[tAbrechnung] TO [Faktura] AS [dbo]

GO

GRANT INSERT ON [dbo].[tAbrechnung] TO [Faktura] AS [dbo]

GO

GRANT SELECT ON [dbo].[tAbrechnung] TO [Faktura] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tAbrechnung] TO [Faktura] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tAbrechnung_AB_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAbrechnung] ADD  CONSTRAINT [DF_tAbrechnung_AB_ID]  DEFAULT (newid()) FOR [AB_ID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tAbrechnung_AB_MwST]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAbrechnung] ADD  CONSTRAINT [DF_tAbrechnung_AB_MwST]  DEFAULT (0) FOR [AB_MwST]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tAbrechnung_AB_Netto]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAbrechnung] ADD  CONSTRAINT [DF_tAbrechnung_AB_Netto]  DEFAULT (0) FOR [AB_Netto]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tAbrechnung_AB_Menge]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAbrechnung] ADD  CONSTRAINT [DF_tAbrechnung_AB_Menge]  DEFAULT (0) FOR [AB_Menge]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tAbrechnung_AB_IstRechnung]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAbrechnung] ADD  CONSTRAINT [DF_tAbrechnung_AB_IstRechnung]  DEFAULT (0) FOR [AB_IstRechnung]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tAbrechnu__AB_Da__109731AA]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAbrechnung] ADD  DEFAULT (getdate()) FOR [AB_Datum]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tAbrechnu__AB_Da__44F5EB50]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAbrechnung] ADD  DEFAULT (getdate()) FOR [AB_DateCreated]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tAbrechnu__AB_La__4C970D18]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAbrechnung] ADD  DEFAULT (getdate()) FOR [AB_LastUpdated]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tAdressen]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tAdressen](
	[A_ID] [uniqueidentifier] NOT NULL,
	[A_Firma] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[A_Zuname] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[A_Vorname] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[A_Strasse] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[A_PLZ] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[A_Ort] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[A_Telefon] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[A_TelefonPrivat] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[A_Mobil] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[A_MobilPrivat] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[A_Fax] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[A_FaxPrivat] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[A_eMail] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[A_eMailPrivat] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[A_Privat] [bit] NULL,
	[A_AK_ID] [uniqueidentifier] NULL,
	[A_Land] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[A_StrassePrivat] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[A_PLZPrivat] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[A_OrtPrivat] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[A_LandPrivat] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[A_Geburtstag] [smalldatetime] NULL,
	[a_funktion] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[A_Geschlecht] [char](1) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[A_Bemerkung] [text] COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[A_DateCreated] [datetime] NOT NULL,
	[A_LastUpdated] [datetime] NOT NULL,
	[A_DSGVO_Sperre] [bit] NOT NULL,
 CONSTRAINT [PK_Adressen] PRIMARY KEY CLUSTERED 
(
	[A_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[tAdressen] TO [Admin] AS [dbo]

GO

GRANT DELETE ON [dbo].[tAdressen] TO [Mitarbeiter] AS [dbo]

GO

GRANT INSERT ON [dbo].[tAdressen] TO [Mitarbeiter] AS [dbo]

GO

GRANT SELECT ON [dbo].[tAdressen] TO [Mitarbeiter] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tAdressen] TO [Mitarbeiter] AS [dbo]

GO

GRANT DELETE ON [dbo].[tAdressen] TO [public] AS [dbo]

GO

GRANT INSERT ON [dbo].[tAdressen] TO [public] AS [dbo]

GO

GRANT SELECT ON [dbo].[tAdressen] TO [public] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tAdressen] TO [public] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_Adressen_A_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAdressen] ADD  CONSTRAINT [DF_Adressen_A_ID]  DEFAULT (newid()) FOR [A_ID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_Adressen_A_Privat]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAdressen] ADD  CONSTRAINT [DF_Adressen_A_Privat]  DEFAULT (0) FOR [A_Privat]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tAdressen__A_Dat__42197EA5]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAdressen] ADD  DEFAULT (getdate()) FOR [A_DateCreated]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tAdressen__A_Las__49BAA06D]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAdressen] ADD  DEFAULT (getdate()) FOR [A_LastUpdated]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tAdressen__A_DSG__5808BFC4]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAdressen] ADD  DEFAULT ((0)) FOR [A_DSGVO_Sperre]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tAdressenGruppenZuordnung]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tAdressenGruppenZuordnung](
	[AGZ_ID] [uniqueidentifier] NOT NULL,
	[AGZ_AK_ID] [uniqueidentifier] NOT NULL,
	[AGZ_AG_ID] [uniqueidentifier] NOT NULL,
 CONSTRAINT [PK_tAdressenGruppenZuordnung] PRIMARY KEY CLUSTERED 
(
	[AGZ_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[tAdressenGruppenZuordnung] TO [Admin] AS [dbo]

GO

GRANT DELETE ON [dbo].[tAdressenGruppenZuordnung] TO [EÜRechnung] AS [dbo]

GO

GRANT INSERT ON [dbo].[tAdressenGruppenZuordnung] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[tAdressenGruppenZuordnung] TO [EÜRechnung] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tAdressenGruppenZuordnung] TO [EÜRechnung] AS [dbo]

GO

GRANT DELETE ON [dbo].[tAdressenGruppenZuordnung] TO [Faktura] AS [dbo]

GO

GRANT INSERT ON [dbo].[tAdressenGruppenZuordnung] TO [Faktura] AS [dbo]

GO

GRANT SELECT ON [dbo].[tAdressenGruppenZuordnung] TO [Faktura] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tAdressenGruppenZuordnung] TO [Faktura] AS [dbo]

GO

GRANT DELETE ON [dbo].[tAdressenGruppenZuordnung] TO [Mitarbeiter] AS [dbo]

GO

GRANT INSERT ON [dbo].[tAdressenGruppenZuordnung] TO [Mitarbeiter] AS [dbo]

GO

GRANT SELECT ON [dbo].[tAdressenGruppenZuordnung] TO [Mitarbeiter] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tAdressenGruppenZuordnung] TO [Mitarbeiter] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tAdressenGruppenZuordnung_AGZ_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAdressenGruppenZuordnung] ADD  CONSTRAINT [DF_tAdressenGruppenZuordnung_AGZ_ID]  DEFAULT (newid()) FOR [AGZ_ID]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tAdressGruppen]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tAdressGruppen](
	[AG_ID] [uniqueidentifier] NOT NULL,
	[AG_Name] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
 CONSTRAINT [PK_tAdressGruppen] PRIMARY KEY CLUSTERED 
(
	[AG_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[tAdressGruppen] TO [Admin] AS [dbo]

GO

GRANT DELETE ON [dbo].[tAdressGruppen] TO [EÜRechnung] AS [dbo]

GO

GRANT INSERT ON [dbo].[tAdressGruppen] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[tAdressGruppen] TO [EÜRechnung] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tAdressGruppen] TO [EÜRechnung] AS [dbo]

GO

GRANT DELETE ON [dbo].[tAdressGruppen] TO [Faktura] AS [dbo]

GO

GRANT INSERT ON [dbo].[tAdressGruppen] TO [Faktura] AS [dbo]

GO

GRANT SELECT ON [dbo].[tAdressGruppen] TO [Faktura] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tAdressGruppen] TO [Faktura] AS [dbo]

GO

GRANT DELETE ON [dbo].[tAdressGruppen] TO [Mitarbeiter] AS [dbo]

GO

GRANT INSERT ON [dbo].[tAdressGruppen] TO [Mitarbeiter] AS [dbo]

GO

GRANT SELECT ON [dbo].[tAdressGruppen] TO [Mitarbeiter] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tAdressGruppen] TO [Mitarbeiter] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tAdressGruppen_AG_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAdressGruppen] ADD  CONSTRAINT [DF_tAdressGruppen_AG_ID]  DEFAULT (newid()) FOR [AG_ID]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tAdressKategorien]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tAdressKategorien](
	[AK_ID] [uniqueidentifier] NOT NULL,
	[AK_Name] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
 CONSTRAINT [PK_tAdressKategorien] PRIMARY KEY CLUSTERED 
(
	[AK_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[tAdressKategorien] TO [Admin] AS [dbo]

GO

GRANT DELETE ON [dbo].[tAdressKategorien] TO [Mitarbeiter] AS [dbo]

GO

GRANT INSERT ON [dbo].[tAdressKategorien] TO [Mitarbeiter] AS [dbo]

GO

GRANT SELECT ON [dbo].[tAdressKategorien] TO [Mitarbeiter] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tAdressKategorien] TO [Mitarbeiter] AS [dbo]

GO

GRANT DELETE ON [dbo].[tAdressKategorien] TO [public] AS [dbo]

GO

GRANT INSERT ON [dbo].[tAdressKategorien] TO [public] AS [dbo]

GO

GRANT SELECT ON [dbo].[tAdressKategorien] TO [public] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tAdressKategorien] TO [public] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tAdressKategorien_AK_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAdressKategorien] ADD  CONSTRAINT [DF_tAdressKategorien_AK_ID]  DEFAULT (newid()) FOR [AK_ID]
END


GO

/****** Cannot script Unresolved Entities : Server[@Name='BCGS03DS']/Database[@Name='Faktura']/UnresolvedEntity[@Name='inserted'] ******/

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tAnsprechpartner]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tAnsprechpartner](
	[AP_ID] [uniqueidentifier] ROWGUIDCOL  NOT NULL,
	[AP_K_ID] [uniqueidentifier] NOT NULL,
	[AP_Zuname] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[AP_Vorname] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[AP_Anrede] [varchar](15) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[AP_Tel] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[AP_Fax] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[AP_eMail] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[AP_AnredeBrief] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[AP_Mobil] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[AP_Titel] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[AP_Position] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[AP_Hinweise] [text] COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[AP_Aktiv] [bit] NOT NULL,
	[AP_DateCreated] [datetime] NOT NULL,
	[AP_LastUpdated] [datetime] NOT NULL,
	[AP_DSGVO_Sperre] [bit] NOT NULL,
	[AP_Referenz] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
 CONSTRAINT [PK_tAnsprechpartner] PRIMARY KEY NONCLUSTERED 
(
	[AP_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[tAnsprechpartner] TO [Admin] AS [dbo]

GO

GRANT DELETE ON [dbo].[tAnsprechpartner] TO [EÜRechnung] AS [dbo]

GO

GRANT INSERT ON [dbo].[tAnsprechpartner] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[tAnsprechpartner] TO [EÜRechnung] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tAnsprechpartner] TO [EÜRechnung] AS [dbo]

GO

GRANT DELETE ON [dbo].[tAnsprechpartner] TO [Faktura] AS [dbo]

GO

GRANT INSERT ON [dbo].[tAnsprechpartner] TO [Faktura] AS [dbo]

GO

GRANT SELECT ON [dbo].[tAnsprechpartner] TO [Faktura] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tAnsprechpartner] TO [Faktura] AS [dbo]

GO

GRANT DELETE ON [dbo].[tAnsprechpartner] TO [Mitarbeiter] AS [dbo]

GO

GRANT INSERT ON [dbo].[tAnsprechpartner] TO [Mitarbeiter] AS [dbo]

GO

GRANT SELECT ON [dbo].[tAnsprechpartner] TO [Mitarbeiter] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tAnsprechpartner] TO [Mitarbeiter] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tAnsprechpartner_AP_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAnsprechpartner] ADD  CONSTRAINT [DF_tAnsprechpartner_AP_ID]  DEFAULT (newid()) FOR [AP_ID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tAnsprech__AP_Ak__507CAC95]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAnsprechpartner] ADD  DEFAULT ((1)) FOR [AP_Aktiv]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tAnsprech__AP_Da__430DA2DE]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAnsprechpartner] ADD  DEFAULT (getdate()) FOR [AP_DateCreated]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tAnsprech__AP_La__4AAEC4A6]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAnsprechpartner] ADD  DEFAULT (getdate()) FOR [AP_LastUpdated]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tAnsprech__AP_DS__58FCE3FD]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAnsprechpartner] ADD  DEFAULT ((0)) FOR [AP_DSGVO_Sperre]
END


GO

/****** Cannot script Unresolved Entities : Server[@Name='BCGS03DS']/Database[@Name='Faktura']/UnresolvedEntity[@Name='inserted'] ******/

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tAuftrag]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tAuftrag](
	[A_ID] [uniqueidentifier] ROWGUIDCOL  NOT NULL,
	[A_K_ID] [uniqueidentifier] NOT NULL,
	[A_Nr] [int] NOT NULL,
	[A_Titel] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[A_Datum] [datetime] NULL,
	[A_Bestellnummer] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[A_Aktenzeichen] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[A_Endtermin] [datetime] NULL,
	[A_Finale] [datetime] NULL,
	[A_ErledigtAm] [datetime] NULL,
	[A_Bemerkung] [text] COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[A_MA_ID] [uniqueidentifier] NULL,
	[A_R_MA_ID] [uniqueidentifier] NULL,
	[A_AP_ID] [uniqueidentifier] NULL,
	[A_KID] [uniqueidentifier] NULL,
	[A_TYP] [tinyint] NULL,
	[A_Berichtsbrief] [bit] NOT NULL,
	[A_DPA_Bericht] [bit] NOT NULL,
	[A_Kosten] [bit] NOT NULL,
	[A_Auftragsunterlagen] [bit] NOT NULL,
	[A_Unterlagendatum] [smalldatetime] NULL,
	[A_Rechung] [smallint] NULL,
	[A_Leist] [smallint] NULL,
	[A_OffLeist] [smallint] NULL,
	[A_Path] [varchar](900) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[A_DocIdentifier] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[A_Stichwörter] [varchar](1000) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[A_Links] [varchar](500) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[A_Umsatz] [float] NULL,
	[A_Checked] [bit] NOT NULL,
	[A_Wiederaufnahme] [datetime] NOT NULL,
	[A_Kostenrahmen] [int] NULL,
	[A_V_MA_ID] [uniqueidentifier] NULL,
	[A_DateCreated] [datetime] NOT NULL,
	[A_LastUpdated] [datetime] NOT NULL,
 CONSTRAINT [PK_tAuftrag] PRIMARY KEY NONCLUSTERED 
(
	[A_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[tAuftrag] TO [Admin] AS [dbo]

GO

GRANT DELETE ON [dbo].[tAuftrag] TO [EÜRechnung] AS [dbo]

GO

GRANT INSERT ON [dbo].[tAuftrag] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[tAuftrag] TO [EÜRechnung] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tAuftrag] TO [EÜRechnung] AS [dbo]

GO

GRANT DELETE ON [dbo].[tAuftrag] TO [Faktura] AS [dbo]

GO

GRANT INSERT ON [dbo].[tAuftrag] TO [Faktura] AS [dbo]

GO

GRANT SELECT ON [dbo].[tAuftrag] TO [Faktura] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tAuftrag] TO [Faktura] AS [dbo]

GO

GRANT SELECT ON [dbo].[tAuftrag] TO [Mitarbeiter] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tAuftrag_A_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAuftrag] ADD  CONSTRAINT [DF_tAuftrag_A_ID]  DEFAULT (newid()) FOR [A_ID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tAuftrag_A_Datum]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAuftrag] ADD  CONSTRAINT [DF_tAuftrag_A_Datum]  DEFAULT (getdate()) FOR [A_Datum]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tAuftrag_A_TYP]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAuftrag] ADD  CONSTRAINT [DF_tAuftrag_A_TYP]  DEFAULT (0) FOR [A_TYP]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tAuftrag_A_Berichtsbrief]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAuftrag] ADD  CONSTRAINT [DF_tAuftrag_A_Berichtsbrief]  DEFAULT (0) FOR [A_Berichtsbrief]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tAuftrag_A_DPA_Bericht]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAuftrag] ADD  CONSTRAINT [DF_tAuftrag_A_DPA_Bericht]  DEFAULT (0) FOR [A_DPA_Bericht]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tAuftrag_A_Kosten]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAuftrag] ADD  CONSTRAINT [DF_tAuftrag_A_Kosten]  DEFAULT (0) FOR [A_Kosten]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tAuftrag_A_Auftragsunterlagen]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAuftrag] ADD  CONSTRAINT [DF_tAuftrag_A_Auftragsunterlagen]  DEFAULT (0) FOR [A_Auftragsunterlagen]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tAuftrag__A_Chec__2B803210]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAuftrag] ADD  DEFAULT ((0)) FOR [A_Checked]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tAuftrag__A_Wied__0FA30D71]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAuftrag] ADD  CONSTRAINT [DF__tAuftrag__A_Wied__0FA30D71]  DEFAULT (CONVERT([datetime],CONVERT([varchar],getdate(),(104)),(104))) FOR [A_Wiederaufnahme]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tAuftrag__A_Date__4401C717]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAuftrag] ADD  DEFAULT (getdate()) FOR [A_DateCreated]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tAuftrag__A_Last__4BA2E8DF]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAuftrag] ADD  DEFAULT (getdate()) FOR [A_LastUpdated]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tAuftragAuswertungen]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tAuftragAuswertungen](
	[AAID] [uniqueidentifier] NOT NULL,
	[AA_Name] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[AA_SQL] [text] COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
 CONSTRAINT [PK_AuftragAuswertungen] PRIMARY KEY NONCLUSTERED 
(
	[AAID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[tAuftragAuswertungen] TO [Admin] AS [dbo]

GO

GRANT DELETE ON [dbo].[tAuftragAuswertungen] TO [EÜRechnung] AS [dbo]

GO

GRANT INSERT ON [dbo].[tAuftragAuswertungen] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[tAuftragAuswertungen] TO [EÜRechnung] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tAuftragAuswertungen] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[tAuftragAuswertungen] TO [Faktura] AS [dbo]

GO

GRANT SELECT ON [dbo].[tAuftragAuswertungen] TO [Mitarbeiter] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_AuftragAuswertungen_AAID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAuftragAuswertungen] ADD  CONSTRAINT [DF_AuftragAuswertungen_AAID]  DEFAULT (newid()) FOR [AAID]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tAuftragMitarbeiter]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tAuftragMitarbeiter](
	[AM_ID] [uniqueidentifier] NOT NULL,
	[AM_A_ID] [uniqueidentifier] NOT NULL,
	[AM_MA_ID] [uniqueidentifier] NOT NULL,
	[AM_Bis] [datetime] NOT NULL,
 CONSTRAINT [PK_tAuftragMitarbeiter] PRIMARY KEY NONCLUSTERED 
(
	[AM_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[tAuftragMitarbeiter] TO [Admin] AS [dbo]

GO

GRANT SELECT ON [dbo].[tAuftragMitarbeiter] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[tAuftragMitarbeiter] TO [Faktura] AS [dbo]

GO

GRANT SELECT ON [dbo].[tAuftragMitarbeiter] TO [Mitarbeiter] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tAuftragMitarbeiter_AM_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAuftragMitarbeiter] ADD  CONSTRAINT [DF_tAuftragMitarbeiter_AM_ID]  DEFAULT (newid()) FOR [AM_ID]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tAuftragQueries]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tAuftragQueries](
	[AQ_GUID] [uniqueidentifier] NOT NULL,
	[AQ_Name] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[AQ_WHERE] [varchar](max) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[AQ_SortID] [int] NOT NULL,
	[AQ_ID] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_tAuftragQueries] PRIMARY KEY NONCLUSTERED 
(
	[AQ_GUID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[tAuftragQueries] TO [Admin] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tAuftragQ__AQ_ID__2C9451DA]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAuftragQueries] ADD  DEFAULT (newid()) FOR [AQ_GUID]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tAuftragRelation]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tAuftragRelation](
	[AV_ID] [uniqueidentifier] NOT NULL,
	[AV_A1_ID] [uniqueidentifier] NOT NULL,
	[AV_A2_ID] [uniqueidentifier] NOT NULL,
	[AV_Original] [bit] NOT NULL,
 CONSTRAINT [PK_tAuftragRelation] PRIMARY KEY CLUSTERED 
(
	[AV_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[tAuftragRelation] TO [Admin] AS [dbo]

GO

GRANT SELECT ON [dbo].[tAuftragRelation] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[tAuftragRelation] TO [Faktura] AS [dbo]

GO

GRANT SELECT ON [dbo].[tAuftragRelation] TO [Mitarbeiter] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tAuftragRelation_AV_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAuftragRelation] ADD  CONSTRAINT [DF_tAuftragRelation_AV_ID]  DEFAULT (newid()) FOR [AV_ID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tAuftragRelation_AV_Original]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAuftragRelation] ADD  CONSTRAINT [DF_tAuftragRelation_AV_Original]  DEFAULT (1) FOR [AV_Original]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tAuftragStichworte]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tAuftragStichworte](
	[AS_ID] [uniqueidentifier] NOT NULL,
	[AS_A_ID] [uniqueidentifier] NOT NULL,
	[AS_S_ID] [uniqueidentifier] NOT NULL,
 CONSTRAINT [PK_tAuftragStichworte] PRIMARY KEY NONCLUSTERED 
(
	[AS_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[tAuftragStichworte] TO [Admin] AS [dbo]

GO

GRANT DELETE ON [dbo].[tAuftragStichworte] TO [EÜRechnung] AS [dbo]

GO

GRANT INSERT ON [dbo].[tAuftragStichworte] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[tAuftragStichworte] TO [EÜRechnung] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tAuftragStichworte] TO [EÜRechnung] AS [dbo]

GO

GRANT DELETE ON [dbo].[tAuftragStichworte] TO [Faktura] AS [dbo]

GO

GRANT INSERT ON [dbo].[tAuftragStichworte] TO [Faktura] AS [dbo]

GO

GRANT SELECT ON [dbo].[tAuftragStichworte] TO [Faktura] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tAuftragStichworte] TO [Faktura] AS [dbo]

GO

GRANT SELECT ON [dbo].[tAuftragStichworte] TO [Mitarbeiter] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tAuftragStichworte_AS_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAuftragStichworte] ADD  CONSTRAINT [DF_tAuftragStichworte_AS_ID]  DEFAULT (newid()) FOR [AS_ID]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tBearbeiteteRechnungen]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tBearbeiteteRechnungen](
	[R_ID] [uniqueidentifier] NOT NULL,
 CONSTRAINT [PK_tBearbeiteteRechnungen] PRIMARY KEY CLUSTERED 
(
	[R_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[tBearbeiteteRechnungen] TO [Admin] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tBuchungen]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tBuchungen](
	[B_ID] [uniqueidentifier] ROWGUIDCOL  NOT NULL,
	[B_Datum] [datetime] NULL,
	[B_KategorieID] [uniqueidentifier] NOT NULL,
	[B_Einnahme] [money] NULL,
	[B_EinnahmeMwST] [money] NULL,
	[B_Ausgabe] [money] NULL,
	[B_AusgabeMwST] [money] NULL,
	[B_BelegNr] [int] NULL,
	[B_Bemerkung] [text] COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[B_OriginalID] [uniqueidentifier] NULL,
 CONSTRAINT [PK_tBuchungen] PRIMARY KEY NONCLUSTERED 
(
	[B_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[tBuchungen] TO [Admin] AS [dbo]

GO

GRANT DELETE ON [dbo].[tBuchungen] TO [EÜRechnung] AS [dbo]

GO

GRANT INSERT ON [dbo].[tBuchungen] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[tBuchungen] TO [EÜRechnung] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tBuchungen] TO [EÜRechnung] AS [dbo]

GO

GRANT DELETE ON [dbo].[tBuchungen] TO [Faktura] AS [dbo]

GO

GRANT INSERT ON [dbo].[tBuchungen] TO [Faktura] AS [dbo]

GO

GRANT SELECT ON [dbo].[tBuchungen] TO [Faktura] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tBuchungen] TO [Faktura] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tBuchungen_B_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tBuchungen] ADD  CONSTRAINT [DF_tBuchungen_B_ID]  DEFAULT (newid()) FOR [B_ID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tBuchungen_B_Datum]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tBuchungen] ADD  CONSTRAINT [DF_tBuchungen_B_Datum]  DEFAULT (getdate()) FOR [B_Datum]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tBuchungen_B_Einnahme]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tBuchungen] ADD  CONSTRAINT [DF_tBuchungen_B_Einnahme]  DEFAULT (0) FOR [B_Einnahme]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tBuchungen_B_EinnahmeMwST]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tBuchungen] ADD  CONSTRAINT [DF_tBuchungen_B_EinnahmeMwST]  DEFAULT (0) FOR [B_EinnahmeMwST]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tempKunden]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tempKunden](
	[K_ID] [uniqueidentifier] NOT NULL,
	[K_Nr] [varchar](20) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_Name] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[K_Abteilung] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_AP] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_Strasse] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_PLZ] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_Ort] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_Land] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_R_Name] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_R_Abteilung] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_R_AP] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_R_Strasse] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_R_PLZ] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_R_Ort] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_R_Land] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_Tel] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_Fax] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_eMail] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_R_Tel] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_R_Fax] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_R_eMail] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_Bemerkung] [text] COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_AnredeAP] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_R_AnredeAP] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_Vorsatz] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_R_Vorsatz] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_APVorsatz] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_R_APVorsatz] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_Funktion] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_Aktiv] [bit] NOT NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[tempKunden] TO [Admin] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tExterneRechnungen]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tExterneRechnungen](
	[E_GUID] [uniqueidentifier] NOT NULL,
	[E_CustomerId] [uniqueidentifier] NOT NULL,
	[E_Date] [date] NOT NULL,
	[E_InvoiceNr] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[E_AmountNet] [money] NOT NULL,
	[E_AmountVat] [money] NOT NULL,
	[E_AmountTotal] [money] NOT NULL,
	[E_InvoicePath] [varchar](900) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[E_jahr] [int] NULL,
	[E_Zahlungsdatum] [smalldatetime] NULL,
 CONSTRAINT [PK_tExterneRechnungen] PRIMARY KEY CLUSTERED 
(
	[E_GUID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[tExterneRechnungen] TO [Admin] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tExterneRechnungen_E_GUID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tExterneRechnungen] ADD  CONSTRAINT [DF_tExterneRechnungen_E_GUID]  DEFAULT (newid()) FOR [E_GUID]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tKategorien]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tKategorien](
	[K_ID] [uniqueidentifier] ROWGUIDCOL  NOT NULL,
	[K_Name] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
 CONSTRAINT [PK_tKategorien] PRIMARY KEY NONCLUSTERED 
(
	[K_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[tKategorien] TO [Admin] AS [dbo]

GO

GRANT DELETE ON [dbo].[tKategorien] TO [EÜRechnung] AS [dbo]

GO

GRANT INSERT ON [dbo].[tKategorien] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[tKategorien] TO [EÜRechnung] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tKategorien] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[tKategorien] TO [Faktura] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tKategorien_K_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tKategorien] ADD  CONSTRAINT [DF_tKategorien_K_ID]  DEFAULT (newid()) FOR [K_ID]
END


GO

/****** Cannot script Unresolved Entities : Server[@Name='BCGS03DS']/Database[@Name='Faktura']/UnresolvedEntity[@Name='inserted'] ******/

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tKunden]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tKunden](
	[K_ID] [uniqueidentifier] ROWGUIDCOL  NOT NULL,
	[K_Nr] [varchar](20) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_Name] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[K_Abteilung] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_AP] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_Strasse] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_PLZ] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_Ort] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_Land] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_R_Name] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_R_Abteilung] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_R_AP] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_R_Strasse] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_R_PLZ] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_R_Ort] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_R_Land] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_Tel] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_Fax] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_eMail] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_R_Tel] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_R_Fax] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_R_eMail] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_Bemerkung] [text] COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_AnredeAP] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_R_AnredeAP] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_Vorsatz] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_R_Vorsatz] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_APVorsatz] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_R_APVorsatz] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_Funktion] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_Aktiv] [bit] NOT NULL,
	[K_Aktenzeichen] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_Einzelperson] [bit] NOT NULL,
	[K_Gruppe] [varchar](20) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_DocIdentifier] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_Path] [varchar](900) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_AnzahlRechnungen] [int] NOT NULL,
	[K_R_Vermerk] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_Hinweise] [text] COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_EmailZentrale] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_EmailTyp] [tinyint] NOT NULL,
	[K_MwST] [bit] NOT NULL,
	[K_Crypt] [tinyint] NULL,
	[K_Lieferantennummer] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_DebitorenNr] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_UstID] [varchar](20) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_RechnungSprache] [char](1) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[K_Zahlungsziel] [smallint] NULL,
	[K_RechnungTyp] [tinyint] NOT NULL,
	[K_TypZeitraum] [char](1) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[K_ZahlungszielReal] [int] NULL,
	[K_DateCreated] [datetime] NOT NULL,
	[K_LastUpdated] [datetime] NOT NULL,
	[K_DSGVO_Sperre] [bit] NOT NULL,
	[K_R_VersandPerMail] [bit] NOT NULL,
	[K_R_VersandPerMailDatum] [smalldatetime] NULL,
 CONSTRAINT [PK_tKunden] PRIMARY KEY CLUSTERED 
(
	[K_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[tKunden] TO [Admin] AS [dbo]

GO

GRANT DELETE ON [dbo].[tKunden] TO [EÜRechnung] AS [dbo]

GO

GRANT INSERT ON [dbo].[tKunden] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[tKunden] TO [EÜRechnung] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tKunden] TO [EÜRechnung] AS [dbo]

GO

GRANT INSERT ON [dbo].[tKunden] TO [Faktura] AS [dbo]

GO

GRANT SELECT ON [dbo].[tKunden] TO [Faktura] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tKunden] TO [Faktura] AS [dbo]

GO

GRANT SELECT ON [dbo].[tKunden] TO [Mitarbeiter] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tKunden_K_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tKunden] ADD  CONSTRAINT [DF_tKunden_K_ID]  DEFAULT (newid()) FOR [K_ID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tKunden__K_Aktiv__17E28260]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tKunden] ADD  DEFAULT (1) FOR [K_Aktiv]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tKunden__K_Einze__1022305E]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tKunden] ADD  DEFAULT (0) FOR [K_Einzelperson]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tKunden__K_Anzah__3F522093]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tKunden] ADD  DEFAULT ((1)) FOR [K_AnzahlRechnungen]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tKunden__K_Email__5170D0CE]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tKunden] ADD  DEFAULT ((0)) FOR [K_EmailTyp]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tKunden__K_MwST__6483A542]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tKunden] ADD  DEFAULT ((1)) FOR [K_MwST]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tkunden_Crypt]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tKunden] ADD  CONSTRAINT [tkunden_Crypt]  DEFAULT ((0)) FOR [K_Crypt]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tKunden__K_Rechn__355EA205]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tKunden] ADD  DEFAULT ('D') FOR [K_RechnungSprache]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tKunden_K_Zahlungsziel]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tKunden] ADD  CONSTRAINT [DF_tKunden_K_Zahlungsziel]  DEFAULT ((10)) FOR [K_Zahlungsziel]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tKunden__K_Rechn__7914ADD4]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tKunden] ADD  DEFAULT ((1)) FOR [K_RechnungTyp]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tKunden__K_DateC__45EA0F89]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tKunden] ADD  DEFAULT (getdate()) FOR [K_DateCreated]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tKunden__K_LastU__4D8B3151]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tKunden] ADD  DEFAULT (getdate()) FOR [K_LastUpdated]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tKunden__K_DSGVO__59F10836]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tKunden] ADD  DEFAULT ((0)) FOR [K_DSGVO_Sperre]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tKunden__K_R_Ver__2FC5C440]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tKunden] ADD  DEFAULT ((0)) FOR [K_R_VersandPerMail]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tLeistungen]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tLeistungen](
	[L_ID] [uniqueidentifier] ROWGUIDCOL  NOT NULL,
	[L_Nr] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[L_Name] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[L_Einheit] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[L_MwSTSatz] [money] NULL,
	[L_Netto] [money] NULL,
	[L_KID] [uniqueidentifier] NULL,
 CONSTRAINT [PK_tLeistungen] PRIMARY KEY NONCLUSTERED 
(
	[L_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[tLeistungen] TO [Admin] AS [dbo]

GO

GRANT DELETE ON [dbo].[tLeistungen] TO [EÜRechnung] AS [dbo]

GO

GRANT INSERT ON [dbo].[tLeistungen] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[tLeistungen] TO [EÜRechnung] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tLeistungen] TO [EÜRechnung] AS [dbo]

GO

GRANT DELETE ON [dbo].[tLeistungen] TO [Faktura] AS [dbo]

GO

GRANT INSERT ON [dbo].[tLeistungen] TO [Faktura] AS [dbo]

GO

GRANT SELECT ON [dbo].[tLeistungen] TO [Faktura] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tLeistungen] TO [Faktura] AS [dbo]

GO

GRANT SELECT ON [dbo].[tLeistungen] TO [Mitarbeiter] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tLeistungen_L_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tLeistungen] ADD  CONSTRAINT [DF_tLeistungen_L_ID]  DEFAULT (newid()) FOR [L_ID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tLeistungen_L_MwSTSatz]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tLeistungen] ADD  CONSTRAINT [DF_tLeistungen_L_MwSTSatz]  DEFAULT (0) FOR [L_MwSTSatz]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tLeistungen_L_Netto]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tLeistungen] ADD  CONSTRAINT [DF_tLeistungen_L_Netto]  DEFAULT (0) FOR [L_Netto]
END


GO

/****** Cannot script Unresolved Entities : Server[@Name='BCGS03DS']/Database[@Name='Faktura']/UnresolvedEntity[@Name='inserted'] ******/

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tMitarbeiter]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tMitarbeiter](
	[MA_ID] [uniqueidentifier] ROWGUIDCOL  NOT NULL,
	[MA_Name] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[MA_Vorname] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[MA_Tel] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[MA_Fax] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[MA_eMail] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[MA_Strasse] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[MA_PLZ] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[MA_Ort] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[MA_Aktiv] [bit] NOT NULL,
	[MA_Land] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[MA_Mobil] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[MA_KontoNr] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[MA_BLZ] [char](8) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[MA_UserNT] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[MA_Verantwortlich] [bit] NOT NULL,
	[MA_DateCreated] [datetime] NOT NULL,
	[MA_LastUpdated] [datetime] NOT NULL,
	[MA_DSGVO_Sperre] [bit] NOT NULL,
	[MA_Referenz] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
 CONSTRAINT [PK_tMitarbeiter] PRIMARY KEY NONCLUSTERED 
(
	[MA_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[tMitarbeiter] TO [Admin] AS [dbo]

GO

GRANT DELETE ON [dbo].[tMitarbeiter] TO [EÜRechnung] AS [dbo]

GO

GRANT INSERT ON [dbo].[tMitarbeiter] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[tMitarbeiter] TO [EÜRechnung] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tMitarbeiter] TO [EÜRechnung] AS [dbo]

GO

GRANT DELETE ON [dbo].[tMitarbeiter] TO [Faktura] AS [dbo]

GO

GRANT INSERT ON [dbo].[tMitarbeiter] TO [Faktura] AS [dbo]

GO

GRANT SELECT ON [dbo].[tMitarbeiter] TO [Faktura] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tMitarbeiter] TO [Faktura] AS [dbo]

GO

GRANT SELECT ON [dbo].[tMitarbeiter] TO [Mitarbeiter] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tMitarbeiter_MA_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tMitarbeiter] ADD  CONSTRAINT [DF_tMitarbeiter_MA_ID]  DEFAULT (newid()) FOR [MA_ID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tMitarbeiter_MA_Aktiv]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tMitarbeiter] ADD  CONSTRAINT [DF_tMitarbeiter_MA_Aktiv]  DEFAULT (1) FOR [MA_Aktiv]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tMitarbei__MA_Ve__24F33012]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tMitarbeiter] ADD  DEFAULT ((0)) FOR [MA_Verantwortlich]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tMitarbei__MA_Da__46DE33C2]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tMitarbeiter] ADD  DEFAULT (getdate()) FOR [MA_DateCreated]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tMitarbei__MA_La__4E7F558A]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tMitarbeiter] ADD  DEFAULT (getdate()) FOR [MA_LastUpdated]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tMitarbei__MA_DS__5AE52C6F]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tMitarbeiter] ADD  DEFAULT ((0)) FOR [MA_DSGVO_Sperre]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tRecherchen]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tRecherchen](
	[RC_ID] [uniqueidentifier] ROWGUIDCOL  NOT NULL,
	[RC_File] [text] COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[RC_SOURCE] [text] COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[RC_SOURCE1] [text] COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[RC_Date] [datetime] NOT NULL,
	[RC_IA_ID] [uniqueidentifier] NOT NULL,
	[RC_Name] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[RC_Description] [text] COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
 CONSTRAINT [PK_tRecherchen] PRIMARY KEY CLUSTERED 
(
	[RC_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[tRecherchen] TO [Admin] AS [dbo]

GO

GRANT DELETE ON [dbo].[tRecherchen] TO [EÜRechnung] AS [dbo]

GO

GRANT INSERT ON [dbo].[tRecherchen] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[tRecherchen] TO [EÜRechnung] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tRecherchen] TO [EÜRechnung] AS [dbo]

GO

GRANT DELETE ON [dbo].[tRecherchen] TO [Faktura] AS [dbo]

GO

GRANT INSERT ON [dbo].[tRecherchen] TO [Faktura] AS [dbo]

GO

GRANT SELECT ON [dbo].[tRecherchen] TO [Faktura] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tRecherchen] TO [Faktura] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tRecherchen_RC_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tRecherchen] ADD  CONSTRAINT [DF_tRecherchen_RC_ID]  DEFAULT (newid()) FOR [RC_ID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tRecherchen_RC_Date]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tRecherchen] ADD  CONSTRAINT [DF_tRecherchen_RC_Date]  DEFAULT (getdate()) FOR [RC_Date]
END


GO

/****** Cannot script Unresolved Entities : Server[@Name='BCGS03DS']/Database[@Name='Faktura']/UnresolvedEntity[@Name='inserted'] ******/

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tRechnungspositionen]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tRechnungspositionen](
	[RP_ID] [uniqueidentifier] ROWGUIDCOL  NOT NULL,
	[RP_Leistung] [varchar](400) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[RP_MwST] [money] NULL,
	[RP_Netto] [money] NULL,
	[RP_Menge] [money] NULL,
	[RP_Bemerkung] [varchar](500) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[RP_Einheit] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[RP_Auftragstitel] [varchar](1000) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[RP_R_ID] [uniqueidentifier] NOT NULL,
	[RP_A_ID] [uniqueidentifier] NULL,
	[RP_AB_ID] [uniqueidentifier] NULL,
	[RP_KID] [uniqueidentifier] NULL,
	[RP_Timestamp] [timestamp] NOT NULL,
	[RP_DateCreated] [datetime] NOT NULL,
	[RP_LastUpdated] [datetime] NOT NULL,
 CONSTRAINT [PK_tRechnungspositionen] PRIMARY KEY NONCLUSTERED 
(
	[RP_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[tRechnungspositionen] TO [Admin] AS [dbo]

GO

GRANT DELETE ON [dbo].[tRechnungspositionen] TO [EÜRechnung] AS [dbo]

GO

GRANT INSERT ON [dbo].[tRechnungspositionen] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[tRechnungspositionen] TO [EÜRechnung] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tRechnungspositionen] TO [EÜRechnung] AS [dbo]

GO

GRANT DELETE ON [dbo].[tRechnungspositionen] TO [Faktura] AS [dbo]

GO

GRANT INSERT ON [dbo].[tRechnungspositionen] TO [Faktura] AS [dbo]

GO

GRANT SELECT ON [dbo].[tRechnungspositionen] TO [Faktura] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tRechnungspositionen] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tBuchungen]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tBuchungen](
	[B_ID] [uniqueidentifier] ROWGUIDCOL  NOT NULL,
	[B_Datum] [datetime] NULL,
	[B_KategorieID] [uniqueidentifier] NOT NULL,
	[B_Einnahme] [money] NULL,
	[B_EinnahmeMwST] [money] NULL,
	[B_Ausgabe] [money] NULL,
	[B_AusgabeMwST] [money] NULL,
	[B_BelegNr] [int] NULL,
	[B_Bemerkung] [text] COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[B_OriginalID] [uniqueidentifier] NULL,
 CONSTRAINT [PK_tBuchungen] PRIMARY KEY NONCLUSTERED 
(
	[B_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[tBuchungen] TO [Admin] AS [dbo]

GO

GRANT DELETE ON [dbo].[tBuchungen] TO [EÜRechnung] AS [dbo]

GO

GRANT INSERT ON [dbo].[tBuchungen] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[tBuchungen] TO [EÜRechnung] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tBuchungen] TO [EÜRechnung] AS [dbo]

GO

GRANT DELETE ON [dbo].[tBuchungen] TO [Faktura] AS [dbo]

GO

GRANT INSERT ON [dbo].[tBuchungen] TO [Faktura] AS [dbo]

GO

GRANT SELECT ON [dbo].[tBuchungen] TO [Faktura] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tBuchungen] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tRechnung]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tRechnung](
	[R_ID] [uniqueidentifier] NOT NULL,
	[R_Datum] [datetime] NOT NULL,
	[R_Nr] [int] NOT NULL,
	[R_K_ID] [uniqueidentifier] NOT NULL,
	[R_K_Adresse] [varchar](max) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[R_Zahlungsdatum] [datetime] NULL,
	[R_NettoGes] [float] NULL,
	[R_MwStGes] [float] NULL,
	[R_Mahntext] [text] COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[R_ErinnerungText] [text] COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[R_NrText] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[R_KID] [uniqueidentifier] NULL,
	[R_E_Word] [image] NULL,
	[R_M_Word] [image] NULL,
	[R_Auftrag] [varchar](1000) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[R_Freihand] [bit] NOT NULL,
	[R_Typ] [char](1) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[R_KNR] [varchar](20) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[R_Vermerk] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[R_Bruttoges] [float] NULL,
	[R_Lieferantennummer] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[R_DebitorenNr] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[R_UstID] [varchar](20) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[R_RechnungSprache] [char](1) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[R_Zahlungsziel] [smallint] NULL,
	[R_EmpfDatum] [smalldatetime] NULL,
	[R_EmpfVermerk] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[R_Jahr] [int] NULL,
	[R_Path] [varchar](900) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[R_InfoMail] [bit] NOT NULL,
	[R_Abschlagszahlung] [real] NULL,
	[R_DateCreated] [datetime] NOT NULL,
	[R_LastUpdated] [datetime] NOT NULL,
	[R_TransferDatum] [smalldatetime] NULL,
 CONSTRAINT [PK_tRechnung] PRIMARY KEY NONCLUSTERED 
(
	[R_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[tRechnung] TO [Admin] AS [dbo]

GO

GRANT DELETE ON [dbo].[tRechnung] TO [EÜRechnung] AS [dbo]

GO

GRANT INSERT ON [dbo].[tRechnung] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[tRechnung] TO [EÜRechnung] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tRechnung] TO [EÜRechnung] AS [dbo]

GO

GRANT DELETE ON [dbo].[tRechnung] TO [Faktura] AS [dbo]

GO

GRANT INSERT ON [dbo].[tRechnung] TO [Faktura] AS [dbo]

GO

GRANT SELECT ON [dbo].[tRechnung] TO [Faktura] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tRechnung] TO [Faktura] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tRechnungspositionen_RP_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tRechnungspositionen] ADD  CONSTRAINT [DF_tRechnungspositionen_RP_ID]  DEFAULT (newid()) FOR [RP_ID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tRechnung__RP_Da__48C67C34]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tRechnungspositionen] ADD  DEFAULT (getdate()) FOR [RP_DateCreated]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tRechnung__RP_La__50679DFC]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tRechnungspositionen] ADD  DEFAULT (getdate()) FOR [RP_LastUpdated]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tBuchungen_B_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tBuchungen] ADD  CONSTRAINT [DF_tBuchungen_B_ID]  DEFAULT (newid()) FOR [B_ID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tBuchungen_B_Datum]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tBuchungen] ADD  CONSTRAINT [DF_tBuchungen_B_Datum]  DEFAULT (getdate()) FOR [B_Datum]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tBuchungen_B_Einnahme]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tBuchungen] ADD  CONSTRAINT [DF_tBuchungen_B_Einnahme]  DEFAULT (0) FOR [B_Einnahme]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tBuchungen_B_EinnahmeMwST]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tBuchungen] ADD  CONSTRAINT [DF_tBuchungen_B_EinnahmeMwST]  DEFAULT (0) FOR [B_EinnahmeMwST]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tRechnung_R_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tRechnung] ADD  CONSTRAINT [DF_tRechnung_R_ID]  DEFAULT (newid()) FOR [R_ID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tRechnung_R_Datum]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tRechnung] ADD  CONSTRAINT [DF_tRechnung_R_Datum]  DEFAULT (getdate()) FOR [R_Datum]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tRechnung__R_Fre__231FF639]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tRechnung] ADD  DEFAULT (0) FOR [R_Freihand]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tRechnung__R_Typ__24141A72]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tRechnung] ADD  DEFAULT ('R') FOR [R_Typ]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tRechnung__R_Rec__3652C63E]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tRechnung] ADD  DEFAULT ('D') FOR [R_RechnungSprache]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tRechnung_R_Zahlungsziel]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tRechnung] ADD  CONSTRAINT [DF_tRechnung_R_Zahlungsziel]  DEFAULT ((14)) FOR [R_Zahlungsziel]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tRechnung__R_Inf__0174E9AB]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tRechnung] ADD  DEFAULT ((0)) FOR [R_InfoMail]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tRechnung_R_Abschlagszahlung]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tRechnung] ADD  CONSTRAINT [DF_tRechnung_R_Abschlagszahlung]  DEFAULT ((0)) FOR [R_Abschlagszahlung]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tRechnung__R_Dat__47D257FB]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tRechnung] ADD  DEFAULT (getdate()) FOR [R_DateCreated]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tRechnung__R_Las__4F7379C3]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tRechnung] ADD  DEFAULT (getdate()) FOR [R_LastUpdated]
END


GO

/****** Cannot script Unresolved Entities : Server[@Name='BCGS03DS']/Database[@Name='Faktura']/UnresolvedEntity[@Name='inserted'] ******/

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tRechnungspositionen]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tRechnungspositionen](
	[RP_ID] [uniqueidentifier] ROWGUIDCOL  NOT NULL,
	[RP_Leistung] [varchar](400) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[RP_MwST] [money] NULL,
	[RP_Netto] [money] NULL,
	[RP_Menge] [money] NULL,
	[RP_Bemerkung] [varchar](500) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[RP_Einheit] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[RP_Auftragstitel] [varchar](1000) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[RP_R_ID] [uniqueidentifier] NOT NULL,
	[RP_A_ID] [uniqueidentifier] NULL,
	[RP_AB_ID] [uniqueidentifier] NULL,
	[RP_KID] [uniqueidentifier] NULL,
	[RP_Timestamp] [timestamp] NOT NULL,
	[RP_DateCreated] [datetime] NOT NULL,
	[RP_LastUpdated] [datetime] NOT NULL,
 CONSTRAINT [PK_tRechnungspositionen] PRIMARY KEY NONCLUSTERED 
(
	[RP_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[tRechnungspositionen] TO [Admin] AS [dbo]

GO

GRANT DELETE ON [dbo].[tRechnungspositionen] TO [EÜRechnung] AS [dbo]

GO

GRANT INSERT ON [dbo].[tRechnungspositionen] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[tRechnungspositionen] TO [EÜRechnung] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tRechnungspositionen] TO [EÜRechnung] AS [dbo]

GO

GRANT DELETE ON [dbo].[tRechnungspositionen] TO [Faktura] AS [dbo]

GO

GRANT INSERT ON [dbo].[tRechnungspositionen] TO [Faktura] AS [dbo]

GO

GRANT SELECT ON [dbo].[tRechnungspositionen] TO [Faktura] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tRechnungspositionen] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tBuchungen]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tBuchungen](
	[B_ID] [uniqueidentifier] ROWGUIDCOL  NOT NULL,
	[B_Datum] [datetime] NULL,
	[B_KategorieID] [uniqueidentifier] NOT NULL,
	[B_Einnahme] [money] NULL,
	[B_EinnahmeMwST] [money] NULL,
	[B_Ausgabe] [money] NULL,
	[B_AusgabeMwST] [money] NULL,
	[B_BelegNr] [int] NULL,
	[B_Bemerkung] [text] COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[B_OriginalID] [uniqueidentifier] NULL,
 CONSTRAINT [PK_tBuchungen] PRIMARY KEY NONCLUSTERED 
(
	[B_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[tBuchungen] TO [Admin] AS [dbo]

GO

GRANT DELETE ON [dbo].[tBuchungen] TO [EÜRechnung] AS [dbo]

GO

GRANT INSERT ON [dbo].[tBuchungen] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[tBuchungen] TO [EÜRechnung] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tBuchungen] TO [EÜRechnung] AS [dbo]

GO

GRANT DELETE ON [dbo].[tBuchungen] TO [Faktura] AS [dbo]

GO

GRANT INSERT ON [dbo].[tBuchungen] TO [Faktura] AS [dbo]

GO

GRANT SELECT ON [dbo].[tBuchungen] TO [Faktura] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tBuchungen] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tRechnung]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tRechnung](
	[R_ID] [uniqueidentifier] NOT NULL,
	[R_Datum] [datetime] NOT NULL,
	[R_Nr] [int] NOT NULL,
	[R_K_ID] [uniqueidentifier] NOT NULL,
	[R_K_Adresse] [varchar](max) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[R_Zahlungsdatum] [datetime] NULL,
	[R_NettoGes] [float] NULL,
	[R_MwStGes] [float] NULL,
	[R_Mahntext] [text] COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[R_ErinnerungText] [text] COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[R_NrText] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[R_KID] [uniqueidentifier] NULL,
	[R_E_Word] [image] NULL,
	[R_M_Word] [image] NULL,
	[R_Auftrag] [varchar](1000) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[R_Freihand] [bit] NOT NULL,
	[R_Typ] [char](1) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[R_KNR] [varchar](20) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[R_Vermerk] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[R_Bruttoges] [float] NULL,
	[R_Lieferantennummer] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[R_DebitorenNr] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[R_UstID] [varchar](20) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[R_RechnungSprache] [char](1) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[R_Zahlungsziel] [smallint] NULL,
	[R_EmpfDatum] [smalldatetime] NULL,
	[R_EmpfVermerk] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[R_Jahr] [int] NULL,
	[R_Path] [varchar](900) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[R_InfoMail] [bit] NOT NULL,
	[R_Abschlagszahlung] [real] NULL,
	[R_DateCreated] [datetime] NOT NULL,
	[R_LastUpdated] [datetime] NOT NULL,
	[R_TransferDatum] [smalldatetime] NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[tRechnung] TO [Admin] AS [dbo]

GO

GRANT DELETE ON [dbo].[tRechnung] TO [EÜRechnung] AS [dbo]

GO

GRANT INSERT ON [dbo].[tRechnung] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[tRechnung] TO [EÜRechnung] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tRechnung] TO [EÜRechnung] AS [dbo]

GO

GRANT DELETE ON [dbo].[tRechnung] TO [Faktura] AS [dbo]

GO

GRANT INSERT ON [dbo].[tRechnung] TO [Faktura] AS [dbo]

GO

GRANT SELECT ON [dbo].[tRechnung] TO [Faktura] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tRechnung] TO [Faktura] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[tRechnung]') AND name = N'PK_tRechnung')
ALTER TABLE [dbo].[tRechnung] ADD  CONSTRAINT [PK_tRechnung] PRIMARY KEY NONCLUSTERED 
(
	[R_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tRechnungspositionen_RP_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tRechnungspositionen] ADD  CONSTRAINT [DF_tRechnungspositionen_RP_ID]  DEFAULT (newid()) FOR [RP_ID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tRechnung__RP_Da__48C67C34]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tRechnungspositionen] ADD  DEFAULT (getdate()) FOR [RP_DateCreated]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tRechnung__RP_La__50679DFC]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tRechnungspositionen] ADD  DEFAULT (getdate()) FOR [RP_LastUpdated]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tBuchungen_B_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tBuchungen] ADD  CONSTRAINT [DF_tBuchungen_B_ID]  DEFAULT (newid()) FOR [B_ID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tBuchungen_B_Datum]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tBuchungen] ADD  CONSTRAINT [DF_tBuchungen_B_Datum]  DEFAULT (getdate()) FOR [B_Datum]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tBuchungen_B_Einnahme]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tBuchungen] ADD  CONSTRAINT [DF_tBuchungen_B_Einnahme]  DEFAULT (0) FOR [B_Einnahme]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tBuchungen_B_EinnahmeMwST]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tBuchungen] ADD  CONSTRAINT [DF_tBuchungen_B_EinnahmeMwST]  DEFAULT (0) FOR [B_EinnahmeMwST]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tRechnung_R_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tRechnung] ADD  CONSTRAINT [DF_tRechnung_R_ID]  DEFAULT (newid()) FOR [R_ID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tRechnung_R_Datum]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tRechnung] ADD  CONSTRAINT [DF_tRechnung_R_Datum]  DEFAULT (getdate()) FOR [R_Datum]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tRechnung__R_Fre__231FF639]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tRechnung] ADD  DEFAULT (0) FOR [R_Freihand]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tRechnung__R_Typ__24141A72]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tRechnung] ADD  DEFAULT ('R') FOR [R_Typ]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tRechnung__R_Rec__3652C63E]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tRechnung] ADD  DEFAULT ('D') FOR [R_RechnungSprache]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tRechnung_R_Zahlungsziel]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tRechnung] ADD  CONSTRAINT [DF_tRechnung_R_Zahlungsziel]  DEFAULT ((14)) FOR [R_Zahlungsziel]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tRechnung__R_Inf__0174E9AB]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tRechnung] ADD  DEFAULT ((0)) FOR [R_InfoMail]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tRechnung_R_Abschlagszahlung]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tRechnung] ADD  CONSTRAINT [DF_tRechnung_R_Abschlagszahlung]  DEFAULT ((0)) FOR [R_Abschlagszahlung]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tRechnung__R_Dat__47D257FB]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tRechnung] ADD  DEFAULT (getdate()) FOR [R_DateCreated]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tRechnung__R_Las__4F7379C3]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tRechnung] ADD  DEFAULT (getdate()) FOR [R_LastUpdated]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tRegelBuchungen]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tRegelBuchungen](
	[RB_ID] [uniqueidentifier] ROWGUIDCOL  NOT NULL,
	[RB_KategorieID] [uniqueidentifier] NOT NULL,
	[RB_Einnahme] [money] NULL,
	[RB_EinnahmeMwST] [money] NULL,
	[RB_Ausgabe] [money] NULL,
	[RB_AusgabeMwST] [money] NULL,
	[RB_BelegNr] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[RB_Bemerkung] [text] COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[RB_Tag] [int] NULL,
 CONSTRAINT [PK_tRegelBuchungen] PRIMARY KEY NONCLUSTERED 
(
	[RB_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[tRegelBuchungen] TO [Admin] AS [dbo]

GO

GRANT DELETE ON [dbo].[tRegelBuchungen] TO [EÜRechnung] AS [dbo]

GO

GRANT INSERT ON [dbo].[tRegelBuchungen] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[tRegelBuchungen] TO [EÜRechnung] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tRegelBuchungen] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[tRegelBuchungen] TO [Faktura] AS [dbo]

GO

GRANT SELECT ON [dbo].[tRegelBuchungen] TO [Mitarbeiter] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tRegelBuchungen_RB_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tRegelBuchungen] ADD  CONSTRAINT [DF_tRegelBuchungen_RB_ID]  DEFAULT (newid()) FOR [RB_ID]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tSort]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tSort](
	[H_GUID] [uniqueidentifier] NOT NULL,
	[H_S_GUID] [uniqueidentifier] NOT NULL,
	[H_O_GUID] [uniqueidentifier] NOT NULL,
	[H_SortID] [int] NOT NULL,
 CONSTRAINT [PK_tSort] PRIMARY KEY CLUSTERED 
(
	[H_GUID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[tSort] TO [Admin] AS [dbo]

GO

GRANT DELETE ON [dbo].[tSort] TO [EÜRechnung] AS [dbo]

GO

GRANT INSERT ON [dbo].[tSort] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[tSort] TO [EÜRechnung] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tSort] TO [EÜRechnung] AS [dbo]

GO

GRANT DELETE ON [dbo].[tSort] TO [Faktura] AS [dbo]

GO

GRANT INSERT ON [dbo].[tSort] TO [Faktura] AS [dbo]

GO

GRANT SELECT ON [dbo].[tSort] TO [Faktura] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tSort] TO [Faktura] AS [dbo]

GO

GRANT DELETE ON [dbo].[tSort] TO [Mitarbeiter] AS [dbo]

GO

GRANT INSERT ON [dbo].[tSort] TO [Mitarbeiter] AS [dbo]

GO

GRANT SELECT ON [dbo].[tSort] TO [Mitarbeiter] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tSort] TO [Mitarbeiter] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tSort_H_GUID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tSort] ADD  CONSTRAINT [DF_tSort_H_GUID]  DEFAULT (newid()) FOR [H_GUID]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tStichworte]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tStichworte](
	[S_Stichwort] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[S_ID] [uniqueidentifier] NOT NULL,
 CONSTRAINT [PK_tStichworte] PRIMARY KEY CLUSTERED 
(
	[S_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[tStichworte] TO [Admin] AS [dbo]

GO

GRANT DELETE ON [dbo].[tStichworte] TO [EÜRechnung] AS [dbo]

GO

GRANT INSERT ON [dbo].[tStichworte] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[tStichworte] TO [EÜRechnung] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tStichworte] TO [EÜRechnung] AS [dbo]

GO

GRANT DELETE ON [dbo].[tStichworte] TO [Faktura] AS [dbo]

GO

GRANT INSERT ON [dbo].[tStichworte] TO [Faktura] AS [dbo]

GO

GRANT SELECT ON [dbo].[tStichworte] TO [Faktura] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tStichworte] TO [Faktura] AS [dbo]

GO

GRANT DELETE ON [dbo].[tStichworte] TO [Mitarbeiter] AS [dbo]

GO

GRANT INSERT ON [dbo].[tStichworte] TO [Mitarbeiter] AS [dbo]

GO

GRANT SELECT ON [dbo].[tStichworte] TO [Mitarbeiter] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tStichworte] TO [Mitarbeiter] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tStichworte_S_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tStichworte] ADD  CONSTRAINT [DF_tStichworte_S_ID]  DEFAULT (newid()) FOR [S_ID]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tVorlagen]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tVorlagen](
	[V_ID] [uniqueidentifier] NOT NULL,
	[V_Name] [varchar](50) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[V_Pfad] [varchar](900) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[V_Typ] [char](1) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
 CONSTRAINT [PK_tVorlagen] PRIMARY KEY CLUSTERED 
(
	[V_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[tVorlagen] TO [Admin] AS [dbo]

GO

GRANT DELETE ON [dbo].[tVorlagen] TO [EÜRechnung] AS [dbo]

GO

GRANT INSERT ON [dbo].[tVorlagen] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[tVorlagen] TO [EÜRechnung] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tVorlagen] TO [EÜRechnung] AS [dbo]

GO

GRANT DELETE ON [dbo].[tVorlagen] TO [Faktura] AS [dbo]

GO

GRANT INSERT ON [dbo].[tVorlagen] TO [Faktura] AS [dbo]

GO

GRANT SELECT ON [dbo].[tVorlagen] TO [Faktura] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tVorlagen] TO [Faktura] AS [dbo]

GO

GRANT SELECT ON [dbo].[tVorlagen] TO [Mitarbeiter] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tVorlagen_V_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tVorlagen] ADD  CONSTRAINT [DF_tVorlagen_V_ID]  DEFAULT (newid()) FOR [V_ID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tVorlagen_V_Typ]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tVorlagen] ADD  CONSTRAINT [DF_tVorlagen_V_Typ]  DEFAULT ('A') FOR [V_Typ]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tVorschläge]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tVorschläge](
	[V_ID] [uniqueidentifier] NOT NULL,
	[V_Name] [varchar](255) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
 CONSTRAINT [PK_tVorschläge] PRIMARY KEY NONCLUSTERED 
(
	[V_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT SELECT ON [dbo].[tVorschläge] TO [Admin] AS [dbo]

GO

GRANT DELETE ON [dbo].[tVorschläge] TO [EÜRechnung] AS [dbo]

GO

GRANT INSERT ON [dbo].[tVorschläge] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[tVorschläge] TO [EÜRechnung] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tVorschläge] TO [EÜRechnung] AS [dbo]

GO

GRANT DELETE ON [dbo].[tVorschläge] TO [Faktura] AS [dbo]

GO

GRANT INSERT ON [dbo].[tVorschläge] TO [Faktura] AS [dbo]

GO

GRANT SELECT ON [dbo].[tVorschläge] TO [Faktura] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tVorschläge] TO [Faktura] AS [dbo]

GO

GRANT DELETE ON [dbo].[tVorschläge] TO [Mitarbeiter] AS [dbo]

GO

GRANT INSERT ON [dbo].[tVorschläge] TO [Mitarbeiter] AS [dbo]

GO

GRANT SELECT ON [dbo].[tVorschläge] TO [Mitarbeiter] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tVorschläge] TO [Mitarbeiter] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tVorschläge_V_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tVorschläge] ADD  CONSTRAINT [DF_tVorschläge_V_ID]  DEFAULT (newid()) FOR [V_ID]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[extAnlageobjekte]'))
EXEC dbo.sp_executesql @statement = N'


CREATE view [dbo].[extAnlageobjekte]
/*
external view to currently used VermoegenDB
*/
as

select * 
from VermoegenDB_Bodo.dbo.t_Anlageobjekte


' 

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[extBewegungen]'))
EXEC dbo.sp_executesql @statement = N'
CREATE view [dbo].[extBewegungen]
/*
external view to currently used VermoegenDB: Bewegungen auf Konto
*/
as

select *
from vermoegendb_Bodo.dbo.t_Bewegungen

' 

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[extPositionen]'))
EXEC dbo.sp_executesql @statement = N'


CREATE view [dbo].[extPositionen]
/*
external view to currently used VermoegenDB: Positionen
*/
as

select * from VermoegenDB_Bodo.dbo.t_Positionen

' 

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[Sicht1]'))
EXEC dbo.sp_executesql @statement = N'CREATE VIEW dbo.Sicht1
AS
SELECT     dbo.tAuftrag.A_R_MA_ID, SUM(dbo.tRechnungspositionen.RP_Netto) AS Betrag
FROM         dbo.tRechnungspositionen INNER JOIN
                      dbo.tRechnung ON dbo.tRechnungspositionen.RP_R_ID = dbo.tRechnung.R_ID INNER JOIN
                      dbo.tAuftrag ON dbo.tRechnungspositionen.RP_A_ID = dbo.tAuftrag.A_ID
WHERE     (dbo.tRechnung.R_Datum >= CONVERT(DATETIME, ''2006-01-01 00:00:00'', 102)) AND (dbo.tRechnung.R_Datum <= CONVERT(DATETIME, 
                      ''2006-06-30 00:00:00'', 102))
GROUP BY dbo.tAuftrag.A_R_MA_ID
' 

GO

GRANT DELETE ON [dbo].[Sicht1] TO [EÜRechnung] AS [dbo]

GO

GRANT INSERT ON [dbo].[Sicht1] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[Sicht1] TO [EÜRechnung] AS [dbo]

GO

GRANT UPDATE ON [dbo].[Sicht1] TO [EÜRechnung] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[Sicht2]'))
EXEC dbo.sp_executesql @statement = N'CREATE VIEW dbo.Sicht2
AS
SELECT     dbo.tKunden.K_Nr, dbo.tKunden.K_Name, dbo.tAnsprechpartner.AP_Zuname, dbo.tAnsprechpartner.AP_Vorname, dbo.tKunden.K_Strasse, 
                      dbo.tKunden.K_PLZ, dbo.tKunden.K_Ort, dbo.tKunden.K_Land, dbo.tAnsprechpartner.AP_Tel, dbo.tAnsprechpartner.AP_Mobil, 
                      dbo.tAnsprechpartner.AP_Fax, dbo.tAnsprechpartner.AP_eMail
FROM         dbo.tKunden INNER JOIN
                      dbo.tAnsprechpartner ON dbo.tKunden.K_ID = dbo.tAnsprechpartner.AP_K_ID
' 

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[vBuchungen]'))
EXEC dbo.sp_executesql @statement = N'
CREATE view [dbo].[vBuchungen]
as
SELECT     dbo.tBuchungen.*, dbo.tKategorien.K_Name
FROM         dbo.tBuchungen LEFT OUTER JOIN
                      dbo.tKategorien ON dbo.tBuchungen.B_KategorieID = dbo.tKategorien.K_ID
WHERE     (dbo.tBuchungen.B_OriginalID IS NOT NULL)
' 

GO

GRANT SELECT ON [dbo].[vBuchungen] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[vBuchungen] TO [Faktura] AS [dbo]

GO

GRANT SELECT ON [dbo].[vBuchungen] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[vRechnungen]'))
EXEC dbo.sp_executesql @statement = N'



CREATE   VIEW [dbo].[vRechnungen]
AS
SELECT [R_ID]
      ,[R_Datum]
      ,[R_Nr]
      ,[R_K_ID]
      ,[R_K_Adresse]
      ,[R_Zahlungsdatum]
      ,[R_NettoGes]
      ,[R_MwStGes]
      ,[R_Mahntext]
      ,[R_ErinnerungText]
      ,[R_NrText]
      ,[R_KID]
      ,[R_E_Word]
      ,[R_M_Word]
      ,[R_Auftrag]
      ,[R_Freihand]
      ,[R_Typ]
      ,[R_KNR]
      ,[R_Vermerk]
      ,[R_Bruttoges]
      ,[R_Lieferantennummer]
      ,[R_DebitorenNr]
      ,[R_UstID]
      ,[R_RechnungSprache]
      ,[R_Zahlungsziel]
      ,[R_EmpfDatum]
      ,[R_EmpfVermerk]
      ,[R_Jahr]
      ,[R_Path]
      ,[R_InfoMail]
      ,[R_Abschlagszahlung]
	, r_nettoges AS Nettobetrag
	, r_nettoges+r_mwstges AS Bruttobetrag
FROM dbo.tRechnung WITH (noLock)



' 

GO

GRANT DELETE ON [dbo].[vRechnungen] TO [EÜRechnung] AS [dbo]

GO

GRANT INSERT ON [dbo].[vRechnungen] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[vRechnungen] TO [EÜRechnung] AS [dbo]

GO

GRANT UPDATE ON [dbo].[vRechnungen] TO [EÜRechnung] AS [dbo]

GO

GRANT DELETE ON [dbo].[vRechnungen] TO [Faktura] AS [dbo]

GO

GRANT INSERT ON [dbo].[vRechnungen] TO [Faktura] AS [dbo]

GO

GRANT SELECT ON [dbo].[vRechnungen] TO [Faktura] AS [dbo]

GO

GRANT UPDATE ON [dbo].[vRechnungen] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[vRechnungenMwST]'))
EXEC dbo.sp_executesql @statement = N'

CREATE view [dbo].[vRechnungenMwST]
/*
MwST-beträge für rechnungen
*/
as

select rp_r_id, rp_mwst/100 as rp_mwst, 
	sum(round(rp_netto*(isnull(rp_mwst/100,0)),2)) as MwSt
from tRechnungspositionen
group by rp_r_id, rp_mwst


' 

GO

GRANT DELETE ON [dbo].[vRechnungenMwST] TO [Admin] AS [dbo]

GO

GRANT INSERT ON [dbo].[vRechnungenMwST] TO [Admin] AS [dbo]

GO

GRANT SELECT ON [dbo].[vRechnungenMwST] TO [Admin] AS [dbo]

GO

GRANT UPDATE ON [dbo].[vRechnungenMwST] TO [Admin] AS [dbo]

GO

GRANT DELETE ON [dbo].[vRechnungenMwST] TO [EÜRechnung] AS [dbo]

GO

GRANT INSERT ON [dbo].[vRechnungenMwST] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[vRechnungenMwST] TO [EÜRechnung] AS [dbo]

GO

GRANT UPDATE ON [dbo].[vRechnungenMwST] TO [EÜRechnung] AS [dbo]

GO

GRANT DELETE ON [dbo].[vRechnungenMwST] TO [Faktura] AS [dbo]

GO

GRANT INSERT ON [dbo].[vRechnungenMwST] TO [Faktura] AS [dbo]

GO

GRANT SELECT ON [dbo].[vRechnungenMwST] TO [Faktura] AS [dbo]

GO

GRANT UPDATE ON [dbo].[vRechnungenMwST] TO [Faktura] AS [dbo]

GO

GRANT DELETE ON [dbo].[vRechnungenMwST] TO [Mitarbeiter] AS [dbo]

GO

GRANT INSERT ON [dbo].[vRechnungenMwST] TO [Mitarbeiter] AS [dbo]

GO

GRANT SELECT ON [dbo].[vRechnungenMwST] TO [Mitarbeiter] AS [dbo]

GO

GRANT UPDATE ON [dbo].[vRechnungenMwST] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[vRechnungListe]'))
EXEC dbo.sp_executesql @statement = N'



CREATE   VIEW [dbo].[vRechnungListe]
AS
SELECT     [R_ID]
      ,[R_Datum]
      ,[R_Nr]
      ,[R_K_ID]
      ,[R_K_Adresse]
      ,[R_Zahlungsdatum]
      ,[R_NettoGes]
      ,[R_MwStGes]
      ,[R_Mahntext]
      ,[R_ErinnerungText]
      ,[R_NrText]
      ,[R_KID]
      ,[R_E_Word]
      ,[R_M_Word]
      ,[R_Auftrag]
      ,[R_Freihand]
      ,[R_Typ]
      ,[R_KNR]
      ,[R_Vermerk]
      ,[R_Bruttoges]
      ,[R_Lieferantennummer]
      ,[R_DebitorenNr]
      ,[R_UstID]
      ,[R_RechnungSprache]
      ,[R_Zahlungsziel]
      ,[R_EmpfDatum]
      ,[R_EmpfVermerk]
      ,[R_Jahr]
      ,[R_Path]
      ,[R_InfoMail]
      ,[R_Abschlagszahlung]
      ,[Nettobetrag]
      ,[Bruttobetrag] 
	, dbo.tKunden.K_Nr 
	, dbo.tKunden.K_Name 
	, dbo.tKunden.K_Abteilung 
	, dbo.tKunden.K_AP 
	, K_DebitorenNr
FROM         dbo.vRechnungen WITH (noLock) INNER JOIN
                      dbo.tKunden WITH (noLock) ON dbo.vRechnungen.R_K_ID = dbo.tKunden.K_ID



' 

GO

GRANT SELECT ON [dbo].[vRechnungListe] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[vRechnungListe] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[vRechnungspositionen]'))
EXEC dbo.sp_executesql @statement = N'



CREATE  VIEW [dbo].[vRechnungspositionen]
AS
SELECT [RP_ID]
      ,[RP_Leistung]
      ,isnull([RP_MwST],0) as [RP_MwST]
      ,[RP_Netto]
      ,[RP_Menge]
      ,[RP_Bemerkung]
      ,[RP_Einheit]
      ,[RP_Auftragstitel]
      ,[RP_R_ID]
      ,[RP_A_ID]
      ,[RP_AB_ID]
      ,[RP_KID]
      ,[RP_Timestamp]
	,round((1 +isnull(RP_MwST,0) / 100) 
    * RP_Netto,2) AS RP_Brutto
	, RP_Auftragstitel as Sort1
	, RP_Netto as Sort2
	,R_Zahlungsziel
	, R_Abschlagszahlung
	, DATEADD(d, R_zahlungsziel, R_datum) as Zahlungsdatum
FROM dbo.tRechnungspositionen rp WITH (noLock) inner join trechnung r with (noLock)
	on rp.rp_r_id=r.r_id



' 

GO

GRANT DELETE ON [dbo].[vRechnungspositionen] TO [Admin] AS [dbo]

GO

GRANT INSERT ON [dbo].[vRechnungspositionen] TO [Admin] AS [dbo]

GO

GRANT SELECT ON [dbo].[vRechnungspositionen] TO [Admin] AS [dbo]

GO

GRANT UPDATE ON [dbo].[vRechnungspositionen] TO [Admin] AS [dbo]

GO

GRANT DELETE ON [dbo].[vRechnungspositionen] TO [EÜRechnung] AS [dbo]

GO

GRANT INSERT ON [dbo].[vRechnungspositionen] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[vRechnungspositionen] TO [EÜRechnung] AS [dbo]

GO

GRANT UPDATE ON [dbo].[vRechnungspositionen] TO [EÜRechnung] AS [dbo]

GO

GRANT DELETE ON [dbo].[vRechnungspositionen] TO [Faktura] AS [dbo]

GO

GRANT INSERT ON [dbo].[vRechnungspositionen] TO [Faktura] AS [dbo]

GO

GRANT SELECT ON [dbo].[vRechnungspositionen] TO [Faktura] AS [dbo]

GO

GRANT UPDATE ON [dbo].[vRechnungspositionen] TO [Faktura] AS [dbo]

GO

GRANT DELETE ON [dbo].[vRechnungspositionen] TO [Mitarbeiter] AS [dbo]

GO

GRANT INSERT ON [dbo].[vRechnungspositionen] TO [Mitarbeiter] AS [dbo]

GO

GRANT SELECT ON [dbo].[vRechnungspositionen] TO [Mitarbeiter] AS [dbo]

GO

GRANT UPDATE ON [dbo].[vRechnungspositionen] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[vRechnungspositionen2]'))
EXEC dbo.sp_executesql @statement = N'


CREATE VIEW [dbo].[vRechnungspositionen2]
AS
SELECT [RP_ID]
      ,[RP_Leistung]
      ,isnull([RP_MwST],0) as [RP_MwST]
      ,[RP_Netto]
      ,[RP_Menge]
      ,[RP_Bemerkung]
      ,[RP_Einheit]
      ,[RP_Auftragstitel]
      ,[RP_R_ID]
      ,[RP_A_ID]
      ,[RP_AB_ID]
      ,[RP_KID]
      ,[RP_Timestamp], 
	round((1 + isnull(RP_MwST,0) / 100) 
    * RP_Netto,2) AS RP_Brutto
    , RP_Timestamp as Sort1
    , null as Sort2
	,R_Zahlungsziel
	, R_Abschlagszahlung
	, DATEADD(d, R_zahlungsziel, R_datum) as Zahlungsdatum
FROM dbo.tRechnungspositionen rp WITH (noLock) left join trechnung r with (noLock)
	on rp.rp_r_id=r.r_id

' 

GO

GRANT DELETE ON [dbo].[vRechnungspositionen2] TO [Admin] AS [dbo]

GO

GRANT INSERT ON [dbo].[vRechnungspositionen2] TO [Admin] AS [dbo]

GO

GRANT SELECT ON [dbo].[vRechnungspositionen2] TO [Admin] AS [dbo]

GO

GRANT UPDATE ON [dbo].[vRechnungspositionen2] TO [Admin] AS [dbo]

GO

GRANT DELETE ON [dbo].[vRechnungspositionen2] TO [EÜRechnung] AS [dbo]

GO

GRANT INSERT ON [dbo].[vRechnungspositionen2] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[vRechnungspositionen2] TO [EÜRechnung] AS [dbo]

GO

GRANT UPDATE ON [dbo].[vRechnungspositionen2] TO [EÜRechnung] AS [dbo]

GO

GRANT DELETE ON [dbo].[vRechnungspositionen2] TO [Faktura] AS [dbo]

GO

GRANT INSERT ON [dbo].[vRechnungspositionen2] TO [Faktura] AS [dbo]

GO

GRANT SELECT ON [dbo].[vRechnungspositionen2] TO [Faktura] AS [dbo]

GO

GRANT UPDATE ON [dbo].[vRechnungspositionen2] TO [Faktura] AS [dbo]

GO

GRANT DELETE ON [dbo].[vRechnungspositionen2] TO [Mitarbeiter] AS [dbo]

GO

GRANT INSERT ON [dbo].[vRechnungspositionen2] TO [Mitarbeiter] AS [dbo]

GO

GRANT SELECT ON [dbo].[vRechnungspositionen2] TO [Mitarbeiter] AS [dbo]

GO

GRANT UPDATE ON [dbo].[vRechnungspositionen2] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[vRechnungspositionenUmsatz]'))
EXEC dbo.sp_executesql @statement = N'CREATE VIEW [dbo].[vRechnungspositionenUmsatz]
AS
SELECT tRechnung.R_K_ID AS K_ID, 
    SUM((1 + tRechnungspositionen.RP_MwST / 100) 
    * tRechnungspositionen.RP_Netto) AS Brutto, 
    SUM(tRechnungspositionen.RP_Netto) AS Netto
FROM dbo.tRechnungspositionen INNER JOIN
    dbo.tRechnung ON 
    dbo.tRechnungspositionen.RP_R_ID = dbo.tRechnung.R_ID
WHERE (dbo.tRechnung.R_Datum >= CONVERT(DATETIME, 
    ''2001-01-01 00:00:00'', 102)) AND 
    (dbo.tRechnung.R_Datum <= CONVERT(DATETIME, 
    ''2001-12-31 00:00:00'', 102))
GROUP BY dbo.tRechnung.R_K_ID
' 

GO

GRANT DELETE ON [dbo].[vRechnungspositionenUmsatz] TO [Admin] AS [dbo]

GO

GRANT INSERT ON [dbo].[vRechnungspositionenUmsatz] TO [Admin] AS [dbo]

GO

GRANT SELECT ON [dbo].[vRechnungspositionenUmsatz] TO [Admin] AS [dbo]

GO

GRANT UPDATE ON [dbo].[vRechnungspositionenUmsatz] TO [Admin] AS [dbo]

GO

GRANT DELETE ON [dbo].[vRechnungspositionenUmsatz] TO [EÜRechnung] AS [dbo]

GO

GRANT INSERT ON [dbo].[vRechnungspositionenUmsatz] TO [EÜRechnung] AS [dbo]

GO

GRANT SELECT ON [dbo].[vRechnungspositionenUmsatz] TO [EÜRechnung] AS [dbo]

GO

GRANT UPDATE ON [dbo].[vRechnungspositionenUmsatz] TO [EÜRechnung] AS [dbo]

GO

GRANT DELETE ON [dbo].[vRechnungspositionenUmsatz] TO [Faktura] AS [dbo]

GO

GRANT INSERT ON [dbo].[vRechnungspositionenUmsatz] TO [Faktura] AS [dbo]

GO

GRANT SELECT ON [dbo].[vRechnungspositionenUmsatz] TO [Faktura] AS [dbo]

GO

GRANT UPDATE ON [dbo].[vRechnungspositionenUmsatz] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[GetSetting2]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[GetSetting2] AS' 
END

GO

ALTER  PROCEDURE [dbo].[GetSetting2](@Key varchar(255), @W varchar(8000) output)
AS 



SELECT     @W=cast(Value as varchar(8000))
FROM         dbo.Settings WITH (noLock)
WHERE     (sKey = @Key)




GO

GRANT EXECUTE ON [dbo].[GetSetting2] TO [public] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER OFF

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[SetSetting]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[SetSetting] AS' 
END

GO


ALTER procedure [dbo].[SetSetting]
@Key varchar(255), @Value text
as

if exists (select * from settings where skey=@Key) 

	update settings set [value]=@Value where skey=@Key


else

	insert into settings(skey, [Value])
	select @Key, @Value



GO

GRANT EXECUTE ON [dbo].[SetSetting] TO [public] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_APAnrede]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[sp_APAnrede] AS' 
END

GO

ALTER procedure [dbo].[sp_APAnrede]
@ID uniqueidentifier
as


select isnull(AP_Anredebrief+' ', '')+
	--isnull(AP_Titel+' ','')+ 
	AP_Zuname as Anrede
from dbo.tAnsprechpartner 
where AP_ID=@ID



GO

GRANT EXECUTE ON [dbo].[sp_APAnrede] TO [Mitarbeiter] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[sp_APAnrede] TO [public] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_APAnredeBriefkopf]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[sp_APAnredeBriefkopf] AS' 
END

GO


ALTER  procedure [dbo].[sp_APAnredeBriefkopf]
@ID uniqueidentifier
as


select isnull(replace(AP_Anrede, 'Herr', 'Herrn')+' ', '')+isnull(AP_Titel+' ','')+
	isnull(ap_vorname+' ','')+AP_Zuname as Anrede
from dbo.tAnsprechpartner where AP_ID=@ID





GO

GRANT EXECUTE ON [dbo].[sp_APAnredeBriefkopf] TO [Mitarbeiter] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[sp_APAnredeBriefkopf] TO [public] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_AuftragPfad]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[sp_AuftragPfad] AS' 
END

GO

ALTER proc [dbo].[sp_AuftragPfad]
@KNR varchar(255), @ANR int, @ADIR varchar(900) out
as

DECLARE @DIR varchar(900), @NR smallint, @NRB int


select @DIR=cast([value] as varchar(900)) from dbo.settings where skey='Auftragspfad'
if right(@DIR,1)<>'\' set @DIR = @DIR+'\'

if @DIR is null goto a_ende

	select @NR=cast(cast([value] as varchar(900)) as smallint) from dbo.settings where skey='AuftragspfadNummern'
	if isnull(@NR,0)=0 set @NR=4
	
	select @NRB=cast(cast([value] as varchar(900)) as int) from dbo.settings where skey='AuftragspfadBlock'
	if isnull(@NRB,0)=0 set @NRB=50
	
	set @ADIR = @DIR+ @KNR+'\'+@KNR+ dbo.FormatNum(cast((@ANR-1)/@NRB*@NRB+1 as varchar(50)),@NR,0)
			+'-'+dbo.FormatNum(cast((@ANR-1)/@NRB*@NRB+@NRB as varchar(50)),@NR,0)+'\'+dbo.FormatNum(cast(@ANR as varchar(50)), @Nr, 0)+'\'
	

A_Ende:



GO

GRANT EXECUTE ON [dbo].[sp_AuftragPfad] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[sp_AuftragPfad] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[sp_AuftragPfad] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_AuftragStichwörter]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[sp_AuftragStichwörter] AS' 
END

GO

ALTER proc [dbo].[sp_AuftragStichwörter]
@AID uniqueidentifier, @E varchar(2000) out
as

declare @S varchar(255)


set @E = ''

DECLARE s_cursor CURSOR
READ_ONLY
FOR select s_stichwort
from tauftragstichworte as a inner join tStichworte as s
	on a.as_s_id=s.s_id
where as_a_id=@AID


OPEN s_cursor

FETCH NEXT FROM s_cursor INTO @S
WHILE (@@fetch_status <> -1)
BEGIN

	set @E = @E +@S+ ', '

	FETCH NEXT FROM s_cursor INTO @S
END

CLOSE s_cursor
DEALLOCATE s_cursor

if len(@E)>2 
begin
	set @E = rtrim(@E)
	set @E = left(@E, len(@E)-1)
end



GO

GRANT EXECUTE ON [dbo].[sp_AuftragStichwörter] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[sp_AuftragStichwörter] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[sp_AuftragStichwörter] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_Auswertungen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[sp_Auswertungen] AS' 
END

GO




ALTER   procedure [dbo].[sp_Auswertungen]
@ID int
as

select *
from dbo.t_auswertungen
where A_ID=@ID






GO

GRANT EXECUTE ON [dbo].[sp_Auswertungen] TO [public] AS [dbo]

GO

SET ANSI_NULLS OFF

GO

SET QUOTED_IDENTIFIER OFF

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAbrechnung]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAbrechnung] AS' 
END

GO

ALTER PROCEDURE [dbo].[spAbrechnung] AS

select *, isnull((select count(*) from  tRechnungsPositionen where tRechnungsPositionen.RP_AB_ID=tAbrechnung.AB_ID),0)  AS Rech from tAbrechnung order by ab_a_id

GO

GRANT EXECUTE ON [dbo].[spAbrechnung] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAbrechnung] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAbrechnungDelete]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAbrechnungDelete] AS' 
END

GO


ALTER proc [dbo].[spAbrechnungDelete]
@ABID uniqueidentifier
/*
Abrechnungsposition löschen 
nur falls keine Rechnung dazu existiert
*/
as

delete from dbo.tAbrechnung
where ab_id=@ABID
	and not exists (select * from dbo.trechnungspositionen rp
	where tabrechnung.ab_id=rp.rp_ab_id)




GO

GRANT EXECUTE ON [dbo].[spAbrechnungDelete] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAbrechnungDelete] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAbrechnungDelete] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAbrechnungHolen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAbrechnungHolen] AS' 
END

GO


ALTER proc [dbo].[spAbrechnungHolen]
@ABID uniqueidentifier
as

	select *
	from tabrechnung
	where ab_id = @ABID




GO

GRANT EXECUTE ON [dbo].[spAbrechnungHolen] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAbrechnungHolen] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAbrechnungHolen] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAbrechnungHolenAuftrag]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAbrechnungHolenAuftrag] AS' 
END

GO


ALTER proc [dbo].[spAbrechnungHolenAuftrag]
@AID uniqueidentifier, @Typ bit, @D datetime
as

if @Typ = 1
begin
	select *
	from tabrechnung
	where ab_a_id = @AID and (ab_r_id is null or ab_datum>=@D)
	order by ab_timestamp desc
end
else
begin
	select *
	from tabrechnung
	where ab_a_id = @AID
	order by ab_timestamp desc
end



GO

GRANT EXECUTE ON [dbo].[spAbrechnungHolenAuftrag] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAbrechnungHolenAuftrag] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAbrechnungHolenAuftrag] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAbrechnungWiederherstellen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAbrechnungWiederherstellen] AS' 
END

GO


ALTER proc [dbo].[spAbrechnungWiederherstellen]
@RNr int, @RDatum int, @ANr varchar(50), @MWSt real, @Netto real, 
	@Menge real, @Leistung varchar(50), @Einheit varchar(50)
as

declare @RID uniqueidentifier, @AID uniqueidentifier
declare @ABID uniqueidentifier


select @RID=r_id from trechnung where r_nr=@RNR and r_datum=@RDatum

select @AID=a_id from tauftrag where a_docidentifier=@ANr

set @ABID=newid()


insert into tabrechnung(ab_id, ab_a_id, ab_mwst, ab_netto, 
	ab_menge, ab_leistung, ab_einheit)
select @ABID, @AID, @Mwst, @Netto, @Menge, 
	@Leistung, @Einheit

exec dbo.spRechnungPositionErweitern @RID, @ABID



GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAdressen_Dsgvo_ListeSperren]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAdressen_Dsgvo_ListeSperren] AS' 
END

GO


ALTER proc [dbo].[spAdressen_Dsgvo_ListeSperren]
/*
Liste der DSGVO-Sperren für Adressen

© 2018 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

select A_Zuname,
	A_Vorname,
	A_PLZ,
	A_Ort
from tAdressen
where  A_Dsgvo_Sperre=1
order by A_Zuname, A_Ort,A_PLZ


--exec dbo.spAdressen_Dsgvo_ListeSperren 




GO

GRANT EXECUTE ON [dbo].[spAdressen_Dsgvo_ListeSperren] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAdressen_Dsgvo_ListeSperren] TO [EÜRechnung] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAdressen_Dsgvo_Sperre]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAdressen_Dsgvo_Sperre] AS' 
END

GO


ALTER proc [dbo].[spAdressen_Dsgvo_Sperre]
@A_ID uniqueidentifier
/*
DSGVO-Sperre für Adressen setzen

© 2018 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

update tAdressen
set A_Dsgvo_Sperre=case when A_Dsgvo_Sperre=0 then 1 else 0 end
where A_ID=@A_ID


--exec dbo.spAdressen_Dsgvo_Sperre 'FEAE254B-C725-4FE3-A1C4-B9BD947E0D87'
--select * from dbo.tAdressen where A_ID='FEAE254B-C725-4FE3-A1C4-B9BD947E0D87'



GO

GRANT EXECUTE ON [dbo].[spAdressen_Dsgvo_Sperre] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAdressen_Dsgvo_Sperre] TO [EÜRechnung] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAdressenCheckAktiv]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAdressenCheckAktiv] AS' 
END

GO


ALTER proc [dbo].[spAdressenCheckAktiv]
@ID uniqueidentifier
/*

Prüfe, ob Adressen aktiv und nicht wegen Datenschutz gesperrt ist
Ergebnis:
	0 nicht aktiv
	1 aktiv

© 2018 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

select case when A_dsgvo_sperre=1 then 0
	
	else 1 end as Erg
from dbo.tAdressen
where A_ID=@ID

-- exec dbo.spAdressenCheckAktiv '66F0DA7F-89B5-49D0-B89B-3A932F186AF1'



GO

GRANT EXECUTE ON [dbo].[spAdressenCheckAktiv] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAdressenCheckAktiv] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAdressenCheckAktiv] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAdressenCheckAktiv] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAdressGruppenListe]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAdressGruppenListe] AS' 
END

GO

ALTER procedure [dbo].[spAdressGruppenListe]
as

select ag_id, ag_name
from tAdressgruppen
order by ag_name



GO

GRANT EXECUTE ON [dbo].[spAdressGruppenListe] TO [Mitarbeiter] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAdressGruppenListe] TO [public] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAdressKategorienListe]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAdressKategorienListe] AS' 
END

GO





ALTER procedure [dbo].[spAdressKategorienListe]
as

select ak_id, ak_name
from tAdressKategorien
order by ak_name





GO

GRANT EXECUTE ON [dbo].[spAdressKategorienListe] TO [Mitarbeiter] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAdressKategorienListe] TO [public] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAdressListe]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAdressListe] AS' 
END

GO


ALTER procedure [dbo].[spAdressListe]
as

select a_id, a_firma, a_zuname, a_vorname, a_telefon, a_mobil, a_fax, ak_name
from tAdressen left join tAdressKategorien
	on tAdressen.a_ak_id=tadresskategorien.ak_id
order by isnull(a_firma, isnull(a_zuname, a_vorname)), a_zuname, a_vorname



GO

GRANT EXECUTE ON [dbo].[spAdressListe] TO [Mitarbeiter] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAdressListe] TO [public] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAdressListeOutlook]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAdressListeOutlook] AS' 
END

GO




ALTER     PROCEDURE [dbo].[spAdressListeOutlook]
AS 


if exists (select * from dbo.sysobjects where id = object_id(N'['+user_name()+'].[tmp]') )
drop table tmp

select ak_name as Kategorie, A_Funktion as Funktion, cast('' as varchar(50)) as KNR, a_firma as Firma, a_zuname Zuname, a_vorname Vorname, a_strasse as StrasseDienst, 
	a_plz as PLZDienst, a_ort as OrtDienst, a_land as LandDienst, a_telefon TelefonDienst, a_mobil as MobilDienst, a_fax as FaxDienst, a_eMail as EMailDienst, a_ID as ID
/*
,
	a_strassePrivat as StrassePrivat, a_plzprivat as PLZPrivat, a_ortprivat as OrtPrivat, a_Landprivat as LandPrivat, a_telefonPrivat as TelefonPrivat,
	a_MobilPrivat as MobilPrivat, a_FaxPrivat as FaxPrivat, a_eMailPrivat as eMailPrivat
*/

into #a
from tAdressen a left join tAdresskategorien ak
	on a.a_ak_id=ak.ak_id
where a.A_DSGVO_Sperre=0
order by isnull(a_firma, isnull(a_zuname, a_vorname)), a_zuname, a_vorname

insert into #a(Kategorie, Funktion, KNR, Firma, zuname, vorname, strasseDienst, plzdienst, ortdienst, landdienst, telefondienst, faxdienst, emaildienst, ID)
select 'Kunde', '', k_nr, ltrim(k_name+' (Kundenanschrift)'), k_ap , '',k_strasse, k_plz, k_ort, k_land, k_tel, k_fax, k_email, k_id
from tkunden
where k_aktiv=1
	AND K_DSGVO_Sperre=0

/*
insert into #a(Kategorie, Funktion, KNR, Firma, zuname, vorname, strasseDienst, plzdienst, ortdienst, landdienst, telefondienst, faxdienst, emaildienst, ID)
select 'Kunde', '', k_nr, ltrim(k_name+' (Rechnungsanschrift)'), k_r_ap , '', k_r_strasse, k_r_plz, k_r_ort, k_r_land, k_r_tel, k_r_fax, k_r_email, k_id
from tkunden
where k_aktiv=1
*/

insert into #a(Kategorie, Funktion, KNR, Firma, zuname, vorname, strasseDienst, plzdienst, ortdienst, landdienst, telefondienst, faxdienst, emaildienst, ID)
SELECT     'Kunde', '', dbo.tKunden.K_Nr, dbo.tKunden.K_Name, dbo.tAnsprechpartner.AP_Zuname, dbo.tAnsprechpartner.AP_Vorname, dbo.tKunden.K_Strasse, 
                      dbo.tKunden.K_PLZ, dbo.tKunden.K_Ort, dbo.tKunden.K_Land, dbo.tAnsprechpartner.AP_Tel, 
                      dbo.tAnsprechpartner.AP_Fax, dbo.tAnsprechpartner.AP_eMail, AP_ID
FROM         dbo.tKunden INNER JOIN
                      dbo.tAnsprechpartner ON dbo.tKunden.K_ID = dbo.tAnsprechpartner.AP_K_ID
where k_aktiv=1
	AND K_DSGVO_Sperre=0
	AND AP_Dsgvo_Sperre=0

update #a set firma=NULL where firma='(Rechnungsanschrift)' or firma='(Kundenanschrift)'

delete from #a where firma is null and zuname is null


SELECT     ID, Zuname AS LastName, Vorname AS FirstName, Firma AS CompanyName, StrasseDienst AS BusinessAddressStreet, 
                      PLZDienst AS BusinessAddressPostalCode, OrtDienst AS BusinessAddressCity, LandDienst AS BusinessAddressCountry, 
                      TelefonDienst AS BusinessTelephoneNumber, MobilDienst AS MobileTelephoneNumber, FaxDienst AS BusinessFaxNumber, eMailDienst AS Email1Address, 
                      NULL AS HomeTelephoneNumber, NULL AS HomeFaxNumber, NULL AS eMail2Address, 
                      NULL AS HomeAddressStreet, NULL AS HomeAddressPostalCode, NULL AS HomeAddressCity, 
                      NULL AS HomeAddressCountry, NULL AS Home2TelephoneNumber, NULL AS Birthday, NULL AS Gender, 
                      NULL AS JobTitle
INTO tmp
FROM #a



GO

GRANT EXECUTE ON [dbo].[spAdressListeOutlook] TO [Mitarbeiter] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAdressListeOutlook] TO [public] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAdressListeXLS]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAdressListeXLS] AS' 
END

GO


ALTER      procedure [dbo].[spAdressListeXLS]
@K bit, @M bit, @S bit, @AGID uniqueidentifier
as


if exists (select * from dbo.sysobjects where id = object_id(N'[tmp]') and OBJECTPROPERTY(id, N'IsUserTable') = 1)
drop table tmp

--Leere Tabelle anlegen
select top 0 ak_name as Kategorie, A_Funktion as Funktion, cast('' as varchar(50)) as KNR, a_firma as Firma, a_zuname Zuname, a_vorname Vorname, a_strasse as StrasseDienst, 
	a_plz as PLZDienst, a_ort as OrtDienst, a_land as LandDienst, cast(a_telefon as varchar(255)) TelefonDienst, a_mobil as MobilDienst, cast(a_fax  as varchar(255)) as FaxDienst, cast(a_eMail as varchar(255)) as EMailDienst, a_ID as ID
/*
,
	a_strassePrivat as StrassePrivat, a_plzprivat as PLZPrivat, a_ortprivat as OrtPrivat, a_Landprivat as LandPrivat, a_telefonPrivat as TelefonPrivat,
	a_MobilPrivat as MobilPrivat, a_FaxPrivat as FaxPrivat, a_eMailPrivat as eMailPrivat
*/

into #a
from tAdressen a left join tAdresskategorien ak
	on a.a_ak_id=ak.ak_id
where a.A_DSGVO_Sperre=0
order by isnull(a_firma, isnull(a_zuname, a_vorname)), a_zuname, a_vorname

if @S = 1 
begin
	-- Sonstige Adressen einfügen, falls ausgewählt
	insert into #a(Kategorie, Funktion, KNR, Firma, zuname, vorname, strasseDienst, plzdienst, ortdienst, landdienst, telefondienst, mobildienst, faxdienst, emaildienst, ID)
	select isnull(ak_name, 'Sonstige') as Kategorie, A_Funktion as Funktion, cast('' as varchar(50)) as KNR, a_firma as Firma, a_zuname Zuname, a_vorname Vorname, a_strasse as StrasseDienst, 
		a_plz as PLZDienst, a_ort as OrtDienst, a_land as LandDienst, a_telefon TelefonDienst, a_mobil as MobilDienst, a_fax as FaxDienst, a_eMail as EMailDienst, a_ID as ID
	/*
	,
		a_strassePrivat as StrassePrivat, a_plzprivat as PLZPrivat, a_ortprivat as OrtPrivat, a_Landprivat as LandPrivat, a_telefonPrivat as TelefonPrivat,
		a_MobilPrivat as MobilPrivat, a_FaxPrivat as FaxPrivat, a_eMailPrivat as eMailPrivat
	*/
	
	from tAdressen a left join tAdresskategorien ak
		on a.a_ak_id=ak.ak_id
	where a.A_DSGVO_Sperre=0
	order by isnull(a_firma, isnull(a_zuname, a_vorname)), a_zuname, a_vorname
end

if @K = 1 
begin
	-- Kundenanschrift
	insert into #a(Kategorie, Funktion, KNR, Firma, zuname, vorname, strasseDienst, plzdienst, ortdienst, landdienst, telefondienst, faxdienst, emaildienst, ID)
	select 'Kunde', '', k_nr, 
	--ltrim(k_name+' (Kundenanschrift)')
	k_name , k_ap , '',k_strasse, k_plz, k_ort, k_land, k_tel, k_fax, k_email, k_id
	from tkunden
	where k_aktiv=1
		AND K_DSGVO_Sperre=0
/*
	--Rechnungsanschrift
	insert into #a(Kategorie, Funktion, KNR, Firma, zuname, vorname, strasseDienst, plzdienst, ortdienst, landdienst, telefondienst, faxdienst, emaildienst, ID)
	select 'Kunde', '', k_nr, ltrim(k_name+' (Rechnungsanschrift)'), k_r_ap , '', k_r_strasse, k_r_plz, k_r_ort, k_r_land, k_r_tel, k_r_fax, k_r_email, k_id
	from tkunden
	where k_aktiv=1
*/

	insert into #a(Kategorie, Funktion, KNR, Firma, zuname, vorname, strasseDienst, plzdienst, ortdienst, landdienst, telefondienst, faxdienst, emaildienst, ID)
	SELECT     'Kunde', '', dbo.tKunden.K_Nr, dbo.tKunden.K_Name, dbo.tAnsprechpartner.AP_Zuname, dbo.tAnsprechpartner.AP_Vorname, dbo.tKunden.K_Strasse, 
	                      dbo.tKunden.K_PLZ, dbo.tKunden.K_Ort, dbo.tKunden.K_Land, dbo.tAnsprechpartner.AP_Tel, 
	                      dbo.tAnsprechpartner.AP_Fax, dbo.tAnsprechpartner.AP_eMail, AP_ID
	FROM         dbo.tKunden INNER JOIN
	                      dbo.tAnsprechpartner ON dbo.tKunden.K_ID = dbo.tAnsprechpartner.AP_K_ID
	where k_aktiv=1
		AND K_DSGVO_Sperre=0
		AND AP_Dsgvo_Sperre=0
end

if @M=1 
begin

	insert into #a(Kategorie, Funktion, KNR, Firma, zuname, vorname, strasseDienst, plzdienst, ortdienst, landdienst, telefondienst, faxdienst, emaildienst, mobildienst, ID)
	SELECT     'Mitarbeiter', '', '', '', ma_name, ma_vorname, ma_strasse, ma_plz, ma_ort, ma_land, ma_tel, ma_fax, ma_email, ma_mobil, ma_ID
	FROM tMitarbeiter
	WHERE MA_Aktiv=1 
		AND MA_DSGVO_Sperre=0
		and ma_ort is not null
end

-- Adressen für eine Kategorie filtern
if @AGID is not null
begin
	delete from #a where not exists (select * from tAdressenGruppenZuordnung ag
		where ag.AGZ_AG_ID=@AGID and #a.ID=ag.AGZ_AK_ID)


end



update #a set firma=NULL where firma='(Rechnungsanschrift)' or firma='(Kundenanschrift)'

delete from #a where isnull(firma,'') ='' and isnull(zuname, '') =''


select Kategorie, Funktion, KNR, Firma, zuname, vorname, strasseDienst, plzdienst, ortdienst, landdienst, telefondienst, faxdienst, emaildienst
into tmp
from #a
order by isnull(knr, isnull(firma, zuname))





GO

GRANT EXECUTE ON [dbo].[spAdressListeXLS] TO [Mitarbeiter] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAdressListeXLS] TO [public] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAK_AktionEntfernen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAK_AktionEntfernen] AS' 
END

GO

ALTER proc [dbo].[spAK_AktionEntfernen]
@AID uniqueidentifier
as

declare @U varchar(255)

set @U = user_name()

delete from dbo.ak_aktion where ak_id=@AID 



GO

GRANT EXECUTE ON [dbo].[spAK_AktionEntfernen] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAK_AktionEntfernen] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAK_AktionEntfernen] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAK_AktionHolen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAK_AktionHolen] AS' 
END

GO


ALTER proc [dbo].[spAK_AktionHolen]
@ID uniqueidentifier
/*
Hole eine bestimmte Aktion
*/
as

select *
from ak_aktion
where ak_id=@ID





GO

GRANT EXECUTE ON [dbo].[spAK_AktionHolen] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAK_AktionHolen] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAK_AktionHolen] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAK_AktionNeu]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAK_AktionNeu] AS' 
END

GO


ALTER  proc [dbo].[spAK_AktionNeu]
@OID uniqueidentifier, @D smalldatetime, @A text, @W char(1)
as

insert into ak_aktion(ak_o_id, ak_datum, ak_aktion, ak_wer)
select @OID, @D , @A , @W



GO

GRANT EXECUTE ON [dbo].[spAK_AktionNeu] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAK_AktionNeu] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAK_AktionNeu] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAktenzeichen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAktenzeichen] AS' 
END

GO


ALTER procedure [dbo].[spAktenzeichen]
@R_ID uniqueidentifier
as

declare @IZ char(1)

select @IZ=isnull(cast([value] as char(1)),'') from settings where skey='TypIhrZeichen'


SELECT TOP 1 @R_ID=RP_A_ID FROM dbo.tRechnungspositionen WHERE RP_R_ID=@R_ID

if @IZ='2'
SELECT A_Aktenzeichen FROM dbo.tAuftrag WHERE A_ID=@R_ID
else
SELECT ''




GO

GRANT EXECUTE ON [dbo].[spAktenzeichen] TO [public] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAnsprechpartner_Dsgvo_ListeSperren]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAnsprechpartner_Dsgvo_ListeSperren] AS' 
END

GO


ALTER proc [dbo].[spAnsprechpartner_Dsgvo_ListeSperren]
/*
Liste der DSGVO-Sperren für Ansprechpartner

© 2018 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

select K_Nr as K,
	K_Name,
	AP_Zuname,
	AP_Vorname
from tAnsprechpartner ap inner join tKunden k
	ON ap.AP_K_ID=k.K_ID
where  AP_Dsgvo_Sperre=1
order by K_Name, K_Nr, AP_Zuname


--exec dbo.spAnsprechpartner_Dsgvo_ListeSperren 




GO

GRANT EXECUTE ON [dbo].[spAnsprechpartner_Dsgvo_ListeSperren] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAnsprechpartner_Dsgvo_ListeSperren] TO [EÜRechnung] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAnsprechpartner_Dsgvo_Sperre]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAnsprechpartner_Dsgvo_Sperre] AS' 
END

GO


ALTER proc [dbo].[spAnsprechpartner_Dsgvo_Sperre]
@AP_ID uniqueidentifier
/*
DSGVO-Sperre für Ansprechpartner setzen

© 2018 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

update tAnsprechpartner
set AP_Dsgvo_Sperre=case when AP_Dsgvo_Sperre=0 then 1 else 0 end
where AP_ID=@AP_ID


--exec dbo.spAnsprechpartner_Dsgvo_Sperre 'FEAE254B-C725-4FE3-A1C4-B9BD947E0D87'
--select * from dbo.tAnsprechpartner where AP_ID='FEAE254B-C725-4FE3-A1C4-B9BD947E0D87'



GO

GRANT EXECUTE ON [dbo].[spAnsprechpartner_Dsgvo_Sperre] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAnsprechpartner_Dsgvo_Sperre] TO [EÜRechnung] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAnsprechpartnerCheckAktiv]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAnsprechpartnerCheckAktiv] AS' 
END

GO


ALTER proc [dbo].[spAnsprechpartnerCheckAktiv]
@ID uniqueidentifier
/*

Prüfe, ob Ansprechpartner aktiv und nicht wegen Datenschutz gesperrt ist
Ergebnis:
	0 nicht aktiv
	1 aktiv

© 2018 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

select case when AP_dsgvo_sperre=1 then 0
	when AP_Aktiv=0 then 0
	else 1 end as Erg
from dbo.tAnsprechpartner
where AP_ID=@ID

-- exec dbo.spAnsprechpartnerCheckAktiv '66F0DA7F-89B5-49D0-B89B-3A932F186AF1'



GO

GRANT EXECUTE ON [dbo].[spAnsprechpartnerCheckAktiv] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAnsprechpartnerCheckAktiv] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAnsprechpartnerCheckAktiv] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAnsprechpartnerCheckAktiv] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAnsprechpartnerListeAktiv]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAnsprechpartnerListeAktiv] AS' 
END

GO


ALTER proc [dbo].[spAnsprechpartnerListeAktiv]
/*
Aktive und nicht mit Datenschutzsperre versehene Ansprechpartner

© 20018 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

select AP_ID,
	AP_Zuname+isnull(' '+AP_Vorname,'')
from tAnsprechpartner
where AP_Aktiv=1 AND
	AP_Dsgvo_Sperre=0
order by AP_Zuname, AP_Vorname




GO

GRANT EXECUTE ON [dbo].[spAnsprechpartnerListeAktiv] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAnsprechpartnerListeAktiv] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAnsprechpartnerListeAktiv] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAnsprechpartnerListeAktiv] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAP_Delete]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAP_Delete] AS' 
END

GO


ALTER proc [dbo].[spAP_Delete]
@APID uniqueidentifier
/*
Ansprechpartner löschen
*/
as

set nocount on



delete from tansprechpartner where ap_id=@APID



GO

GRANT EXECUTE ON [dbo].[spAP_Delete] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAP_Delete] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAP_Delete] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAP_Fax]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAP_Fax] AS' 
END

GO


ALTER proc [dbo].[spAP_Fax]
@ID uniqueidentifier
/*
Faxnummer für Ansprechpartner holen
*/
as

set nocount on

declare @Fax varchar(255), @KID uniqueidentifier

select @Fax=ap_fax, @KID=ap_id
from tansprechpartner
where AP_ID=@ID

if @Fax is null
begin
	select @Fax=k_fax
	from tkunden
	where k_id=@KID
end

select @Fax as Fax



GO

GRANT EXECUTE ON [dbo].[spAP_Fax] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAP_Fax] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAP_Fax] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAP_Holen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAP_Holen] AS' 
END

GO


ALTER proc [dbo].[spAP_Holen]
@APID uniqueidentifier
/*
Hole Ansprechpartnerdaten
*/
as

select *
from tansprechpartner
where ap_id=@APID




GO

GRANT EXECUTE ON [dbo].[spAP_Holen] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAP_Holen] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAP_Holen] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAP_Neu]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAP_Neu] AS' 
END

GO


ALTER proc [dbo].[spAP_Neu]
@KID uniqueidentifier
/*
neuer Ansprechpartner
*/
as

declare @APID uniqueidentifier

set nocount on

set @APID = newid()

insert into tansprechpartner(ap_id, ap_zuname, ap_k_id)
select @APID, '<<Neu>>', @KID

select @APID as AP_ID



GO

GRANT EXECUTE ON [dbo].[spAP_Neu] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAP_Neu] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAPListe]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAPListe] AS' 
END

GO


ALTER procedure [dbo].[spAPListe]
/*
Liste aller Ansprechpartner
*/
as

select ap_id, 
	isnull(ap_zuname,'')+', '+isnull(ap_vorname,'')+
	case ap_aktiv when 0 then ' (Nicht aktiv)' else '' end as AP 
from dbo.tAnsprechpartner 
order by ap_Zuname, ap_vorname



GO

GRANT EXECUTE ON [dbo].[spAPListe] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAPListe] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAPListe] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAPListe1]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAPListe1] AS' 
END

GO


ALTER procedure [dbo].[spAPListe1]
@KID uniqueidentifier
/*
Ansprechpartner für einen Kunden
*/
as

select ap_id, 
	isnull(ap_zuname,'')+isnull(', '+ap_vorname,'')+
	case isnull(ap_aktiv,0) when 0 then ' (Nicht aktiv)' else '' end as AP 
from dbo.tAnsprechpartner 
where ap_k_id=@KID
order by ap_Zuname, ap_vorname



GO

GRANT EXECUTE ON [dbo].[spAPListe1] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAPListe1] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAPListe1] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAuftrag_OrdnerChecken]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAuftrag_OrdnerChecken] AS' 
END

GO


ALTER proc [dbo].[spAuftrag_OrdnerChecken]
/*
Prüfe, ob alle Auftragsordner auch wirklich angelegt wurden.
Dabei nur Aufträge der letzten drei Monate berücksichtigen
*/
as

declare @D smalldatetime

set @D = dateadd(mm, -3, getdate())

SELECT a_id, a_path
from tauftrag
where a_datum>=@D


GO

GRANT EXECUTE ON [dbo].[spAuftrag_OrdnerChecken] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftrag_OrdnerChecken] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftrag_OrdnerChecken] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAuftrag_PositionenZaehlen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAuftrag_PositionenZaehlen] AS' 
END

GO


ALTER proc [dbo].[spAuftrag_PositionenZaehlen]
@AID uniqueidentifier
/*
Anzahl der Abrechnungspositionen

© 2009 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

select count(*)
from tAbrechnung
where AB_A_ID=@AID



GO

GRANT EXECUTE ON [dbo].[spAuftrag_PositionenZaehlen] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftrag_PositionenZaehlen] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftrag_PositionenZaehlen] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAuftragAktionenInfo]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAuftragAktionenInfo] AS' 
END

GO


ALTER proc [dbo].[spAuftragAktionenInfo]
@AID uniqueidentifier
/*
Zeigt die Aktionen eines Auftrags als Infotext an
*/
as

declare @M varchar(255), @Erg varchar(8000)

set nocount on

DECLARE UC CURSOR FOR
SELECT convert(varchar, ak_datum, 104)+' '+isnull(m.ma_name+', '+m.ma_vorname,ak_owner)+': '+cast(ak_aktion as varchar(2000))
FROM ak_aktion am left join tMitarbeiter m
	on am.ak_owner=m.ma_usernt
WHERE AK_O_ID=@AID
ORDER BY AK_Datum

OPEN UC

FETCH NEXT FROM UC
INTO @M

set @Erg=''

WHILE (@@FETCH_STATUS = 0)
BEGIN
	set @Erg = left(@Erg+@M+char(13)+char(10), 4000)

    FETCH NEXT FROM UC
    INTO @M
END

CLOSE UC

DEALLOCATE UC

select @ERg as Ergebnis

-- exec dbo.spAuftragAktionenInfo 'AA4E2C52-8910-4F24-BAD0-67FC2967C175'




GO

GRANT EXECUTE ON [dbo].[spAuftragAktionenInfo] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragAktionenInfo] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragAktionenInfo] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAuftragAuswertungenListe]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAuftragAuswertungenListe] AS' 
END

GO


ALTER proc [dbo].[spAuftragAuswertungenListe]

/*


© 2009 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

SELECT [AAID]
      ,[AA_Name]
FROM [dbo].[tAuftragAuswertungen]
ORDER BY AA_Name



GO

GRANT EXECUTE ON [dbo].[spAuftragAuswertungenListe] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragAuswertungenListe] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragAuswertungenListe] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAuftragGetPfad]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAuftragGetPfad] AS' 
END

GO


ALTER proc [dbo].[spAuftragGetPfad]
@KNR varchar(255), @ANR int
/*

Formatiere den Auftragspfad

© 2019 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted


DECLARE @DIR varchar(900), @NR smallint, @NRB int


select @DIR=cast([value] as varchar(900)) from dbo.settings where skey='Auftragspfad'
if right(@DIR,1)<>'\' set @DIR = @DIR+'\'

if @DIR is null
begin  
	select @Dir as Dirname 
	return;
end

select @NR=cast(cast([value] as varchar(900)) as smallint) from dbo.settings where skey='AuftragspfadNummern'
if isnull(@NR,0)=0 set @NR=4
	
select @NRB=cast(cast([value] as varchar(900)) as int) from dbo.settings where skey='AuftragspfadBlock'
if isnull(@NRB,0)=0 set @NRB=50
	
set @DIR = @DIR+ @KNR+'\'+@KNR+ dbo.FormatNum(cast((@ANR-1)/@NRB*@NRB+1 as varchar(50)),@NR,0)
		+'-'+dbo.FormatNum(cast((@ANR-1)/@NRB*@NRB+@NRB as varchar(50)),@NR,0)+'\'+dbo.FormatNum(cast(@ANR as varchar(50)), @Nr, 0)+'\'
	
select @Dir as DirName



GO

GRANT EXECUTE ON [dbo].[spAuftragGetPfad] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragGetPfad] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragGetPfad] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAuftragHinweiseBearbeitung]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAuftragHinweiseBearbeitung] AS' 
END

GO


ALTER proc [dbo].[spAuftragHinweiseBearbeitung]
@KID uniqueidentifier, @APID uniqueidentifier
/*
Hinweise für Auftragsbearbeitung holen für Kunden bzw. AP
*/
as

declare @AT varchar(max), @AP varchar(max)

set nocount on

select @at=cast(k_hinweise as varchar(max))
from tkunden
where tKunden.k_id=@KID

if LEN(@AT)>0 set @AT = 'Allg. Kundenhinweis: '+@AT

select @ap=isnull(cast(ap_hinweise as varchar(max)),'')
from tansprechpartner ap
where ap.ap_id=@APID

if LEN(@AP)>0 set @AP = char(13)+char(10)+'Hinweis AP: '+@AP

select @AT+@AP as Hinweis

--select *
--from tansprechpartner ap
--where ap.ap_id=@APID



GO

GRANT EXECUTE ON [dbo].[spAuftragHinweiseBearbeitung] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragHinweiseBearbeitung] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragHinweiseBearbeitung] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAuftragHolen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAuftragHolen] AS' 
END

GO

ALTER proc [dbo].[spAuftragHolen]
@AID uniqueidentifier
as


set nocount on
set transaction isolation level read uncommitted

if @AID is null
begin
	set @AID=NEWID()
	
	insert into tAuftrag(A_ID)
	select @AID

end


select * from dbo.tAuftrag where a_id=@AID



GO

GRANT EXECUTE ON [dbo].[spAuftragHolen] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragHolen] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragHolen] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAuftragKeinPfad]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAuftragKeinPfad] AS' 
END

GO


ALTER proc [dbo].[spAuftragKeinPfad]

/*
Create new paths for Aufträge

© 2019 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

select a_id, a_nr, k_nr
from tauftrag a inner join tKunden k
	on a.a_k_id=k_id
where a_path is null




GO

GRANT EXECUTE ON [dbo].[spAuftragKeinPfad] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragKeinPfad] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragKeinPfad] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAuftragListen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAuftragListen] AS' 
END

GO


ALTER proc [dbo].[spAuftragListen]
@Modus tinyint
/*
Verschiedene Standardlisten für Aufträge
*/
as

SET TRANSACTION ISOLATION LEVEL read uncommitted

-- Alle zu bearbeitenden Aufträge
if @Modus=1
SELECT dbo.tAuftrag.*, K_NR, K_Name, K_Abteilung, K_AP, A_Rechung AS Rech, 
	A_Leist as Leist , A_OffLeist as OffeneLeist, 
	isnull(AP_ZuName,'')+isnull(', '+ap_vorname,'') as AP, 
	(select count(*)  FROM dbo.tAuftragRelation where av_a1_id=tAuftrag.A_ID) AS AnzRel,
	isnull(ma_name, '')+isnull(', '+ma_vorname, '') as Mitarbeiter
FROM dbo.tAuftrag INNER JOIN dbo.tKunden 
	ON dbo.tAuftrag.A_K_ID = dbo.tKunden.K_ID LEFT JOIN tAnsprechpartner ON dbo.tAuftrag.A_AP_ID=tAnsprechpartner.AP_ID  
	LEFT JOIN tMitarbeiter m ON tAuftrag.A_MA_ID=m.MA_ID
WHERE A_ErledigtAm IS NULL and A_Berichtsbrief=0 
ORDER BY dbo.tKunden.K_Nr, dbo.tAuftrag.A_Nr DESC

-- Zu bearbeitende Aufträge mit Endtermin
if @Modus=2
SELECT dbo.tAuftrag.*, K_NR, K_Name, K_Abteilung, K_AP, A_Rechung AS Rech, 
	A_Leist as Leist , A_OffLeist as OffeneLeist, 
	isnull(AP_ZuName,'')+isnull(', '+ap_vorname,'') as AP, 
	(select count(*)  FROM dbo.tAuftragRelation where av_a1_id=tAuftrag.A_ID) AS AnzRel,
	isnull(ma_name, '')+isnull(', '+ma_vorname, '') as Mitarbeiter
FROM dbo.tAuftrag INNER JOIN dbo.tKunden 
	ON dbo.tAuftrag.A_K_ID = dbo.tKunden.K_ID LEFT JOIN tAnsprechpartner ON dbo.tAuftrag.A_AP_ID=tAnsprechpartner.AP_ID  
	LEFT JOIN tMitarbeiter m ON tAuftrag.A_MA_ID=m.MA_ID
WHERE A_ErledigtAm IS NULL and A_Berichtsbrief=0 and A_Endtermin is not null 
ORDER BY dbo.tKunden.K_Nr, dbo.tAuftrag.A_Nr DESC

-- Intern noch zu bearbeitende Aufträge
if @Modus=3
SELECT dbo.tAuftrag.*, K_NR, K_Name, K_Abteilung, K_AP, A_Rechung AS Rech, 
	A_Leist as Leist , A_OffLeist as OffeneLeist, 
	isnull(AP_ZuName,'')+isnull(', '+ap_vorname,'') as AP, 
	(select count(*)  FROM dbo.tAuftragRelation where av_a1_id=tAuftrag.A_ID) AS AnzRel,
	isnull(ma_name, '')+isnull(', '+ma_vorname, '') as Mitarbeiter
FROM dbo.tAuftrag INNER JOIN dbo.tKunden 
	ON dbo.tAuftrag.A_K_ID = dbo.tKunden.K_ID LEFT JOIN tAnsprechpartner ON dbo.tAuftrag.A_AP_ID=tAnsprechpartner.AP_ID  
	LEFT JOIN tMitarbeiter m ON tAuftrag.A_MA_ID=m.MA_ID
WHERE A_ErledigtAm IS NULL and A_Berichtsbrief=1 AND (A_DPA_Bericht=0 OR A_Kosten=0 OR A_Auftragsunterlagen=0)
ORDER BY dbo.tKunden.K_Nr, dbo.tAuftrag.A_Nr DESC




GO

GRANT EXECUTE ON [dbo].[spAuftragListen] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragListen] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragListen] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAuftragLoeschen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAuftragLoeschen] AS' 
END

GO




ALTER  proc [dbo].[spAuftragLoeschen]
@AID uniqueidentifier, @ANR varchar(255), @E bit out
as

declare @I int, @Nr int, @BID uniqueidentifier

set @I = len(@ANR)
set @E=1

while @I>1
begin
	if substring(@ANR, @I, 1) NOT IN ('0', '1', '2', '3', '4', '5', '6', '7', '8', '9')
	begin
		set @NR = cast(right(@ANR, len(@ANR)-@I) as int)

		set @ANR = left(@ANR, @I)


		set @I = 1
	end

	set @I = @I - 1

end


select @BID=A_ID
from tauftrag a inner join tKunden k
	on a.a_k_id=k_id
where a_nr=@NR and k.k_nr=@ANR

if @BID is not null
begin
	set @E = 0

	delete from tAuftragRelation 
		where av_a1_id=@AID and av_a2_id=@BID and av_original=1

end




GO

GRANT EXECUTE ON [dbo].[spAuftragLoeschen] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragLoeschen] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAuftragLöschen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAuftragLöschen] AS' 
END

GO


ALTER proc [dbo].[spAuftragLöschen]
@AID uniqueidentifier
as

delete from tauftrag where a_id=@AID

delete from st_dokument where d_o_id=@AID




GO

GRANT EXECUTE ON [dbo].[spAuftragLöschen] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragLöschen] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragLöschen] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAuftragMitarbeiter]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAuftragMitarbeiter] AS' 
END

GO


ALTER proc [dbo].[spAuftragMitarbeiter]
@AID uniqueidentifier, @MAID uniqueidentifier
as

insert into tAuftragMitarbeiter(AM_A_ID, AM_MA_ID, AM_Bis)
select @AID, @MAID, getdate()



GO

GRANT EXECUTE ON [dbo].[spAuftragMitarbeiter] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragMitarbeiter] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragMitarbeiter] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAuftragMitarbeiterInfo]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAuftragMitarbeiterInfo] AS' 
END

GO


ALTER proc [dbo].[spAuftragMitarbeiterInfo]
@AID uniqueidentifier
/*
Zeigt die Mitarbeiter an einem Auftrag als Infotext an
*/
as

declare @M varchar(255), @Erg varchar(4000)

set nocount on

DECLARE UC CURSOR FOR
SELECT 'bis '+convert(varchar, am_bis, 104)+': '+ ma_name+', '+ma_vorname
FROM tauftragmitarbeiter am inner join tMitarbeiter m
	on am.am_ma_id=m.ma_id
WHERE AM_A_ID=@AID
ORDER BY AM_BIS

OPEN UC

FETCH NEXT FROM UC
INTO @M

set @Erg=''

WHILE (@@FETCH_STATUS = 0)
BEGIN
	set @Erg = left(@Erg+@M+char(13)+char(10), 4000)

    FETCH NEXT FROM UC
    INTO @M
END

CLOSE UC

DEALLOCATE UC

select @ERg as Ergebnis

-- exec dbo.spAuftragMitarbeiterInfo '{EDB270DB-22E0-41F6-B8A0-4D0307EE2DAE}'




GO

GRANT EXECUTE ON [dbo].[spAuftragMitarbeiterInfo] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragMitarbeiterInfo] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragMitarbeiterInfo] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS OFF

GO

SET QUOTED_IDENTIFIER OFF

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAuftragMitarbeiterListe]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAuftragMitarbeiterListe] AS' 
END

GO


ALTER proc [dbo].[spAuftragMitarbeiterListe]
@AID uniqueidentifier
as

select AM_ID, AM_A_ID, MA_Name, MA_Vorname, AM_Bis
from tAuftragMitarbeiter ma inner join tMitarbeiter m
	on ma.am_ma_id=m.ma_id
where ma.am_a_id=@AID
order by am_Bis desc




GO

GRANT EXECUTE ON [dbo].[spAuftragMitarbeiterListe] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragMitarbeiterListe] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragMitarbeiterListe] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAuftragNeu]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAuftragNeu] AS' 
END

GO


ALTER proc [dbo].[spAuftragNeu]
@Title varchar(255), @KID uniqueidentifier, @APID uniqueidentifier
/*

Neuer Auftrag

© 2009 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

declare @Modus char(1), @Max int, @Kurz varchar(255), @AZ varchar(255), @AID uniqueidentifier

-- Aktienzeichn
select @AZ=k_aktenzeichen
from tKunden
where k_id=@KID

-- Auftragsnummer
select @Modus= cast([Value] as char(1)) from settings where sKey='NumberSystemAuftrag'


if @Modus='0'
begin
	select @Max=max(A_Nr) from tauftrag

end

if @Modus='1'
begin
	select @Max=max(A_Nr) from tauftrag where a_k_id=@KID

end


if @Modus='2'
begin
	select @Kurz=K_NR from tKunden where K_ID=@KID
	select @Max=max(A_Nr) from tauftrag where exists (select k_id from tKunden where K_NR=@Kurz and a_k_id=k_id)
end

set @Max=isnull(@Max,0)+1


--Auftragss-ID
set @AID = newid()

-- Einfügen Datensatz
insert into dbo.tAuftrag(A_ID, A_K_ID, A_Nr, A_Aktenzeichen, A_Titel, A_AP_ID)
values (@AID, @KID, @Max, @AZ, @Title, @APID)

-- Rückgabewert
select @AID as A_ID



GO

GRANT EXECUTE ON [dbo].[spAuftragNeu] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragNeu] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragNeu] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAuftragNummerListe]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAuftragNummerListe] AS' 
END

GO


ALTER proc [dbo].[spAuftragNummerListe]

/*
Liste aller Auftragsnummern

© 2009 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

select A_ID, K_Nr+ cast(A_Nr as varchar(255)) as A_Nr
from tauftrag a inner join tKunden k
	on a.A_K_ID=k.k_ID
order by A_Nr



GO

GRANT EXECUTE ON [dbo].[spAuftragNummerListe] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragNummerListe] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragNummerListe] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAuftragQueriesHolen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAuftragQueriesHolen] AS' 
END

GO


ALTER proc [dbo].[spAuftragQueriesHolen]
@AQ_ID int
/*
Auftragsqueries holen

© 2010 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

select replace(AQ_Where, '??CurrentDate??', 'Convert(smalldatetime, '''+CONVERT(varchar, getdate(), 112)+''',112)') as AQ_Where
from dbo.tAuftragQueries
where AQ_ID=@AQ_ID




GO

GRANT EXECUTE ON [dbo].[spAuftragQueriesHolen] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragQueriesHolen] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragQueriesHolen] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAuftragRelationen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAuftragRelationen] AS' 
END

GO




ALTER   proc [dbo].[spAuftragRelationen]
@AID uniqueidentifier
as


select a_id, a_nr, k_nr, k_name, av_original
from tauftragrelation ar inner join taUftrag a
	on ar.av_a2_id=a.a_id
	inner join tkunden k
	on a.a_k_id=k.k_id
where ar.av_a1_id=@AID
order by k_nr, a_nr







GO

GRANT EXECUTE ON [dbo].[spAuftragRelationen] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragRelationen] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragRelationen] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAuftragRelationen1]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAuftragRelationen1] AS' 
END

GO


ALTER proc [dbo].[spAuftragRelationen1]
@AID uniqueidentifier, @T varchar(8000) out
/*
Links für Anzeige in Word holen
*/
as

declare @M varchar(255)

set @T = isnull(@T,'')


DECLARE UC CURSOR FOR
select k_nr+cast(a_nr as varchar(50))+' '
	--+k_name
	+case av_original when 1 then ' Original' else '' end
from tauftragrelation ar inner join taUftrag a
	on ar.av_a2_id=a.a_id
	inner join tkunden k
	on a.a_k_id=k.k_id
where ar.av_a1_id=@AID
order by k_nr, a_nr

OPEN UC

FETCH NEXT FROM UC
INTO @M

WHILE (@@FETCH_STATUS = 0)
BEGIN

	set @T = @T + @M + char(13)+char(10)

    FETCH NEXT FROM UC
    INTO @M
END

CLOSE UC

DEALLOCATE UC

/*
declare @T varchar(8000) 

exec [dbo].[spAuftragRelationen1] '{DC6F0881-D90A-46AE-BDB1-958B7C9AE801}', @T out

print @T
*/




GO

GRANT EXECUTE ON [dbo].[spAuftragRelationen1] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragRelationen1] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragRelationen1] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAuftragRelationenUpdate]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAuftragRelationenUpdate] AS' 
END

GO


ALTER      proc [dbo].[spAuftragRelationenUpdate]
/*
Auftragsdaten aufbereiten
*/
as

DECLARE @AID uniqueidentifier, @BID uniqueidentifier, @name varchar(40)

set nocount on
set transaction isolation level read uncommitted

/*
Kunden-APs trimmen
*/
update tAnsprechpartner set AP_Zuname=rtrim(ltrim(AP_Zuname))

/*
Auftragsstichwörter
*/
UPDATE tAuftrag SET A_Stichwörter='', A_Links='', A_Umsatz=0

DECLARE @ID uniqueidentifier, @S varchar(255)

DECLARE A_Stich CURSOR LOCAL FORWARD_ONLY
FOR 
SELECT S_ID, S_Stichwort
FROM tStichworte


OPEN A_Stich

FETCH NEXT FROM A_Stich INTO @ID, @S
WHILE (@@fetch_status <> -1)
BEGIN
	IF (@@fetch_status <> -2)
	BEGIN
		UPDATE tAuftrag set A_Stichwörter=left(A_Stichwörter+@S+';',1000)
		WHERE A_ID IN (SELECT AS_A_ID FROM tAuftragStichworte 
			WHERE AS_S_ID=@ID)

	END
	FETCH NEXT FROM A_Stich INTO @ID, @S
END

CLOSE A_Stich
DEALLOCATE A_Stich

/*
	Auftragsrelationen updaten
*/
delete from tAuftragRelation where av_original=0

insert into tauftragrelation(av_a1_id, av_a2_id, av_original)
select ar.av_a2_id, ar.av_a1_id, 0
from tAuftragrelation ar left join tAuftragrelation arx
on  arx.av_a1_id=ar.av_a2_id and 
		arx.av_a2_id=ar.av_a1_id
where arx.av_a1_id is null


create table #a(A_ID uniqueidentifier)

insert into #a(A_ID)
select a_id
from tauftrag a, tAuftragRelation ar
where a_id=ar.av_a1_id
group by a_id

insert into #a(A_ID)
select a.a_id
from tauftrag a inner join tAuftragRelation ar
	on a.a_id=ar.av_a2_id
	left join #a
	on a.a_id=#a.a_id
where #a.a_id is null	
group by a.a_id


DECLARE A_Cursor CURSOR LOCAL READ_ONLY
FOR 
select a_id
from #a




OPEN A_Cursor

FETCH NEXT FROM A_Cursor INTO @AID
WHILE (@@fetch_status <> -1)
BEGIN

	EXEC dbo.spAuftragRelationenUpdate1 @AID, @AID, NULL


	FETCH NEXT FROM A_Cursor INTO @AID
END

CLOSE A_Cursor
DEALLOCATE A_Cursor

-- =============================================
-- Verknüpfungen
-- =============================================
DECLARE K_C CURSOR LOCAL
READ_ONLY
FOR 
SELECT     A_ID, dbo.tKunden.K_Nr+cast(dbo.tAuftrag.A_Nr as varchar(55))
FROM         dbo.tAuftrag INNER JOIN
                      dbo.tKunden ON dbo.tAuftrag.A_K_ID = dbo.tKunden.K_ID

OPEN K_C

FETCH NEXT FROM K_C INTO @AID, @name
WHILE (@@fetch_status <> -1)
BEGIN

	UPDATE tAuftrag SET A_Links=A_Links+@Name+', '
	FROM tAuftrag a, tAuftragRelation ar
	WHERE a.A_ID=ar.AV_A1_ID AND ar.AV_A2_ID=@AID

	FETCH NEXT FROM K_C INTO @AID, @name
END

CLOSE K_C
DEALLOCATE K_C

UPDATE tAuftrag SET A_Links=left(A_Links, len(A_Links)-2) where A_LINks LIKE '%, '

-- Umsatz für Aufträge eintragen
update tauftrag set A_Umsatz=isnull(rp.Netto,0)
from tauftrag a, (select rp_a_id, sum(rp_netto)  as Netto 
from trechnungspositionen
group by rp_a_id) as rp
where a.a_id=rp.rp_a_id


-- Rechnungen mit Auftragsinfo versehen
UPDATE tRechnung SET R_Auftrag=''

DECLARE K_C CURSOR LOCAL
READ_ONLY
FOR 
SELECT     A_ID, dbo.tKunden.K_Nr+cast(dbo.tAuftrag.A_Nr as varchar(55))
FROM         dbo.tAuftrag INNER JOIN
                      dbo.tKunden ON dbo.tAuftrag.A_K_ID = dbo.tKunden.K_ID

OPEN K_C

FETCH NEXT FROM K_C INTO @AID, @name
WHILE (@@fetch_status <> -1)
BEGIN

	UPDATE tRechnung SET R_Auftrag=R_Auftrag+@Name+', '
	WHERE R_ID IN (select rp_r_id from trechnungspositionen where rp_a_id=@AID group by rp_r_id)

	FETCH NEXT FROM K_C INTO @AID, @name
END

CLOSE K_C
DEALLOCATE K_C

UPDATE tRechnung SET R_Auftrag=left(R_auftrag,len(R_auftrag)-1)  where len(r_auftrag)>1







GO

GRANT EXECUTE ON [dbo].[spAuftragRelationenUpdate] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragRelationenUpdate] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragRelationenUpdate] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER OFF

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAuftragRelationenUpdate1]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAuftragRelationenUpdate1] AS' 
END

GO



ALTER   proc [dbo].[spAuftragRelationenUpdate1]
@AID uniqueidentifier, @OID uniqueidentifier, @XID uniqueidentifier
as


declare @BID uniqueidentifier

if @XID is null set @XID = isnull(@XID, '{442562FF-3B15-4916-AE86-85ACBEB466C6}')

	DECLARE B_Cursor CURSOR LOCAL
	READ_ONLY
	FOR 
	select av_a2_id as BID
	from tAuftragRelation ar
	where ar.av_a1_id =@AID and ar.av_a2_id<>@XID
		--and av_original=1	
	group by av_a2_id
	
	
	OPEN B_Cursor
	
	FETCH NEXT FROM B_Cursor INTO @BID
	WHILE (@@fetch_status <> -1)
	BEGIN
	
/*
		print @@nestlevel
		print @BID
		print @OID
		print @AID
		print @XID
		print '******************'
*/		

			if @AID<>@BID
			begin

				if @BID<>@OID
				begin

					if not exists (select * from tAuftragRelation 
						where av_a1_id=@OID and av_a2_id=@BID)
					begin
						--print 'XX'
		
						insert into tAuftragRelation(av_a1_id, av_a2_id, av_original)
						select @OID, @BID, 0
	
	
	
					end
	
					if not exists (select * from tAuftragRelation 
						where av_a2_id=@OID and av_a1_id=@BID)
					begin
						--print 'XX'
		
						insert into tAuftragRelation(av_a1_id, av_a2_id, av_original)
						select @BID, @OID, 0
	
	
	
					end
				end			

	
				--print 'XY'


				  
				if @XID<>@BID AND @BID<>@OID and @XID<>@OID
				begin
					--print 'Start'
					EXEC dbo.spAuftragRelationenUpdate1 @BID, @OID, @AID 
				end

			end





		
	
		FETCH NEXT FROM B_Cursor INTO @BID
	END
	
	CLOSE B_Cursor
	DEALLOCATE B_Cursor







GO

GRANT EXECUTE ON [dbo].[spAuftragRelationenUpdate1] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragRelationenUpdate1] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragRelationenUpdate1] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAuftragSavePfad]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAuftragSavePfad] AS' 
END

GO


ALTER proc [dbo].[spAuftragSavePfad]
@AID uniqueidentifier, @Dir varchar(900)
/*
Save the directory for the Auftrag

© 2019 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

update tauftrag set a_path=@DIR where A_ID=@AID



GO

GRANT EXECUTE ON [dbo].[spAuftragSavePfad] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragSavePfad] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragSavePfad] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAuftragSort]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAuftragSort] AS' 
END

GO


ALTER proc [dbo].[spAuftragSort]
@SID uniqueidentifier
/*
Aufträge sortiert anzeigen
*/
as

select *
from tauftrag a inner join tsort s
	on a.a_id=s.h_o_guid
where h_s_guid=@SID
order by h_sortid


GO

GRANT EXECUTE ON [dbo].[spAuftragSort] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragSort] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragSort] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAuftragsQueriesListe]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAuftragsQueriesListe] AS' 
END

GO


ALTER proc [dbo].[spAuftragsQueriesListe]
/*
Liste der Auftragsqueries

© 2010 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

select AQ_ID, AQ_name, replace(AQ_Where, '??CurrentDate??', 'Convert(smalldatetime, '''+CONVERT(varchar, getdate(), 112)+''',112)') as AQ_Where
from tAuftragQueries
order by aq_sortid




GO

GRANT EXECUTE ON [dbo].[spAuftragsQueriesListe] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragsQueriesListe] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragsQueriesListe] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAuftragsSucheNummer]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAuftragsSucheNummer] AS' 
END

GO


ALTER proc [dbo].[spAuftragsSucheNummer]
@Nr varchar(10)
/*
Auftrag über Kürzel suchen
*/
as

set nocount on
set transaction isolation level read uncommitted

-- Dokument-Identifier zur Sicherheit überprüfen
update tauftrag set a_docidentifier=k_nr+cast(a_nr as varchar(50))
from tauftrag a, tkunden k
where a.a_k_id=k.k_id and isnull(a_docidentifier,'')<>k_nr+cast(a_nr as varchar(50))

select A_ID 
from tauftrag 
where a_docidentifier LIKE @Nr



GO

GRANT EXECUTE ON [dbo].[spAuftragsSucheNummer] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragsSucheNummer] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragsSucheNummer] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAuftragStichworteDoppelteLoeschen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAuftragStichworteDoppelteLoeschen] AS' 
END

GO


ALTER proc [dbo].[spAuftragStichworteDoppelteLoeschen]
/*
Doppelte Auftragsstichworte löschen
*/
as

delete from tauftragstichworte
where as_id in 
(
select max(cast(as_id as varchar(55))) as MID
from tauftragstichworte
group by as_a_id, as_s_id
having count(*)>1
)



GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAuftragTyp]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAuftragTyp] AS' 
END

GO


ALTER proc [dbo].[spAuftragTyp]
/*
Auswahlliste eines Auftragstyps

© 2009 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

select 0 as ID, 'Auftrag' as Anzeige, 1 as SortID
UNION
select 5 as ID, 'Auftrag ohne Rechnung' as Anzeige, 2 as SortID
union
select 1 , 'Kostenvoranschlag', 3 as SortID
union
select 2 , 'Stornierter Auftrag', 4
union
select 3 , 'Rechnungstellender Mitarbeiter', 5
union
select 4, 'Überwachung', 6
order by sortid




GO

GRANT EXECUTE ON [dbo].[spAuftragTyp] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragTyp] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragTyp] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAuftragVerknuepfen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAuftragVerknuepfen] AS' 
END

GO



ALTER  proc [dbo].[spAuftragVerknuepfen]
@AID uniqueidentifier, @ANR varchar(255), @E bit out
as

declare @I int, @Nr int, @BID uniqueidentifier

set @I = len(@ANR)
set @E=1

while @I>1
begin
	if substring(@ANR, @I, 1) NOT IN ('0', '1', '2', '3', '4', '5', '6', '7', '8', '9')
	begin
		set @NR = cast(right(@ANR, len(@ANR)-@I) as int)

		set @ANR = left(@ANR, @I)


		set @I = 1
	end

	set @I = @I - 1

end


select @BID=A_ID
from tauftrag a inner join tKunden k
	on a.a_k_id=k_id
where a_nr=@NR and k.k_nr=@ANR

if @BID is not null
begin
	set @E = 0

	delete from tAuftragRelation 
		where av_a1_id=@AID and av_a2_id=@BID and av_original=0

	insert into tAuftragRelation(av_a1_id, av_a2_id, av_original)
	select @AID, @BID, 1
	where not exists (select * from tAuftragRelation 
		where av_a1_id=@AID and av_a2_id=@BID and av_original=1)


end









GO

GRANT EXECUTE ON [dbo].[spAuftragVerknuepfen] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragVerknuepfen] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spAuftragVerknuepfen] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER OFF

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAusgaben]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAusgaben] AS' 
END

GO

ALTER procedure [dbo].[spAusgaben]
@Von datetime, @Bis datetime
as

SELECT B_KategorieID AS KategorieID, Sum(B_Ausgabe) AS A1, Sum(B_AusgabeMwST) AS A2
from dbo.tBuchungen 
where b_datum>=@Von and b_datum<=@Bis
GROUP BY B_KategorieID
HAVING Sum(B_Ausgabe)<>0




GO

GRANT EXECUTE ON [dbo].[spAusgaben] TO [EÜRechnung] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAuswertungen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAuswertungen] AS' 
END

GO






ALTER procedure [dbo].[spAuswertungen]
@ID int
as

select *
from dbo.t_auswertungen
where A_ID=@ID








GO

GRANT EXECUTE ON [dbo].[spAuswertungen] TO [public] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spBC_AbgleichKonto]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spBC_AbgleichKonto] AS' 
END

GO


ALTER proc [dbo].[spBC_AbgleichKonto]

/*
Kontoabgleich mit VermoegenDB für Fa. Bodoconsult

© 2009 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


	--set nocount on
	set transaction isolation level read uncommitted

	declare @skey varchar(25)

	select @skey=[value] from settings where skey='BeginnGeschäftsjahr'



	create table #r(R_ID uniqueidentifier
		, R_Datum datetime
		, R_Nr varchar(50)
		, R_Jahr int null
		, R_Brutto real null
		, R_Zahlungsdatum datetime null
		, R_BruttoReal real null
	)

	insert into #r(r_id, r_datum, r_nr, r_brutto, r_jahr)
	select r_id, r_datum, r_nr, isnull(r_nettoges,0)+isnull(r_mwstges,0), r_jahr
	from trechnung
	--where R_Nr=1043
	--	and 
	-- where R_Jahr=2015
	where r_zahlungsdatum is null


	declare @Mindatum datetime
	
	select @Mindatum=min(R_datum) from #r

	--select * from #r
	--return
	
	create table #b(b_datum smalldatetime, B_Bemerkung varchar(max), B_Betrag real)

	insert into #b(b_datum, B_Bemerkung, B_Betrag)
	select b_datum, cast(b_bemerkung as varchar(max)) as B_bemerkung, abs(B_BetragEUR)
	from dbo.extBewegungen
	where b_ao_id=110
		and B_BetragEUR<0
		and B_Datum>=@Mindatum


	update #b
	set b_bemerkung=REPLACE(B_Bemerkung, 'GUTSCHRIFT ', '')

	update #b
	set b_bemerkung=replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(b_bemerkung, '-NO ', ''), 'INV', 'OP'),'RG','OP'), 'R', 'OP'), '.',''), '  ', ''), '/',''),'RE-NR', 'OP'), 'RENR', 'OP'), 'RNR', 'OP'), 'INV-NO ', 'OP'), 'INV-NO', 'OP'), char(13),''), char(10),'')
	
	--select * from #b where b_datum between '1.12.2015' and '15.12.2016'
	--order by b_datum
	--return

--select * from #r

	update #r
	set r_zahlungsdatum=b_datum,
		R_BruttoReal=B_betrag
	from #b b inner join #r
		on b.b_bemerkung like '%OP'+#r.R_Nr+'%'
			and B_Datum between R_Datum and dateadd(mm, 3, R_Datum)
			and B_Betrag>=R_Brutto*0.99 
			
	--select *
	--from #b
	--where b_datum >'1.9.2015'

	--select * from #r
	--return


	update #r
	set r_zahlungsdatum=b_datum,
		R_BruttoReal=B_betrag
	from #b b inner join #r
		on b.b_bemerkung like '%OP%'+#r.R_Nr+right(cast(#r.R_jahr as varchar(25)),2)+'%'
			and B_Datum between R_Datum and dateadd(mm, 3, R_Datum)

	delete from #r where R_zahlungsdatum is null

	update trechnung
	set R_Zahlungsdatum=#r.R_Zahlungsdatum
	from trechnung inner join #r
		on trechnung.r_id=#r.r_id
	where #r.R_BruttoReal>=#r.R_Brutto*0.9

	declare @Mail varchar(255), @D smalldatetime, @MailSubject varchar(255), @Msg varchar(8000), @ID varchar(max)
	
	set @D = convert(smalldatetime, convert(varchar, GETDATE(), 112))

	select @Mail=CAST([value] as varchar(255)) from dbo.Settings where sKey='RECH_Mail_Zahlungseingang'
	
	--select @Mail
	--return
	
	set @Msg = ''
	
	select @Msg = @Msg + '<p>Teilzahlung '+CAST(R_BruttoReal as varchar(25))+' auf ReNr '+R_Nr+' vom '+CONVERT(varchar, r_datum, 104)+'</p>'
	from #r
	where #r.R_BruttoReal<#r.R_Brutto*0.9
		and R_Zahlungsdatum>=@D
	
	
	set @MailSubject = 'Teilzahlung Rechnungen '+cast(getdate() as varchar(20))

	if len(ISNULL(@Msg,''))>0  exec dbo.spMail_New @Mail,  @MailSubject, @Msg, null, null, null


	truncate table #b
	truncate table #r

	exec dbo.spRechnung_Mail_Zahlungseingang



GO

GRANT EXECUTE ON [dbo].[spBC_AbgleichKonto] TO [Admin] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spBuchungenDatum]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spBuchungenDatum] AS' 
END

GO


ALTER Procedure [dbo].[spBuchungenDatum]
@DV datetime, @DB datetime
As

if @DV is null set @DV = '1.1.1900'
if @DB is null set @DB = dateadd(dd, 365, convert(smalldatetime, convert(varchar, getdate(),112), 112))


select * 
from tBuchungen 
where b_datum>=@DV and b_datum<=@DB



GO

GRANT EXECUTE ON [dbo].[spBuchungenDatum] TO [EÜRechnung] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spBuchungenDelete]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spBuchungenDelete] AS' 
END

GO


ALTER proc [dbo].[spBuchungenDelete]
@ID uniqueidentifier
/*
Buchung löschen
*/
as

delete from tbuchungen where b_id=@ID



GO

GRANT EXECUTE ON [dbo].[spBuchungenDelete] TO [EÜRechnung] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spBuchungenHolen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spBuchungenHolen] AS' 
END

GO


ALTER proc [dbo].[spBuchungenHolen]
@ID uniqueidentifier
/*
Eine buchung holen
*/
as

select *
from tBuchungen
where b_id=@ID




GO

GRANT EXECUTE ON [dbo].[spBuchungenHolen] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spBuchungenHolen] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER OFF

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spBuchungenListe2]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spBuchungenListe2] AS' 
END

GO


ALTER proc [dbo].[spBuchungenListe2]
@DV datetime, @DB datetime
as

select b.*, k.k_name
from tBuchungen b left join tKategorien k
	on b.b_kategorieid=k.k_id
where b_datum>=@DV and b_datum<=@DB




GO

GRANT EXECUTE ON [dbo].[spBuchungenListe2] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spBuchungenListe2] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spBuchungenNeu]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spBuchungenNeu] AS' 
END

GO


ALTER proc [dbo].[spBuchungenNeu]
/*
Neue Buchung anlegen
*/
as
declare @ID uniqueidentifier, @Max int

set nocount on 

set @ID = newid()

select @Max=max(isnull(b_belegnr,0)) from tbuchungen

set @Max = isnull(@Max,0)+1

insert into tBuchungen(b_id, b_kategorieid, b_originalid, b_belegnr, b_einnahme, b_einnahmemwst, b_ausgabe, b_ausgabemwst)
select @ID, '7FC93301-62D4-49C9-9D96-ED2DE390ACF6', null, @Max, 0, 0, 0, 0

select @ID as ID



GO

GRANT EXECUTE ON [dbo].[spBuchungenNeu] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spBuchungenNeu] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spBuchungsliste]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spBuchungsliste] AS' 
END

GO


ALTER PROCEDURE [dbo].[spBuchungsliste] 
@DV smalldatetime, @DB smalldatetime, @BV money, @BB money
/*
Liste aller Buchungen
*/

AS

if @DV is null set @DV = '1.1.1900'
if @DB is null set @DB = dateadd(dd, 365, convert(smalldatetime, convert(varchar, getdate(),112), 112))

SELECT tBuchungen.*, K_Name 
FROM tBuchungen with (noLock) LEFT JOIN tKategorien with (noLock) 
ON  tBuchungen.B_KategorieID= tKategorien.K_ID

WHERE (((tBuchungen.B_OriginalID) Is Null)) 
	and B_Datum>=@DV
	and b_datum<=@DB
	and isnull(b_einnahme,0)>=isnull(@BV, isnull(b_einnahme,0))
	and isnull(b_einnahme,0)<=isnull(@BB, isnull(b_einnahme,0))
	and isnull(b_ausgabe,0)>=isnull(@BV, isnull(b_ausgabe,0))
	and isnull(b_ausgabe,0)<=isnull(@BB, isnull(b_ausgabe,0))
ORDER BY tBuchungen.B_Datum DESC



GO

GRANT EXECUTE ON [dbo].[spBuchungsliste] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spBuchungsliste] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spBuchungsliste1]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spBuchungsliste1] AS' 
END

GO

ALTER procedure [dbo].[spBuchungsliste1]
as

SELECT tBuchungen.*, tKategorien.K_Name
FROM tBuchungen LEFT JOIN tKategorien ON tBuchungen.B_KategorieID = tKategorien.K_ID
WHERE tBuchungen.B_OriginalID Is Not Null
ORDER BY tBuchungen.B_Datum DESC





GO

GRANT EXECUTE ON [dbo].[spBuchungsliste1] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spBuchungsliste1] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spCheckBuchungen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spCheckBuchungen] AS' 
END

GO




ALTER    procedure [dbo].[spCheckBuchungen]
as

delete from tBuchungen 
where B_OriginalID in (select RP_ID from tRechnungspositionen 
	where RP_R_ID in (select r_id from tRechnung where R_Zahlungsdatum is null))

delete from dbo.tabrechnung where ab_a_id not in (select a_id from tauftrag)

delete from dbo.tRechnungspositionen where rp_r_id not in (select r_id from dbo.trechnung)
delete from dbo.tRechnungspositionen where rp_ab_id not in (select ab_id from tAbrechnung)
	and rp_r_id in (select r_id from dbo.trechnung where r_freihand=0)





GO

GRANT EXECUTE ON [dbo].[spCheckBuchungen] TO [EÜRechnung] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spDSGVO_AdressenExport]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spDSGVO_AdressenExport] AS' 
END

GO


ALTER proc [dbo].[spDSGVO_AdressenExport]
@AID uniqueidentifier
/*
Exportiere Kundendaten nach Excel für DSGVO

© 2009 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

SELECT [A_ID]
      ,[A_Firma]
      ,[A_Zuname]
      ,[A_Vorname]
      ,[A_Strasse]
      ,[A_PLZ]
      ,[A_Ort]
      ,[A_Telefon]
      ,[A_TelefonPrivat]
      ,[A_Mobil]
      ,[A_MobilPrivat]
      ,[A_Fax]
      ,[A_FaxPrivat]
      ,[A_eMail]
      ,[A_eMailPrivat]
      ,[A_Privat]
      ,[A_AK_ID]
      ,[A_Land]
      ,[A_StrassePrivat]
      ,[A_PLZPrivat]
      ,[A_OrtPrivat]
      ,[A_LandPrivat]
      ,[A_Geburtstag]
      ,[a_funktion]
      ,[A_Geschlecht]
      ,[A_Bemerkung]
      ,[A_DateCreated]
      ,[A_LastUpdated]
      ,[A_DSGVO_Sperre]
FROM [dbo].[tAdressen]
WHERE A_ID=@AID



GO

GRANT EXECUTE ON [dbo].[spDSGVO_AdressenExport] TO [EÜRechnung] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spDSGVO_AnsprechpartnerCheck]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spDSGVO_AnsprechpartnerCheck] AS' 
END

GO


ALTER proc [dbo].[spDSGVO_AnsprechpartnerCheck]

/*
Check if contact name is printed on invoices

© 2019 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

declare @APAnzeige char(1)

select @APAnzeige=isnull(cast([value] as char(1)),'') from settings where skey='ReAPAnzeigen'
 

declare @data table (K_ID uniqueidentifier, AP_ID uniqueidentifier, AP_Anzeige varchar(max), Datum datetime)

insert into @Data(K_ID, AP_ID, Datum, AP_Anzeige)

SELECT dbo.tAuftrag.A_K_ID
	, dbo.tAnsprechpartner.AP_ID
	, max(AB_Datum)
	, min(CASE @APAnzeige WHEN '1' THEN
		char(13)+char(10)+
		rtrim(isnull(dbo.tAnsprechpartner.ap_anrede+' ','')+isnull(dbo.tAnsprechpartner.ap_titel+' ','')+isnull(dbo.tAnsprechpartner.ap_zuname,''))
		else '' end) as Anzeige
		
FROM dbo.tAbrechnung INNER JOIN
    dbo.tAuftrag ON 
    dbo.tAbrechnung.AB_A_ID = dbo.tAuftrag.A_ID INNER JOIN
    dbo.tKunden ON 
    dbo.tAuftrag.A_K_ID = dbo.tKunden.K_ID INNER JOIN
    dbo.tAnsprechpartner ON 
    dbo.tAuftrag.A_AP_ID = dbo.tAnsprechpartner.AP_ID
WHERE isnull(AP_Referenz,'')=''
	AND AP_Zuname NOT LIKE 'XX%'
GROUP BY dbo.tAuftrag.A_ID, dbo.tAuftrag.A_K_ID, dbo.tAnsprechpartner.AP_ID

DELETE FROM @Data WHERE ISNULL(AP_Anzeige,'')=''

SELECT K_Nr, K_Name, 
	AP_Anzeige, 
	Datum as LetzteNutzung
FROM @Data d INNER JOIN tKunden k
	ON d.K_ID=k.K_ID
	INNER JOIN dbo.tAnsprechpartner ap
	ON d.AP_ID=ap.AP_ID



GO

GRANT EXECUTE ON [dbo].[spDSGVO_AnsprechpartnerCheck] TO [EÜRechnung] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spDSGVO_AnsprechpartnerExport]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spDSGVO_AnsprechpartnerExport] AS' 
END

GO


ALTER proc [dbo].[spDSGVO_AnsprechpartnerExport]
@APID uniqueidentifier
/*
Exportiere Kundendaten nach Excel für DSGVO

© 2009 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

SELECT [K_Nr]
      ,[K_Name]
      ,[K_Abteilung]
      ,[K_AP]
      ,[K_Strasse]
      ,[K_PLZ]
      ,[K_Ort]
      ,[K_Land]
	  ,[K_Tel]
      ,[K_Fax]
      ,[K_eMail]
	  ,[K_EmailZentrale]

      ,[K_R_Name]
      ,[K_R_Abteilung]
      ,[K_R_AP]
      ,[K_R_Strasse]
      ,[K_R_PLZ]
      ,[K_R_Ort]
      ,[K_R_Land]
	  ,[K_R_Tel]
      ,[K_R_Fax]
      ,[K_R_eMail]


      ,[K_AnredeAP]     
      ,[K_Vorsatz]
      ,[K_APVorsatz]

	  ,[K_R_AnredeAP]
      ,[K_R_Vorsatz]     
      ,[K_R_APVorsatz]

      ,[K_DSGVO_Sperre]

	  ,[AP_Zuname]
      ,[AP_Vorname]
      ,[AP_Anrede]
      ,[AP_Tel]
      ,[AP_Fax]
      ,[AP_eMail]
      ,[AP_AnredeBrief]
      ,[AP_Mobil]
      ,[AP_Titel]
      ,[AP_Position]
      ,[AP_Hinweise]
      ,[AP_DSGVO_Sperre]

FROM [dbo].[tAnsprechpartner] a INNER JOIN [dbo].[tKunden] k
	ON a.AP_K_ID=k.K_ID
WHERE AP_ID=@APID



GO

GRANT EXECUTE ON [dbo].[spDSGVO_AnsprechpartnerExport] TO [EÜRechnung] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spDSGVO_KundenExport]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spDSGVO_KundenExport] AS' 
END

GO


ALTER proc [dbo].[spDSGVO_KundenExport]
@KID uniqueidentifier
/*
Exportiere Kundendaten nach Excel für DSGVO

© 2009 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

SELECT [K_Nr]
      ,[K_Name]
      ,[K_Abteilung]
      ,[K_AP]
      ,[K_Strasse]
      ,[K_PLZ]
      ,[K_Ort]
      ,[K_Land]
	  ,[K_Tel]
      ,[K_Fax]
      ,[K_eMail]
	  ,[K_EmailZentrale]

      ,[K_R_Name]
      ,[K_R_Abteilung]
      ,[K_R_AP]
      ,[K_R_Strasse]
      ,[K_R_PLZ]
      ,[K_R_Ort]
      ,[K_R_Land]
	  ,[K_R_Tel]
      ,[K_R_Fax]
      ,[K_R_eMail]


      ,[K_AnredeAP]     
      ,[K_Vorsatz]
      ,[K_APVorsatz]

	  ,[K_R_AnredeAP]
      ,[K_R_Vorsatz]     
      ,[K_R_APVorsatz]

      ,[K_DSGVO_Sperre]
FROM [dbo].[tKunden]
WHERE K_ID=@KID




GO

GRANT EXECUTE ON [dbo].[spDSGVO_KundenExport] TO [EÜRechnung] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spDSGVO_MitarbeiterExport]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spDSGVO_MitarbeiterExport] AS' 
END

GO


ALTER proc [dbo].[spDSGVO_MitarbeiterExport]
@MAID uniqueidentifier
/*
Exportiere Mitarbeiterdaten nach Excel für DSGVO

© 2009 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

SELECT [MA_Name]
      ,[MA_Vorname]
      ,[MA_Tel]
      ,[MA_Fax]
      ,[MA_eMail]
      ,[MA_Strasse]
      ,[MA_PLZ]
      ,[MA_Ort]
      ,[MA_Aktiv]
      ,[MA_Land]
      ,[MA_Mobil]
      ,[MA_KontoNr]
      ,[MA_BLZ]
      ,[MA_UserNT]
      ,[MA_DSGVO_Sperre]
FROM [dbo].[tMitarbeiter]
WHERE MA_ID=@MAID



GO

GRANT EXECUTE ON [dbo].[spDSGVO_MitarbeiterExport] TO [EÜRechnung] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER OFF

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spEinnahmen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spEinnahmen] AS' 
END

GO


ALTER procedure [dbo].[spEinnahmen]
@Von datetime, @Bis datetime
as

SELECT B_KategorieID AS KategorieID, Sum(B_Einnahme) AS E1, Sum(B_EinnahmeMwST) AS E2
from dbo.tBuchungen 
where b_datum>=@Von and b_datum<=@Bis
GROUP BY B_KategorieID
HAVING Sum(B_Einnahme)<>0




GO

GRANT EXECUTE ON [dbo].[spEinnahmen] TO [EÜRechnung] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spExterneRechnungen_Add]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spExterneRechnungen_Add] AS' 
END

GO


ALTER proc [dbo].[spExterneRechnungen_Add]
@E_GUID uniqueidentifier,
@E_CustomerId uniqueidentifier,
@E_Date date,
@E_InvoiceNr varchar(50),
@E_AmountNet money,
@E_AmountVat money,
@E_AmountTotal money,
@E_InvoicePath varchar(900),
@E_jahr int,
@E_Zahlungsdatum smalldatetime
/*
Externe Rechnung hinzufügen

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try
if exists (select * from [dbo].[tExterneRechnungen] where E_Guid=@E_GUID)
begin

	UPDATE [dbo].[tExterneRechnungen]
	   SET [E_CustomerId] = @E_CustomerId
		  ,[E_Date] = @E_Date
		  ,[E_InvoiceNr] = @E_InvoiceNr
		  ,[E_AmountNet] = @E_AmountNet
		  ,[E_AmountVat] = @E_AmountVat
		  ,[E_AmountTotal] = @E_AmountTotal
		  ,[E_InvoicePath] = @E_InvoicePath
		  ,[E_jahr] = @E_jahr
		  ,[E_Zahlungsdatum] = @E_Zahlungsdatum
	where E_Guid=@E_GUID

end
else
begin
	INSERT INTO [dbo].[tExterneRechnungen]
           ([E_GUID]
           ,[E_CustomerId]
           ,[E_Date]
           ,[E_InvoiceNr]
           ,[E_AmountNet]
           ,[E_AmountVat]
           ,[E_AmountTotal]
           ,[E_InvoicePath]
           ,[E_jahr]
           ,[E_Zahlungsdatum])
     VALUES
           (@E_GUID
           ,@E_CustomerId
           ,@E_Date
           ,@E_InvoiceNr
           ,@E_AmountNet
           ,@E_AmountVat
           ,@E_AmountTotal
           ,@E_InvoicePath
           ,@E_jahr
           ,@E_Zahlungsdatum)
end



--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg
	
--end catch



GO

GRANT EXECUTE ON [dbo].[spExterneRechnungen_Add] TO [EÜRechnung] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spGEN_Prepare_Rechnungen_Verwalten]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spGEN_Prepare_Rechnungen_Verwalten] AS' 
END

GO


ALTER proc [dbo].[spGEN_Prepare_Rechnungen_Verwalten]
/*
Rechnungen erinnern und anmahnen

© 2010 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

begin try

	declare @Mail varchar(255), @AD smalldatetime, @MailSubject varchar(255), @Msg varchar(8000)
	
	set @AD = GETDATE()
	
	select @Mail=CAST([value] as varchar(255)) from dbo.Settings where sKey='RECH_Mail_Erinnerung'
	
	set @MailSubject = 'Überfällige Rechnungen '+convert(varchar, getdate(), 114)
	
	set @Msg = ''
	
	select @Msg=@Msg +'R'+R_NrText+'/'+CAST(R_Jahr as varCHAR(4))
		+' über brutto '+cast(ISNULL(R_NettoGes,0)+ISNULL(R_MwstGes,0) as varchar(500))+' EUR an '+
		+isnull(cast(R_K_Adresse as varchar(255)) ,'')
		+' vom '+CONVERT(varchar, R_Datum , 104)+', fällig '
		+CONVERT(varchar, dateadd(dd, R_Zahlungsziel, ISNULL(R_EmpfDatum, R_datum)), 104)+', ist überfällig<br/><br/>'+CHAR(13)+CHAR(10)
	from tRechnung r
	where R_Zahlungsdatum is null
		and dateadd(dd, R_Zahlungsziel, ISNULL(R_EmpfDatum, R_datum))<@AD
	order by R_Datum asc
	
	--select *
	--from tRechnung 
	--where R_Zahlungsdatum is null
	--	and dateadd(dd, R_Zahlungsziel, ISNULL(R_EmpfDatum, R_datum))<@AD
	--order by R_Datum asc

	set @Msg = REPLACE(replace(@Msg, CHAR(13),' '),char(10),' ')


	if isnull(@Msg, '')<>'' exec dbo.spMail_New @Mail,  'Überfällige Rechnungen', @Msg, null, null, null

end try
begin catch
	declare @MailMsg varchar(max)

	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
	print @MailMsg
	
	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
end catch



GO

GRANT EXECUTE ON [dbo].[spGEN_Prepare_Rechnungen_Verwalten] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spGEN_Prepare_Rechnungen_Verwalten] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spGEN_Prepare_Rechnungen_Verwalten] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spGEN_Prepare_Zahlungsziel]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spGEN_Prepare_Zahlungsziel] AS' 
END

GO


ALTER proc [dbo].[spGEN_Prepare_Zahlungsziel]

/*
Tatsächliches Zahlungsziel für Kunden ermitteln

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try

	declare @D smalldatetime

	set @D = dateadd(yy, -1, convert(smalldatetime, convert(varchar, getdate(), 112), 112))
	
	update tKunden
	set K_ZahlungszielReal=x.tage
	from tKunden k inner join (
		select R_K_ID, avg(datediff(dd, R_datum, R_Zahlungsdatum)) as Tage
		from tRechnung
		where (R_Datum>=@D	
			and R_Zahlungsdatum is not null)
		group by R_K_ID) as x
		on k.K_ID=x.R_K_ID
	where isnull(K_ZahlungszielReal,0)<>isnull(x.tage,0)
	
	
--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
--end catch



GO

GRANT EXECUTE ON [dbo].[spGEN_Prepare_Zahlungsziel] TO [Admin] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spGEN_RegelbuchungenTransfer]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spGEN_RegelbuchungenTransfer] AS' 
END

GO



ALTER   procedure [dbo].[spGEN_RegelbuchungenTransfer]
as

Declare @i int, @d Datetime, @M int, @BJ int, @BM int

SET DATEFORMAT dmy

set @M=year(getDate()) * 100 + month(getDate())

exec dbo.spCheckBuchungen 

exec dbo.spRechungenInBuchungen

select @D=cast(convert(varchar(25),[value],104) as datetime) from dbo.settings where skey='LastUpdate'
if @D is null select @D=min(a_datum) from t_auftrag

set @I = 0

set @BJ=year(@D)
set @BM=month(@D)

while (@BJ * 100 + @BM <= @M) AND @I<36
begin

	exec dbo.spInsertRegelBuchungen @BJ, @BM

	set @D = dateadd(mm, 1, @D)

	set @BJ=year(@D)
	set @BM=month(@D)

    	set @i = @i + 1
end

declare @Monat tinyint

select @Monat=cast(replace(replace(cast([value] as varchar(255)), '1.', ''),'.','') as tinyint) from dbo.Settings where sKey='BeginnGeschäftsjahr'

update tRechnung
set R_Jahr=YEAR(R_datum)
where MONTH(R_datum)>=@Monat
	and ISNULL(R_Jahr,0)<>YEAR(R_datum)
	
update tRechnung
set R_Jahr=YEAR(R_datum)-1
where MONTH(R_datum)<@Monat
	and ISNULL(R_Jahr,0)<>YEAR(R_datum)-1


if @I <>0 update settings set [value]=convert(varchar, getdate(),104) where skey='LastUpdate'




GO

GRANT EXECUTE ON [dbo].[spGEN_RegelbuchungenTransfer] TO [Admin] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER OFF

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spGetRechnungen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spGetRechnungen] AS' 
END

GO

ALTER    PROCEDURE [dbo].[spGetRechnungen]
@KID uniqueidentifier
/*
Zeige offene, nicht abgerechnete Positionen für einen Kunden an
*/
 AS

select A_ID, cast(A_NR as varchar)+' '+convert(varchar,isnull(A_Wiederaufnahme,A_Datum),104)+' '+isnull(A_titel,'')+' '
		+ isnull(ap_zuname, '')+isnull(', '+ap_vorname,'')
		+'      (' + cast(isnull((select sum(AB_Netto) 
from tAbrechnung 
WHERE AB_A_ID=a.A_ID 
and not exists  ( select RP_ID from  tRechnungsPositionen 
	where tRechnungsPositionen.RP_AB_ID=tAbrechnung.AB_ID)),0) as varchar) +' EUR)' AS A, A_K_ID 
FROM tAuftrag a LEFT JOIN tAnsprechpartner ap
	on a.a_ap_id=ap.ap_id
WHERE A_K_ID=@KID 
	--AND A_ErledigtAm is not null 
	AND a_typ IN (0, 4, 6) 
	and exists (select AB_ID from tAbrechnung WHERE AB_A_ID=a.A_ID 
	and not exists ( select RP_ID from  tRechnungsPositionen where tRechnungsPositionen.RP_AB_ID=tAbrechnung.AB_ID))
ORDER BY A_Datum DESC



GO

GRANT EXECUTE ON [dbo].[spGetRechnungen] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spGetRechnungen] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spH_Dsgvo_ListeSperren]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spH_Dsgvo_ListeSperren] AS' 
END

GO


ALTER proc [dbo].[spH_Dsgvo_ListeSperren]
/*
Liste der DSGVO-Sperren für Kunden setzen

© 2018 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

select K_Name,
	K_PLZ,
	K_Ort
from tKunden
where  K_Dsgvo_Sperre=1
order by K_Name, K_Ort,K_PLZ


--exec dbo.spKunden_Dsgvo_ListeSperren 




GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spHELP_Migration_ChangePaths]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spHELP_Migration_ChangePaths] AS' 
END

GO


ALTER proc [dbo].[spHELP_Migration_ChangePaths]
@OldPath varchar(900), @NewPath varchar(900)
/*

Change pathes during a migration process

© 2018 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


--set nocount on
set transaction isolation level read uncommitted


update Settings 
set [value]=replace([Value], @OldPath, @NewPath)

update ST_Dokument 
set [D_Path]=replace([D_path], @OldPath, @NewPath)

update ST_DokumentIdentifier
set [DI_Path]=replace([DI_path], @OldPath, @NewPath)

update tAuftrag
set [A_Path]=replace([A_path], @OldPath, @NewPath)

update tKunden
set [K_Path]=replace([K_path], @OldPath, @NewPath)

update tRechnung
set [R_Path]=replace([R_path], @OldPath, @NewPath)

update tVorlagen
set [V_Pfad]=replace([V_Pfad], @OldPath, @NewPath)


-- exec dbo.spHELP_Migration_ChangePaths '\\alterserver\freigabe', '\\neuerserver\freigabe'



GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spHELP_Migration_ChangeUsername]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spHELP_Migration_ChangeUsername] AS' 
END

GO




ALTER proc [dbo].[spHELP_Migration_ChangeUsername]
@UA varchar(255), @UN varchar(255)
/*
Change a username to a new username

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

begin try


update [dbo].[t_MenuFavorites]
set MF_user=@UN where MF_user=@UA

update [dbo].[t_Menu]
set M_user=@UN where M_user=@UA

update [dbo].[t_MenuUser]
set MU_user=@UN where MU_user=@UA

end try
begin catch
	declare @Mail varchar(255), @MailMsg varchar(max)

	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
	print @MailMsg
	
	--exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg
	
end catch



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

SET QUOTED_IDENTIFIER OFF

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spInsertRegelBuchungen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spInsertRegelBuchungen] AS' 
END

GO




ALTER    Procedure [dbo].[spInsertRegelBuchungen]
@Jahr int, @Monat int
As

INSERT INTO tBuchungen
    (B_Datum, B_KategorieID, B_Einnahme, B_Ausgabe, 
    B_EinnahmeMwST, B_AusgabeMwST, B_BelegNr, 
    B_Bemerkung, B_OriginalID)
SELECT convert(datetime, cast(isnull(RB_Tag, 1) AS varchar(2)) 
    + '.' + cast(@Monat AS varchar(2)) 
    + '.' + cast(@Jahr AS varchar(4)), 104) AS B_Datum, 
    RB_KategorieID, RB_Einnahme, RB_Ausgabe, 
    RB_EinnahmeMwST, RB_AusgabeMwST, RB_BelegNr, 
    RB_Bemerkung, RB_ID
FROM dbo.tRegelBuchungen
WHERE convert(datetime, cast(RB_Tag as varchar(2))+'.' + cast(@Monat AS varchar(2)) 
    + '.' + cast(@Jahr AS varchar(4)), 104)<=getdate() AND NOT EXISTS
        (SELECT *
      FROM tBuchungen
      WHERE datepart(dd,B_Datum)=RB_Tag and datepart(mm,B_Datum) = @Monat and datepart(yy,b_Datum)=@jahr and tBuchungen.b_originalID=tRegelBuchungen.RB_ID)
	return




GO

GRANT EXECUTE ON [dbo].[spInsertRegelBuchungen] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spInsertRegelBuchungen] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spKategorieBuchungen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spKategorieBuchungen] AS' 
END

GO

ALTER procedure [dbo].[spKategorieBuchungen]
@KID uniqueidentifier
as

SELECT     dbo.tBuchungen.*, dbo.tKategorien.K_Name
FROM         dbo.tBuchungen LEFT OUTER JOIN
                      dbo.tKategorien ON dbo.tBuchungen.B_KategorieID = dbo.tKategorien.K_ID
WHERE     dbo.tBuchungen.B_OriginalID =@KID
ORDER BY dbo.tBuchungen.B_Datum DESC



GO

GRANT EXECUTE ON [dbo].[spKategorieBuchungen] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKategorieBuchungen] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spKategorieListe]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spKategorieListe] AS' 
END

GO

ALTER procedure [dbo].[spKategorieListe]
as

SELECT tKategorien.K_ID, tKategorien.K_Name 
FROM dbo.tKategorien 
ORDER BY tKategorien.K_Name;




GO

GRANT EXECUTE ON [dbo].[spKategorieListe] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKategorieListe] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS OFF

GO

SET QUOTED_IDENTIFIER OFF

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spKategorien]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spKategorien] AS' 
END

GO

ALTER PROCEDURE [dbo].[spKategorien] AS

SELECT tKategorien.K_ID, tKategorien.K_Name FROM tKategorien ORDER BY tKategorien.K_Name

GO

GRANT EXECUTE ON [dbo].[spKategorien] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKategorien] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKategorien] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS OFF

GO

SET QUOTED_IDENTIFIER OFF

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spKillKategorie]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spKillKategorie] AS' 
END

GO

ALTER PROCEDURE [dbo].[spKillKategorie] 
@KALT uniqueidentifier, @KNeu uniqueidentifier
AS

update tbuchungen set B_KategorieID=@KNEU where B_KategorieID=@KALT
delete from tKategorien where K_ID=@KALT

GO

GRANT EXECUTE ON [dbo].[spKillKategorie] TO [EÜRechnung] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spKunden_CheckNr]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spKunden_CheckNr] AS' 
END

GO


ALTER proc [dbo].[spKunden_CheckNr]
@KNR varchar(20)
/*
Prüfe, wie oft Kundenkürzel bereits existiert

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

begin try

	select count(*) as Anzahl
	from tKunden
	where K_Nr=@KNR

end try
begin catch
	declare @Mail varchar(255), @MailMsg varchar(max)

	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
	print @MailMsg
	
	--exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
end catch



GO

GRANT EXECUTE ON [dbo].[spKunden_CheckNr] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKunden_CheckNr] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKunden_CheckNr] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spKunden_Delete]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spKunden_Delete] AS' 
END

GO


ALTER proc [dbo].[spKunden_Delete]
@KID uniqueidentifier
/*
Kunden löschen
*/
as

delete
from tkunden
where k_id=@KID
	and not exists (select * from tauftrag where a_k_id=@KID)




GO

GRANT EXECUTE ON [dbo].[spKunden_Delete] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKunden_Delete] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKunden_Delete] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spKunden_Dsgvo_ListeSperren]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spKunden_Dsgvo_ListeSperren] AS' 
END

GO



ALTER proc [dbo].[spKunden_Dsgvo_ListeSperren]
/*
Liste der DSGVO-Sperren für Kunden setzen

© 2018 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

select K_Name as[Name],
	K_Nr,
	K_PLZ as [PLZ],
	K_Ort as [Ort]
from tKunden
where  K_Dsgvo_Sperre=1
order by K_Name, K_Ort,K_PLZ


--exec dbo.spKunden_Dsgvo_ListeSperren 




GO

GRANT EXECUTE ON [dbo].[spKunden_Dsgvo_ListeSperren] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKunden_Dsgvo_ListeSperren] TO [EÜRechnung] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spKunden_Dsgvo_Sperre]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spKunden_Dsgvo_Sperre] AS' 
END

GO


ALTER proc [dbo].[spKunden_Dsgvo_Sperre]
@K_ID uniqueidentifier
/*
DSGVO-Sperre für Kunden setzen

© 2018 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

update tKunden
set K_Dsgvo_Sperre=case when K_Dsgvo_Sperre=0 then 1 else 0 end
where K_ID=@K_ID


--exec dbo.spKunden_Dsgvo_Sperre '5C3EEEBD-F1CE-4B2C-BBC9-2BDC1BBE09EA'
--select * from dbo.tKunden where K_ID='5C3EEEBD-F1CE-4B2C-BBC9-2BDC1BBE09EA'



GO

GRANT EXECUTE ON [dbo].[spKunden_Dsgvo_Sperre] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKunden_Dsgvo_Sperre] TO [EÜRechnung] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spKunden_MailOptionen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spKunden_MailOptionen] AS' 
END

GO


ALTER proc [dbo].[spKunden_MailOptionen]
/*
Liste mit Optionen für eMail-Versand
*/
as

select cast(0 as tinyint) as ID, 'Ansprechpartner erhält Mail' as typ

union

select cast(1 as tinyint) as ID, 'Ansprechpartner und Zentrale erhalten Mail' as typ

Union

select cast(2 as tinyint) as ID, 'Nur Zentrale erhält Mail' as typ




GO

GRANT EXECUTE ON [dbo].[spKunden_MailOptionen] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKunden_MailOptionen] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKunden_MailOptionen] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spKunden_MailVersand]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spKunden_MailVersand] AS' 
END

GO


ALTER proc [dbo].[spKunden_MailVersand]
@KID uniqueidentifier, @APID uniqueidentifier, @Typ tinyint
/*
@Typ	0	Standard-EMail-Empfänger laut Tabelle Kunden
		1	Ansprechpartner als Empfänger
*/
as

--set nocount on
declare @An varchar(255)

if @Typ=0
begin
	select case K_eMailTyp 
			-- nur Zentrale
			when 2 then isnull(K_emailzentrale,'')

			-- Zentrale und AP	
			when 1 then isnull(K_emailzentrale+';','')+isnull(isnull(AP_email, k_email),'')

			-- AP
			else isnull(AP_email, k_email) end
			as An, AP_AnredeBrief, AP_Titel,AP_Zuname, K_Crypt

	from tansprechpartner ap inner join tkunden k
		on ap.ap_k_id=k.k_id
	where ap_id=@APID
end
else
begin
	select isnull(AP_email, k_email) as An, AP_AnredeBrief, AP_Titel,AP_Zuname, K_crypt
	from tansprechpartner ap inner join tkunden k
		on ap.ap_k_id=k.k_id
	where ap_id=@APID
end




GO

GRANT EXECUTE ON [dbo].[spKunden_MailVersand] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKunden_MailVersand] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKunden_MailVersand] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spKunden_Neu]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spKunden_Neu] AS' 
END

GO


ALTER proc [dbo].[spKunden_Neu]
@KNR varchar(20), @Kname varchar(255)
/*
Prüfe, ob Kundenkürzel bereits existiert

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try

	declare @KID uniqueidentifier
	
	set @KID = NEWID()
	
	insert into dbo.tKunden(K_ID, K_Nr, K_Name)
	select @KID, @KNR, @KName

	select @KID as K_ID

--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	--exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
--end catch



GO

GRANT EXECUTE ON [dbo].[spKunden_Neu] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKunden_Neu] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spKunden_StandardAktenzeichen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spKunden_StandardAktenzeichen] AS' 
END

GO


ALTER proc [dbo].[spKunden_StandardAktenzeichen]
@KID uniqueidentifier
/*
Standardaktenzeichen für Kunden holen
*/
as

select k_aktenzeichen
from tKunden
where k_id=@KID




GO

GRANT EXECUTE ON [dbo].[spKunden_StandardAktenzeichen] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKunden_StandardAktenzeichen] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKunden_StandardAktenzeichen] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spKundenAktenzeichen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spKundenAktenzeichen] AS' 
END

GO

ALTER proc [dbo].[spKundenAktenzeichen] 
@KID uniqueidentifier, @A varchar(255) out
as

select @A=k_aktenzeichen
from dbo.tKunden
where K_ID=@KID




GO

GRANT EXECUTE ON [dbo].[spKundenAktenzeichen] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundenAktenzeichen] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundenAktenzeichen] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spKundenAnschriftRechnung]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spKundenAnschriftRechnung] AS' 
END

GO


ALTER proc [dbo].[spKundenAnschriftRechnung]
@KNR varchar(20)
/*
Kundenrechnungsanschrift holen
*/
as

select
    isnull(K_R_Vorsatz+char(13)+char(10),'')+
    isnull(K_R_Name+char(13)+char(10),'')+
    isnull(K_R_Abteilung+char(13)+char(10),'')+
    isnull(K_R_APVorsatz+char(13)+char(10),'')+
    isnull(K_R_AP+char(13)+char(10),'')+
    isnull(K_R_Strasse+char(13)+char(10),'')+' '+char(13)+char(10)+
    isnull(isnull(K_R_PLZ + ' ','') + K_R_Ort+char(13)+char(10),'')+
    isnull(K_R_Land+char(13)+char(10),'')
from tkunden
where k_nr=@KNR



GO

GRANT EXECUTE ON [dbo].[spKundenAnschriftRechnung] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundenAnschriftRechnung] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundenAnschriftRechnung] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spKundenAuswahl]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spKundenAuswahl] AS' 
END

GO


ALTER   Procedure [dbo].[spKundenAuswahl]
/*
Liste der Kunden für Combos
*/
As
	select K_ID, isnull(K_NR,'')+' '+isnull(K_Name,'')+' '+isnull(K_Abteilung,'')+' '+isnull(K_AP,'') AS Kunde, K_Nr

	from tkunden 
	where k_aktiv=1
	ORDER BY K_NR, K_Name, K_Abteilung
	return 



GO

GRANT EXECUTE ON [dbo].[spKundenAuswahl] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundenAuswahl] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundenAuswahl] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spKundenAuswahlMitarbeiter]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spKundenAuswahlMitarbeiter] AS' 
END

GO



ALTER proc [dbo].[spKundenAuswahlMitarbeiter]
@R varchar(255)
as

set nocount on

declare @A varchar(2000), @E varchar(8000)

set @R = @R+'%'

DECLARE UC CURSOR FOR
select isnull(k_docidentifier+' ',isnull(k_nr+'  ',''))+isnull(k_name,'') as Anzeige
from tKunden
where k_ID IN 
	(select AP_K_ID from tansprechpartner 
	where ap_zuname like @R group by ap_k_id) 

OPEN UC

SET @E = ''

FETCH NEXT FROM UC
INTO @A

WHILE (@@FETCH_STATUS = 0)
BEGIN
	SET @E = @E + @A + char(13)+char(10)

    FETCH NEXT FROM UC
    INTO @A
END

CLOSE UC

DEALLOCATE UC

select @E as Ergebnis



GO

GRANT EXECUTE ON [dbo].[spKundenAuswahlMitarbeiter] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundenAuswahlMitarbeiter] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundenAuswahlMitarbeiter] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spKundenAuswahlName]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spKundenAuswahlName] AS' 
END

GO


ALTER proc [dbo].[spKundenAuswahlName]

/*

Kunden nach NBame auswählen
© 2009 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

	select K_ID, isnull(K_NR,'')+' '+isnull(K_Name,'')+' '+isnull(K_Abteilung,'')+' '+isnull(K_AP,'') AS Kunde, K_Nr

	from tkunden 
	where k_aktiv=1
	ORDER BY K_Name, K_Abteilung
	return 



GO

GRANT EXECUTE ON [dbo].[spKundenAuswahlName] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundenAuswahlName] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundenAuswahlName] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spKundenAuswahlNeu]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spKundenAuswahlNeu] AS' 
END

GO


ALTER proc [dbo].[spKundenAuswahlNeu]

/*
Auswahl Kunden bei Neuanlage-Auftrag

© 2019 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

	select K_ID, isnull(K_NR,'')+' '+isnull(K_Name,'')+' '+isnull(K_Abteilung,'')+' '+isnull(K_AP,'') AS Kunde, K_Nr

	from tkunden 
	where k_aktiv=1
		and K_DSGVO_Sperre=0
	ORDER BY K_NR, K_Name, K_Abteilung
	return 



GO

GRANT EXECUTE ON [dbo].[spKundenAuswahlNeu] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundenAuswahlNeu] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundenAuswahlNeu] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spKundenCheckAktiv]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spKundenCheckAktiv] AS' 
END

GO


ALTER proc [dbo].[spKundenCheckAktiv]
@ID uniqueidentifier
/*

Prüfe, ob Kunden aktiv und nicht wegen Datenschutz gesperrt ist
Ergebnis:
	0 nicht aktiv
	1 aktiv

© 2018 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

select case when K_dsgvo_sperre=1 then 0
	when K_Aktiv=0 then 0
	else 1 end as Erg
from dbo.tKunden
where K_ID=@ID

-- exec dbo.spKundenCheckAktiv '5C3EEEBD-F1CE-4B2C-BBC9-2BDC1BBE09EA'



GO

GRANT EXECUTE ON [dbo].[spKundenCheckAktiv] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundenCheckAktiv] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundenCheckAktiv] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundenCheckAktiv] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spKundendatenPrüfen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spKundendatenPrüfen] AS' 
END

GO

ALTER Procedure [dbo].[spKundendatenPrüfen]

As

update tkunden set k_r_name = k_name where k_r_name is null
update tkunden set k_r_abteilung = k_abteilung where k_r_abteilung is null
update tkunden set k_r_ap = k_ap where k_r_ap is null
update tkunden set k_r_anredeap = k_anredeap where k_r_anredeap is null
update tkunden set k_r_strasse = k_strasse where k_r_strasse is null
update tkunden set k_r_plz = k_plz where k_r_plz is null
update tkunden set k_r_ort = k_ort where k_r_ort is null
update tkunden set k_r_tel = k_tel where k_r_tel is null
update tkunden set k_r_fax = k_fax where k_r_fax is null
update tkunden set k_r_email = k_email where k_r_email is null
update tkunden set k_r_apvorsatz=k_apvorsatz where k_r_apvorsatz is null
update tkunden set k_r_vorsatz=k_vorsatz where k_r_vorsatz is null

	return

GO

GRANT EXECUTE ON [dbo].[spKundendatenPrüfen] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundendatenPrüfen] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spKundenDsgvoSperre]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spKundenDsgvoSperre] AS' 
END

GO


ALTER proc [dbo].[spKundenDsgvoSperre]
@KID uniqueidentifier
/*
Hat kunde DSGVO-Sperre?

© 2009 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

select K_Dsgvo_Sperre
FROM dbo.tKunden
where K_ID=@KID



GO

GRANT EXECUTE ON [dbo].[spKundenDsgvoSperre] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundenDsgvoSperre] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundenDsgvoSperre] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spKundeneMail]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spKundeneMail] AS' 
END

GO


ALTER proc [dbo].[spKundeneMail]
@ID uniqueidentifier
/*
email für Kunden holen
*/
as

select k_email
from tKunden
where K_ID=@ID



GO

GRANT EXECUTE ON [dbo].[spKundeneMail] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundeneMail] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundeneMail] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spKundenFax]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spKundenFax] AS' 
END

GO


ALTER proc [dbo].[spKundenFax]
@ID uniqueidentifier
/*
Faxnummer für Kunden holen
*/
as

select k_fax
from tKunden
where K_ID=@ID



GO

GRANT EXECUTE ON [dbo].[spKundenFax] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundenFax] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundenFax] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spKundenGruppen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spKundenGruppen] AS' 
END

GO


ALTER proc [dbo].[spKundenGruppen]
as

select k_gruppe
from tKunden with (nolock)
where k_gruppe is not null
group by k_gruppe




GO

GRANT EXECUTE ON [dbo].[spKundenGruppen] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundenGruppen] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundenGruppen] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spKundenHolen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spKundenHolen] AS' 
END

GO

ALTER proc [dbo].[spKundenHolen]
@KID uniqueidentifier
as

select * from dbo.tKunden where K_ID=@KID




GO

GRANT EXECUTE ON [dbo].[spKundenHolen] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundenHolen] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundenHolen] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spKundenListe]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spKundenListe] AS' 
END

GO


ALTER proc [dbo].[spKundenListe]
/*
Kundenliste sortiert für ComboBoxen
*/
as

select *
from tKunden
order by k_name



GO

GRANT EXECUTE ON [dbo].[spKundenListe] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundenListe] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundenListe] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spKundenListeAktiv]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spKundenListeAktiv] AS' 
END

GO


ALTER proc [dbo].[spKundenListeAktiv]
/*
Aktive und nicht mit Datenschutzsperre versehene Kunden

© 20018 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

select *
from tKunden
where K_Aktiv=1 AND
	K_Dsgvo_Sperre=0
order by K_Name, K_Nr




GO

GRANT EXECUTE ON [dbo].[spKundenListeAktiv] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundenListeAktiv] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundenListeAktiv] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundenListeAktiv] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER OFF

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spKundenlisteNichtAktiv]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spKundenlisteNichtAktiv] AS' 
END

GO

ALTER procedure [dbo].[spKundenlisteNichtAktiv]
as


select *
from tKunden
where k_aktiv=0
order by k_name





GO

GRANT EXECUTE ON [dbo].[spKundenlisteNichtAktiv] TO [public] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spKundenMwstRelevant]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spKundenMwstRelevant] AS' 
END

GO


ALTER proc [dbo].[spKundenMwstRelevant]
@KID uniqueidentifier
/*
Ist Kunde eines Auftrags Mwst-releavnt?

© 2009 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted



select K_Mwst
from tKunden
where K_ID=@KID



GO

GRANT EXECUTE ON [dbo].[spKundenMwstRelevant] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundenMwstRelevant] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundenMwstRelevant] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spKundenNameHolen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spKundenNameHolen] AS' 
END

GO


ALTER proc [dbo].[spKundenNameHolen]
@KID uniqueidentifier
as

select isnull(k_nr+' ','')+isnull(k_name,'') as K
from tKunden
where k_id = @KID




GO

GRANT EXECUTE ON [dbo].[spKundenNameHolen] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundenNameHolen] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundenNameHolen] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spKundenRechnungenAnzahlKopien]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spKundenRechnungenAnzahlKopien] AS' 
END

GO


ALTER proc [dbo].[spKundenRechnungenAnzahlKopien]
@KID uniqueidentifier
/*
Anzahl der vom Kunden gewünschten Rechnungskopien ermitteln
*/
as

select isnull(K_AnzahlRechnungen, 1) as K_AnzahlRechnungen
from tKunden
where K_ID=@KID




GO

GRANT EXECUTE ON [dbo].[spKundenRechnungenAnzahlKopien] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundenRechnungenAnzahlKopien] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundenRechnungenAnzahlKopien] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS OFF

GO

SET QUOTED_IDENTIFIER OFF

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spKundenSort]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spKundenSort] AS' 
END

GO




ALTER    PROCEDURE [dbo].[spKundenSort] AS
select * from tkunden with (nolock) 
where k_aktiv=1
order by k_nr, k_name




GO

GRANT EXECUTE ON [dbo].[spKundenSort] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundenSort] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundenSort] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spKundenSuche]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spKundenSuche] AS' 
END

GO


ALTER proc [dbo].[spKundenSuche]
@Search varchar(255)
/*
Suche einen Kunden

© 2019 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

select * from dbo.tkunden where K_Name Like '%'+@Search+'%' OR K_Nr Like '%'+@Search+'%'



GO

GRANT EXECUTE ON [dbo].[spKundenSuche] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundenSuche] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spKundenSuche] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spLeistungen_Delete]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spLeistungen_Delete] AS' 
END

GO


ALTER proc [dbo].[spLeistungen_Delete]
@LID uniqueidentifier
/*
Leistung löschen
*/
as

delete from tLeistungen
where l_id=@LID



GO

GRANT EXECUTE ON [dbo].[spLeistungen_Delete] TO [EÜRechnung] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spLeistungenListe]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spLeistungenListe] AS' 
END

GO

ALTER procedure [dbo].[spLeistungenListe]
as

SELECT tLeistungen.L_ID, tLeistungen.L_Name, tLeistungen.L_Einheit, tLeistungen.L_MwSTSatz, 
	tLeistungen.L_Netto, tLeistungen.L_KID 
FROM dbo.tLeistungen 
ORDER BY tLeistungen.L_Name




GO

GRANT EXECUTE ON [dbo].[spLeistungenListe] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spLeistungenListe] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spLeistungenListe1]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spLeistungenListe1] AS' 
END

GO

ALTER procedure [dbo].[spLeistungenListe1]
as

select * 
from dbo.tLeistungen 
order by l_name





GO

GRANT EXECUTE ON [dbo].[spLeistungenListe1] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spLeistungenListe1] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spMAIL_New]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spMAIL_New] AS' 
END

GO

ALTER     procedure [dbo].[spMAIL_New]
@TO varchar(4000), @Subject varchar(255), @Msg varchar(max), @Q varchar(1000)=null, @Delimiter varchar(5)=null, @NoHeader bit=0, @Attachments nvarchar(max)=null
as

declare @H varchar(5), @LogoPath varchar(900), @SignatureTemplate varchar(255)


	select @LogoPath = cast([value] as varchar(900)) from dbo.settings where skey='MailLogoBodoWebMailer'
	select @SignatureTemplate = cast([value] as varchar(900)) from dbo.settings where skey='MailSignatureBodoWebMailer'


	insert into BodoWebMailer.dbo.tMail(M_From, M_To, M_Subject, M_Body, M_LogoPath, M_SignatureTemplate, M_Attachments, M_Archive)
	select 'NoReply@bodoconsult.de', @To, @Subject, @Msg, @LogoPath, @SignatureTemplate, @Attachments, 0



GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spMenu]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spMenu] AS' 
END

GO


ALTER     procedure [dbo].[spMenu]
as

declare @U varchar(255)

set @U = user_name()

--exec dbo.spMenuUpdateUser

select ms.*, m.M_sort
from t_menustructure ms with (nolock) inner join t_menu m with (nolock)
	on ms.ms_id=m.M_id
where M_user=@U
--where M_user='master'
order by M_sort









GO

GRANT EXECUTE ON [dbo].[spMenu] TO [public] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spMenu_GetKeyValues]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spMenu_GetKeyValues] AS' 
END

GO


ALTER proc [dbo].[spMenu_GetKeyValues]
@MS_ID int
/*
Werte für 
*/
as

select isnull(ms_form,'')+'//'+isnull(cast(ms_modus as varchar(25)),'')
		+'//'+isnull(ms_datasheet,'')+'//'+isnull(cast(ms_formmodus as varchar(25)),'')+'//'+isnull(cast(ms_start as varchar(25)),'')
		+'//'+isnull(ms_function,'')
		+'//'+isnull(cast(ms_description as varchar(25)),'')+'//'+isnull(isnull(ms_title,ms_buttontext),'')
as Tag
from t_menustructure
where ms_id=@MS_ID




GO

GRANT EXECUTE ON [dbo].[spMenu_GetKeyValues] TO [public] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spMenu_Ribbons]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spMenu_Ribbons] AS' 
END

GO


ALTER proc [dbo].[spMenu_Ribbons]
/*
Ribbons laden
*/
as


select rib_name, rib_xml
from t_menuribbons
--where rib_name in ('Bodoconsult')




GO

GRANT EXECUTE ON [dbo].[spMenu_Ribbons] TO [public] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spMenu_UserRibbon]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spMenu_UserRibbon] AS' 
END

GO


ALTER proc [dbo].[spMenu_UserRibbon]
/*
Ribbon-XML für Menü holen
*/
as

declare @U varchar(255)

set @u = user_name()

select mu_ribbonxml
from t_menuuser
where mu_user=@U





GO

GRANT EXECUTE ON [dbo].[spMenu_UserRibbon] TO [public] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spMenuCheck]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spMenuCheck] AS' 
END

GO


ALTER  procedure [dbo].[spMenuCheck]
as





GO

GRANT EXECUTE ON [dbo].[spMenuCheck] TO [public] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spMenuColors]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spMenuColors] AS' 
END

GO


ALTER procedure [dbo].[spMenuColors]
as


declare @U varchar(255)

set @U = user_name()

select *
from t_menuuser
where mu_user=@U





GO

GRANT EXECUTE ON [dbo].[spMenuColors] TO [public] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spMenuColorsUpdate]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spMenuColorsUpdate] AS' 
END

GO



ALTER procedure [dbo].[spMenuColorsUpdate]
@C1 int, @C2 int, @C3 int, @C4 int, @C5 int, @C6 int, @C7 int
as

declare @U varchar(255)

set @U = user_name()

update t_menuuser set mu_color10=@C1,
			mu_color11=@C2,
			mu_color20=@C3,
			mu_color21=@C4,
			mu_color30=@C5,
			mu_color31=@C6,
			MU_Color12 =@C7
where mu_user=@U



GO

GRANT EXECUTE ON [dbo].[spMenuColorsUpdate] TO [public] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spMenuFavorites]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spMenuFavorites] AS' 
END

GO


ALTER procedure [dbo].[spMenuFavorites]
as

declare @U varchar(255)

set @U = user_name()

select ms.* from t_menufavorites mf with (noLock) 
	inner join t_menustructure ms with (noLock)
	on mf.mf_ms_id=ms.ms_id
where mf_user= @U
order by ms_id




GO

GRANT EXECUTE ON [dbo].[spMenuFavorites] TO [public] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spMenuFavoritesAdd]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spMenuFavoritesAdd] AS' 
END

GO




ALTER procedure [dbo].[spMenuFavoritesAdd]
@ID int
as

insert into t_menufavorites(mf_ms_id)
select @ID
where not exists (select * from t_menufavorites m where m.mf_user=user_name() and m.mf_ms_id=@ID)






GO

GRANT EXECUTE ON [dbo].[spMenuFavoritesAdd] TO [public] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spMenuFavoritesDelete]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spMenuFavoritesDelete] AS' 
END

GO





ALTER procedure [dbo].[spMenuFavoritesDelete]
@ID int
as

delete from t_menufavorites where mf_user=user_name() and mf_ms_id=@ID






GO

GRANT EXECUTE ON [dbo].[spMenuFavoritesDelete] TO [public] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spMenuProzent]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spMenuProzent] AS' 
END

GO




ALTER  procedure [dbo].[spMenuProzent]
as

declare @U varchar(255)

set @U = user_name()

select mu_prozent from t_menuuser where mu_user=@U




GO

GRANT EXECUTE ON [dbo].[spMenuProzent] TO [public] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spMenuProzentUpdate]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spMenuProzentUpdate] AS' 
END

GO


ALTER procedure [dbo].[spMenuProzentUpdate]
@P float
as

declare @U varchar(255)

set @U = user_name()

if not exists (select * from t_menuuser where mu_user=@U)
insert into t_menuuser(mu_user, mu_prozent) select @U, @P
else
update t_menuuser set mu_prozent=@P where mu_user=@U





GO

GRANT EXECUTE ON [dbo].[spMenuProzentUpdate] TO [public] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spMenuStructure]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spMenuStructure] AS' 
END

GO



ALTER PROCEDURE [dbo].[spMenuStructure]
(@ID int)
AS SELECT     *
FROM         dbo.t_MenuStructure
WHERE     (MS_Active = 1) AND (MS_RelatedToMenuID = @ID)
	and (ms_user is null OR (is_member('db_owner')=1 OR ms_user LIKE '%{'+user_name()+'}%'))
ORDER BY MS_SortID





GO

GRANT EXECUTE ON [dbo].[spMenuStructure] TO [public] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spMenuUpdate]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spMenuUpdate] AS' 
END

GO



ALTER   procedure [dbo].[spMenuUpdate]

as

delete from t_menu
update t_menuuser set mu_ribbonxml=null


select cast(ms_id as int) as MS_ID, dbo.FormatNum(ms_sortid,3,0) as Sort
into #t
from t_menustructure 
where MS_RelatedToMenuID=0 and ms_active=1 
order by ms_sortid

declare @i tinyint

set @I = 2

while @I<10
begin
	insert into #t (ms_id, Sort)
	select m.ms_id, #t.sort+dbo.FormatNum(ms_sortid,3,0) as Sort
	from t_menustructure m inner join #t 
		on m.MS_RelatedToMenuID=#t.ms_id
		and len(#t.sort)=3*(@i-1)
	where ms_active=1
	order by ms_sortid

	set @I = @I + 1
end

insert into t_menu(M_id, M_sort, M_user)
select ms_id, sort, 'master'
from #t





GO

GRANT EXECUTE ON [dbo].[spMenuUpdate] TO [public] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spMenuUpdateAllUsers]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spMenuUpdateAllUsers] AS' 
END

GO


ALTER proc [dbo].[spMenuUpdateAllUsers]

/*
Menü für alle Benutzer updaten

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try

update t_menuuser set mu_ribbonxml=null

exec spMenuUpdate

declare @U varchar(255)

DECLARE UC CURSOR LOCAL READ_ONLY FOR
select mu_user
from t_menuuser
where isnull(mu_ribbonxml,'')=''

OPEN UC

FETCH NEXT FROM UC
INTO @U

WHILE (@@FETCH_STATUS = 0)
BEGIN
	exec [spMenuUpdateUser] @U

    FETCH NEXT FROM UC
    INTO @U
END

CLOSE UC

DEALLOCATE UC


--	

--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
--end catch





GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spMenuUpdateUser]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spMenuUpdateUser] AS' 
END

GO



ALTER proc [dbo].[spMenuUpdateUser]
@U varchar(255) = null
as

set nocount on

-- Für jeden Benutzer ausführen:  ermöglicht Einstellung benutzerspezifischer Werte
declare @SQL nvarchar(2000)
declare @MS_ID int, @ms_buttontext varchar(255), @Ende varchar(255),
	 @MS_Title varchar(255), @MS_Description varchar(2000), @Ebene int, @S varchar(255)
declare @Max int, @I int, @XML varchar(255), @T varchar(max), @ID int, @ET varchar(255)

select @SQL=cast([value] as nvarchar(2000)) from settings with (noLock) where skey='StartSQL'
if @SQL is not null exec sp_ExecuteSQL @SQL

if @U is null set @U = user_name()



-- Favoriten
insert into t_menufavorites(mf_user, mf_ms_id)
select @U, ms_id
from t_menustructure
where not exists (select * from t_menufavorites
	where mf_user=@U and mf_ms_id=ms_id)
	and ms_favorite=1

-- Farbeinstellungen voreinstellen
if not exists (select * from t_menuuser where mu_user=@U)
insert into t_menuuser(mu_user, mu_color10, mu_color11, mu_color20, mu_color21, mu_color30, mu_color31 ) 
select @U, 14270637, 0, 10319446,16777215,10319446, 16777215


if not exists (select * from dbo.t_menu with (noLock) where M_user=@U)
begin

	select ms.ms_ID, m.M_sort, ms_relatedtomenuid
	INTO #t
	from t_menustructure ms with (noLock) inner join t_menu m with (noLock)
		on ms.ms_id=m.M_id
	where (ms_user is null or ms_user LIKE '%{'+@U+'}%' OR is_member('db_owner')=1) and m.M_user='Master'
	
	
	insert into #t(ms_id, M_sort, ms_relatedtomenuid)
	select ms.ms_ID, m.M_sort, ms_relatedtomenuid
	from t_menustructure ms with (noLock) inner join t_menu m with (noLock)
		on ms.ms_id=m.M_id inner join (select '%{'+name+'}%' as UG from sysusers with (noLock) where is_member(name)=1) as ug
		on ms.ms_user like ug.ug
	where not exists (select * from #t where #t.ms_id=ms.ms_id) and m.M_user='Master'
	

	set @I = 1
	
	while @I<10
	begin
	
		--select *  from #t where #t.ms_relatedtomenuid<>0 and   not exists (select * from #t t1 where t1.ms_id=#t.ms_relatedtomenuid)
		delete from #t where #t.ms_relatedtomenuid<>0 and   not exists (select * from #t t1 where t1.ms_id=#t.ms_relatedtomenuid)
		if @@rowcount=0 set @I=10 else set @I = @I + 1
	end
	
	insert into dbo.t_menu(M_id, M_sort, M_user)
	select ms_id, min(M_sort), @U
	from #t
	group by ms_id

end
--

-- Break here if there is nothing to do
if not exists (select * from t_menuuser where mu_user=@U and mu_ribbonxml is null) return


						--varchar(8000)

	

--exec dbo.spMenuUpdateUser
set @T = ''


CREATE TABLE #x(
	[ms_id] [int] NOT NULL,
	[ms_buttontext] [varchar](255) NULL,
	[MS_Title] [varchar](255) NULL,
	[MS_Description] [varchar](255) NULL,
	[Ebene] [int] NULL,
	[XMLTag] [varchar](255) NULL,
	[EndTag] [varchar](255) NULL,
	[SepTag] [varchar](255) NULL,
	[ID] [int] identity(1,1) NOT NULL,
	[Favorite] bit NOT NULL default 0
) ON [PRIMARY]

/*

select top 0 ms_id, ms_buttontext, isnull(ms_title, ms_buttontext) as MS_Title, isnull(ms_description, ms_buttontext) as MS_Description
	, len(m_sort)/3 as Ebene, cast(null as varchar(255)) as XMLTag, cast(null as varchar(255)) as EndTag, cast(null as varchar(255)) as SepTag,
	cast(null as int) as ID
into test
from t_menustructure ms with (nolock) inner join t_menu m with (nolock)
	on ms.ms_id=m.M_id
where M_user=@U and ms_active=1
--where M_user='master'
order by M_sort
*/



--alter table #x alter column ID int identity(1,1) not null

insert into #x(ms_id, ms_buttontext, ms_title, ms_description, ebene)

select '99990', 'Start', 'Start', null, 1
union
select '99991', 'TNR', 'TNR', 'Go to TNR',  2
union
select '99992', 'Add Favorites', 'Add Favorites', 'Add TNR to Favorites',  2
union
select '99993', 'Delete Favorites', 'Favoriten löschen', 'Drop TNR from Favorites',  2
union
select '99994', 'Favorites', 'Favorites', 'Own Favorites',  2


insert into #x(ms_id, ms_buttontext, ms_title, ms_description, ebene, Favorite)
select ms_id, ms_buttontext, isnull(ms_title, ms_buttontext) as MS_Title, 
	isnull(ms_description, ms_buttontext) as MS_Description
	, len(m_sort)/3 as Ebene, cast(isnull(f.MF_MS_ID,0) as bit)
from t_menustructure ms with (nolock) inner join t_menu m with (nolock)
	on ms.ms_id=m.M_id LEFT JOIN t_MenuFavorites f
	ON f.MF_User = @U
		AND ms.ms_id=f.MF_MS_ID
where M_user=@U 
	and ms_active=1
--where M_user='master'
order by M_sort 


insert into #x(ms_id, ms_buttontext, ms_title, ms_description, ebene)
select '99995', 'Extras', 'Extras', null, 1
union
select '99996', 'Farbeinstellungen', 'Farbeinstellungen', 'Farben für Programm vorgeben',  2
--union
--select '99997', 'Datenbankverbindung aktualisieren', 'Datenbankverbindung aktualisieren', 'Nur für Entwickler wichtig',  2
union
select '99998', 'About...', 'About...', null,  2

select @Max=max(ebene) from #x

update #x set xmltag='tab'
where ebene=1

set @I = 2
while @I <= @Max
begin



	update #x set xmltag='menu'
	where ebene=@I and exists (select * from #x as x1 where #x.id=x1.id+1 and #x.ebene>x1.ebene)
					and exists (select * from #x as x2 where #x.id=x2.id-1 and #x.ebene<x2.ebene)

						
	update #x set xmltag='button'
	where ebene=@I and exists (select * from #x as x1 where #x.id=x1.id+1 and #x.ebene=x1.ebene)

	update #x set xmltag='button'
	where ebene=@I and exists (select * from #x as x1 where #x.id=x1.id+1 
		and #x.ebene>x1.ebene) and exists (select * from #x as x1 where #x.id=x1.id-1 
		and #x.ebene=x1.ebene)
		
	update #x set xmltag='menu'
	where ebene=@I and exists (select * from #x as x1 where #x.id=x1.id+1 and #x.ebene<x1.ebene)
					and exists (select * from #x as x2 where #x.id=x2.id-1 and #x.ebene<x2.ebene)

	update #x set xmltag='button'
	where ebene=@I and exists (select * from #x as x1 where #x.id=x1.id+1 and #x.ebene>x1.ebene and x1.xmltag IN ('button'))


	set @I = @I + 1
end

update #x set xmltag='button' where xmltag is null

select @Max=max(ID) from #x


--select * from #x
--return


DECLARE UC CURSOR FOR
SELECT ID, Ebene, xmltag
from #x
where xmltag IN ('tab', 'menu')
order by id


OPEN UC

FETCH NEXT FROM UC
INTO @I, @Ebene, @S

WHILE (@@FETCH_STATUS = 0)
BEGIN
	set @ID = null

	if @S='tab' select @ID=min(ID) from #x where ID>@I and xmltag in ('tab')
	if @S='menu' select @ID=min(ID) from #x where ID>@I and xmltag in ('tab', 'menu') and ebene<=@Ebene
	
--		if @I = 12
--		begin
--			select @ID
--
--		end		


	if @ID is null
	begin
		if @S = 'tab'
			set @Ende= '</group></tab>'+isnull(@Ende,'')
		else
			set @Ende= '</'+@S+'>'+isnull(@Ende,'')
	end
	else	
	begin
		if @S = 'tab'
			--update #x set endtag='</menu></'+@S+'>'+isnull(endtag,'') where ID=@ID
			update #x set endtag='</group></tab>'+isnull(endtag,'') where ID=@ID
		else
			update #x set endtag='</'+@S+'>'+isnull(endtag,'') where ID=@ID
	end

	FETCH NEXT FROM UC
	INTO @I, @Ebene, @S
END

CLOSE UC

DEALLOCATE UC

update #x set septag='<separator id="SEP'+cast(id as varchar(20))+'"/>'
where ebene=2 and endtag like '%</menu>'


set @T = @T + '<customUI xmlns="http://schemas.microsoft.com/office/2006/01/customui" onLoad="OnRibbonLoadMenu" loadImage="LoadImages">
<commands>
	<command idMso="Help" enabled="false"/>
	<command idMso="WindowClose" enabled="true"/>
	<command idMso="WindowRestore" enabled="false"/>
	<command idMso="WindowMinimize" enabled="false"/>
</commands>
	<ribbon startFromScratch="true">
	<qat>
	<documentControls>
		<button id="WinClose1" imageMso="PrintPreviewClose" label="Schlie&#223;en" tag="RibbonName:=;inMenu:=;CustomPicture:=;CustomPicturePath:=" enabled="true" visible="true" onAction="WinClose"/>
		<button id="Windows1" imageMso="WindowSwitchWindowsMenuExcel" label="Zu anderen Fenstern wechseln" tag="RibbonName:=;inMenu:=;CustomPicture:=;CustomPicturePath:="  visible="true" onAction="WinChange"/>
	<button id="ServerConnection1" imageMso="ServerConnection" label="Server" tag="RibbonName:=;inMenu:=;CustomPicture:=;CustomPicturePath:=" enabled="true" visible="true" onAction="CheckConnection"/>
        <button idMso="PrintDialogAccess" label="Drucken" tag="RibbonName:=;inMenu:=;CustomPicture:=;CustomPicturePath:="  visible="true" />
        <button idMso="PublishToPdfOrEdoc" label="Veröffentlichen als PDF oder XPS" tag="RibbonName:=;inMenu:=;CustomPicture:=;CustomPicturePath:=" visible="true" enabled="true"/>
        <button idMso="ExportExcel" label="Export Excel" tag="RibbonName:=;inMenu:=;CustomPicture:=;CustomPicturePath:=" visible="true" />
        <button idMso="ExportWord" label="Export Word" tag="RibbonName:=;inMenu:=;CustomPicture:=;CustomPicturePath:=" visible="true" />
        <button idMso="Copy" label="Kopieren" tag="RibbonName:=;inMenu:=;CustomPicture:=;CustomPicturePath:=" visible="true" />
        <button idMso="Cut" label="Ausschneiden" tag="RibbonName:=;inMenu:=;CustomPicture:=;CustomPicturePath:=" visible="true" />
        <button idMso="Paste" label="Einfügen" tag="RibbonName:=;inMenu:=;CustomPicture:=;CustomPicturePath:=" visible="true" />

	</documentControls>
	</qat>
	<tabs>'

DECLARE UC CURSOR FOR
select ms_id, ms_buttontext, ms_title, ms_description, xmltag, endtag, septag
from #x
--where M_user='master'
order by ID 


OPEN UC

set @I = 0

FETCH NEXT FROM UC
INTO @ms_id, @ms_buttontext, @ms_title, @ms_description, @XML, @S, @ET


WHILE (@@FETCH_STATUS = 0)
BEGIN

	set @T = @T 
			
		+ isnull(char(13)+char(10)+@S,'')
		+isnull(char(13)+char(10)+@ET,'')
		+char(13)+char(10)

	if @MS_ID = '99991'
	begin
		SET @T = @T + '<editBox id="TNR'+cast(@MS_ID as varchar(20))+'" label="'+@MS_Buttontext+'" getVisible ="GetVisible" onChange="CallTNR" maxLength="15" sizeString="aaaaaaaaaaaaaa"/>'			
	end
	else
	begin
		if @MS_ID = '99994'
		begin

			-- getItemCount="FavoritenCount" getItemID="FavoritenID" getItemLabel="FavoritenLabel" onAction="Favoriten"
			SET @T = @T + '<gallery id="TNR'+cast(@MS_ID as varchar(20))+'" label="'+@MS_Buttontext+'" getVisible ="GetVisible" >'+char(13)+char(10)
			
			declare @F nvarchar(max)

			set @F=''

			--select *
			--from #x
			--where Favorite=1
			--order by MS_ID

			select @F = @F + '	<button id="FAV'+cast(MS_ID as varchar(20))+'" label="'+MS_Buttontext+' TNR'+cast(MS_ID as varchar(20))+'" getVisible ="GetVisible" onAction="CallMenu"/>'+char(13)+char(10)
			from #x
			where Favorite=1
			order by MS_ID

			--print @F

			set @T = @T + @F
			
			set @T = @T + '</gallery>'+char(13)+char(10)			
		end
		else
		begin	
			if @XML = 'tab'  set @T = @T + '<tab id="TNR'+cast(@MS_ID as varchar(20))+'" label="'+@MS_Buttontext+'" getVisible ="GetVisible">'+char(13)+char(10)+ '<group id="MEN'+cast(@MS_ID as varchar(20))+'" label="'+@MS_Buttontext+'" getVisible ="GetVisible">'
			if @XML = 'menu'  set @T = @T + '<menu id="TNR'+cast(@MS_ID as varchar(20))+'" label="'+@MS_Buttontext+'" getVisible ="GetVisible">'
			if @XML = 'button'  set @T = @T + 
					'<button id="TNR'+cast(@MS_ID as varchar(20))+'" label="'+@MS_Buttontext+case when @MS_ID>99990 then '' else ' TNR'+cast(@MS_ID as varchar(20)) end+'" getVisible ="GetVisible" onAction="CallMenu"/>'			
		end
	end

	set @I = @I + 1

	FETCH NEXT FROM UC
	INTO @ms_id, @ms_buttontext, @ms_title, @ms_description, @XML, @S, @ET
END

CLOSE UC

DEALLOCATE UC



set @T = @T + isnull(@Ende,'') +'
	</tabs>
	</ribbon>
</customUI>'

set @T = replace(replace(replace(replace(replace(replace(replace(@T, 'ä', '&#228;'), 'Ä', '&#196;'), 'ö', '&#246;'), 'Ö','&#214;'), 'ü', '&#252;'), 'Ü', '&#220;'), char(63), '&#223;')


update t_menuuser 
set MU_RibbonXML=@T
where mu_user=@U

print @T




--GO
--update t_menuuser set mu_ribbonxml=null where mu_user=user_name()
--EXEC [dbo].[spMenuUpdateUser]



GO

GRANT EXECUTE ON [dbo].[spMenuUpdateUser] TO [public] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spMitarbeiter_Dsgvo_ListeSperren]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spMitarbeiter_Dsgvo_ListeSperren] AS' 
END

GO


ALTER proc [dbo].[spMitarbeiter_Dsgvo_ListeSperren]
/*
Liste der DSGVO-Sperren für Mitarbeiter setzen

© 2018 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

select MA_Name,
	MA_Vorname,
	MA_PLZ,
	MA_Ort,
	MA_Mobil
from tMitarbeiter
where  MA_Dsgvo_Sperre=1
order by MA_Name, Ma_Vorname


--exec dbo.spMitarbeiter_Dsgvo_ListeSperren 




GO

GRANT EXECUTE ON [dbo].[spMitarbeiter_Dsgvo_ListeSperren] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spMitarbeiter_Dsgvo_ListeSperren] TO [EÜRechnung] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spMitarbeiter_Dsgvo_Sperre]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spMitarbeiter_Dsgvo_Sperre] AS' 
END

GO


ALTER proc [dbo].[spMitarbeiter_Dsgvo_Sperre]
@MA_ID uniqueidentifier
/*
DSGVO-Sperre für Mitarbeiter setzen

© 2018 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

update tMitarbeiter
set MA_Dsgvo_Sperre=case when MA_Dsgvo_Sperre=0 then 1 else 0 end
where MA_ID=@MA_ID


--exec dbo.spMitarbeiter_Dsgvo_Sperre '66F0DA7F-89B5-49D0-B89B-3A932F186AF1'
--select * from dbo.tMitarbeiter where MA_ID='66F0DA7F-89B5-49D0-B89B-3A932F186AF1'



GO

GRANT EXECUTE ON [dbo].[spMitarbeiter_Dsgvo_Sperre] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spMitarbeiter_Dsgvo_Sperre] TO [EÜRechnung] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spMitarbeiter_Ersetzen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spMitarbeiter_Ersetzen] AS' 
END

GO


ALTER proc [dbo].[spMitarbeiter_Ersetzen]
@Alt uniqueidentifier, @Neu uniqueidentifier
/*


© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


--set nocount on
set transaction isolation level read uncommitted

begin try

	update tauftrag
	set A_MA_ID=@Neu
	where A_MA_ID=@Alt

	update tauftrag
	set A_R_MA_ID=@Neu
	where A_R_MA_ID=@Alt

	update tauftrag
	set A_V_MA_ID=@Neu
	where A_V_MA_ID=@Alt

	update tAuftragMitarbeiter
	set AM_MA_ID=@Neu
	where AM_MA_ID=@Alt

	delete from tMitarbeiter where MA_ID=@Alt

end try
begin catch
	declare @Mail varchar(255), @MailMsg varchar(max)

	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
	print @MailMsg
	
	--exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
end catch



GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spMitarbeiterCheckAktiv]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spMitarbeiterCheckAktiv] AS' 
END

GO


ALTER proc [dbo].[spMitarbeiterCheckAktiv]
@ID uniqueidentifier
/*

Prüfe, ob Mitarbeiter aktiv und nicht wegen Datenschutz gesperrt ist
Ergebnis:
	0 nicht aktiv
	1 aktiv

© 2018 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

select case when MA_dsgvo_sperre=1 then 0
	when MA_Aktiv=0 then 0
	else 1 end as Erg
from dbo.tMitarbeiter
where MA_ID=@ID

-- exec dbo.spMitarbeiterCheckAktiv '66F0DA7F-89B5-49D0-B89B-3A932F186AF1'



GO

GRANT EXECUTE ON [dbo].[spMitarbeiterCheckAktiv] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spMitarbeiterCheckAktiv] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spMitarbeiterCheckAktiv] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spMitarbeiterCheckAktiv] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spMitarbeiterListe]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spMitarbeiterListe] AS' 
END

GO

ALTER procedure [dbo].[spMitarbeiterListe]
as

SELECT tMitarbeiter.MA_ID, isnull([ma_name],'') + ', ' + isnull([ma_vorname],'') AS MA 
FROM dbo.tMitarbeiter 
ORDER BY tMitarbeiter.MA_Name, tMitarbeiter.MA_Vorname




GO

GRANT EXECUTE ON [dbo].[spMitarbeiterListe] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spMitarbeiterListe] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spMitarbeiterListe] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spMitarbeiterListe1]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spMitarbeiterListe1] AS' 
END

GO


ALTER proc [dbo].[spMitarbeiterListe1]
/*
Mitarbeiterliste für Komobis mit Bezug auf NT-Account
*/
as

SELECT tMitarbeiter.MA_UserNT, isnull([ma_name],'') + ', ' + isnull([ma_vorname],'') AS MA 
FROM dbo.tMitarbeiter 
ORDER BY tMitarbeiter.MA_Name, tMitarbeiter.MA_Vorname



GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER OFF

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spMitarbeiterListe2]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spMitarbeiterListe2] AS' 
END

GO


ALTER proc [dbo].[spMitarbeiterListe2]
/*
Mitarbeiterliste für Anzeige in Formular

© 2010 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

select *
from tmitarbeiter
order by ma_name, ma_vorname



GO

GRANT EXECUTE ON [dbo].[spMitarbeiterListe2] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spMitarbeiterListe2] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spMitarbeiterListe2] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spMitarbeiterListeAktiv]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spMitarbeiterListeAktiv] AS' 
END

GO


ALTER proc [dbo].[spMitarbeiterListeAktiv]
/*
Aktive und nicht mit Datenschutzsperre versehene Mitarbeiter

© 20018 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

select MA_ID,
	MA_Name+isnull(' '+MA_Vorname,'')
from tMitarbeiter
where MA_Aktiv=1 AND
	MA_Dsgvo_Sperre=0
order by MA_Name, MA_Vorname




GO

GRANT EXECUTE ON [dbo].[spMitarbeiterListeAktiv] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spMitarbeiterListeAktiv] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spMitarbeiterListeAktiv] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spMitarbeiterListeAktiv] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER OFF

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spMitarbeiterVerantwortlichListe]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spMitarbeiterVerantwortlichListe] AS' 
END

GO


ALTER proc [dbo].[spMitarbeiterVerantwortlichListe]

/*
Verantwortliche MA für Combos

© 2010 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

SELECT tMitarbeiter.MA_ID, isnull([ma_name],'') + ', ' + isnull([ma_vorname],'') AS MA 
FROM dbo.tMitarbeiter 
where MA_Verantwortlich=1
ORDER BY tMitarbeiter.MA_Name, tMitarbeiter.MA_Vorname



GO

GRANT EXECUTE ON [dbo].[spMitarbeiterVerantwortlichListe] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spMitarbeiterVerantwortlichListe] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spMitarbeiterVerantwortlichListe] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spNeueAuftragsNr]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spNeueAuftragsNr] AS' 
END

GO


ALTER  procedure [dbo].[spNeueAuftragsNr]

@KID uniqueidentifier

as

set nocount on
set transaction isolation level read uncommitted

declare @Modus char(1), @Max int, @Kurz varchar(255)

select @Modus= cast([Value] as char(1)) from settings where sKey='NumberSystemAuftrag'


if @Modus='0'
begin
	select @Max=max(A_Nr) from tauftrag

end

if @Modus='1'
begin
	select @Max=max(A_Nr) from tauftrag where a_k_id=@KID

end


if @Modus='2'
begin
	select @Kurz=K_NR from tKunden where K_ID=@KID
	select @Max=max(A_Nr) from tauftrag where exists (select k_id from tKunden where K_NR=@Kurz and a_k_id=k_id)
end

set @Max=isnull(@Max,0)+1

select @Max



GO

GRANT EXECUTE ON [dbo].[spNeueAuftragsNr] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spNeueAuftragsNr] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spNeueRechnung]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spNeueRechnung] AS' 
END

GO


ALTER       Procedure [dbo].[spNeueRechnung]
@Datum datetime, @KID uniqueidentifier, @Adresse text, @RNR int, @AID uniqueidentifier
/*
Rechnung erstellen
*/
As

set nocount on

declare @ID uniqueidentifier, @RNrText varchar(255), @A varchar(255), @RD datetime, @T char(1), @IZ char(1), @KNR varchar(20), @KV varchar(50), @MWST bit, @LNR varchar(50), @APAnzeige char(1), @DBNr varchar(50), @UstID varchar(20), @Sprache char(1), @ZZ smallint

select @KNR=K_nr, @KV=K_R_vermerk, @Mwst=K_MWST, 
	@LNR=K_lieferantennummer, @DBNr=K_DebitorenNr,
	@UstID=K_UstID, @Sprache=K_RechnungSprache , @ZZ=K_Zahlungsziel, @T=K_TypZeitraum
from tkunden 
where k_ID=@KID

select @A=isnull(cast([value] as varchar(255)),'') from settings where skey='Auftragskennung'
if isnull(@T,'')='' select @T=isnull(cast([value] as char(1)),'') from settings where skey='TypZeitraum'
select @IZ=isnull(cast([value] as char(1)),'') from settings where skey='TypIhrZeichen'
select @APAnzeige=isnull(cast([value] as char(1)),'') from settings where skey='ReAPAnzeigen'

SET @ID=newid()

/*
if exists (select * from dbo.sysobjects where id = object_id(N'[tmp]') 
	and OBJECTPROPERTY(id, N'IsUserTable') = 1)
drop table [tmp]
*/

--select @RNrText=k_nr from tKunden where k_id=@KID

set @RNrText = isnull(@RNrText+' ','')+cast(@RNr as varchar(255))

-- Bestimmte letztes Rechnungsdatum für Auftrag
select @RD=dateadd(dd, 1, max(r_datum) )
from tRechnungspositionen rp inner join trechnung r
	on rp.rp_r_id=r.r_id
where rp_a_id=@AID


--Rechnungskopf
IF (SELECT count(*) FROm tAbrechnung WHERE AB_A_ID=@AID and 
	not exists  (select rp_ab_id from tRechnungspositionen where rp_ab_id=ab_id))<>0 
INSERT INTO tRechnung(R_ID, R_Datum, R_K_ID, R_K_Adresse, R_Nr, R_NrText, R_Freihand, R_Knr, R_Vermerk, R_Lieferantennummer, R_DebitorenNr, R_UstID, R_RechnungSprache, R_Zahlungsziel) 
SELECT @ID, @Datum, @KID, @Adresse, @RNR, @RNrText, 0, @KNR, @KV, @LNR, @DBNr, @UstID, @Sprache, @ZZ

INSERT INTO tRechnungspositionen ( RP_R_ID, RP_Leistung, RP_MwST, RP_Netto, RP_Menge, RP_Bemerkung, RP_Einheit, RP_Auftragstitel, RP_A_ID, RP_AB_ID, RP_KID )
SELECT @ID, tAbrechnung.AB_Leistung
	, case @MWST when 0 then 0 else isnull(tAbrechnung.AB_MwST,0) end, tAbrechnung.AB_Netto, tAbrechnung.AB_Menge, tAbrechnung.AB_Bemerkung, 
	tAbrechnung.AB_Einheit, isnull([a_titel],'')+
	CASE @APAnzeige WHEN '1' THEN
		char(13)+char(10)+
		ISNULL(AP_Referenz, rtrim(isnull(dbo.tAnsprechpartner.ap_anrede+' ','')+isnull(dbo.tAnsprechpartner.ap_titel+' ','')+isnull(dbo.tAnsprechpartner.ap_zuname,'')))
		else '' end
		+'. Unser Zeichen: '+isnull(k_nr,'')+cast(A_NR as varchar(25))+@A
		+case @IZ when 2 then '' else 
		case isnull(A_Aktenzeichen,'') when '' then '' else '. Ihr Zeichen: '+A_Aktenzeichen end  end+		
			case isnull(A_Bestellnummer,'') when '' then '' else char(13)+char(10)+'Best-Nr.: '+A_Bestellnummer end+	
	char(13)+char(10)+'Bearbeitungszeitraum: '+
		case @T 
		when '2' then convert(varchar, isnull(@RD,A_Datum), 104)+'-'+convert(varchar, isnull(A_ErledigtAm, @Datum), 104) 
		when '3' then cast(month(@Datum) as varchar(20))+'/'+cast(year(@Datum) as varchar(20))
		else convert(varchar, isnull(@RD,A_Datum), 104)+'-'+convert(varchar, @Datum, 104) end AS ATitel, @AID,  tAbrechnung.AB_ID , tAbrechnung.AB_KID
FROM dbo.tAbrechnung INNER JOIN
    dbo.tAuftrag ON 
    dbo.tAbrechnung.AB_A_ID = dbo.tAuftrag.A_ID INNER JOIN
    dbo.tKunden ON 
    dbo.tAuftrag.A_K_ID = dbo.tKunden.K_ID LEFT OUTER JOIN
    dbo.tAnsprechpartner ON 
    dbo.tAuftrag.A_AP_ID = dbo.tAnsprechpartner.AP_ID
WHERE tAuftrag.A_ID=@AID
	and NOT EXISTS (select rp_ab_id from tRechnungspositionen where rp_ab_id=dbo.tAbrechnung.ab_id)
ORDER BY AB_TimeStamp

if (select count(*) from tRechnungspositionen where rp_r_id=@ID)=0 set @ID=NULL

update tAbrechnung set AB_R_ID=rp.rp_r_id
from tAbrechnung, (select RP_AB_ID, RP_R_ID 
from tRechnungspositionen) as rp
where rp.rp_ab_ID=tAbrechnung.AB_ID
	and tAbrechnung.AB_R_ID is null

SELECT @ID as R_ID, @AID as A_ID 



GO

GRANT EXECUTE ON [dbo].[spNeueRechnung] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spNeueRechnung] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spNeueRechnungFreihand]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spNeueRechnungFreihand] AS' 
END

GO


ALTER  Procedure [dbo].[spNeueRechnungFreihand]
@Datum datetime, @KID uniqueidentifier, @Adresse text, @RNR int, @Typ char(1)
As

set nocount on

declare @ID uniqueidentifier, @RNrText varchar(255), @A varchar(255), @RD datetime, @MWST float, @KNR varchar(20), @KV varchar(50), @KMWST bit, @UStID varchar(20), @LNR varchar(50), @DBNr varchar(50), @Sprache char(1), @ZZ smallint

select @MWST=isnull(cast(cast([value] as varchar(10)) as float)*100,0)
from settings
where skey='MwST'

SET @ID=newid()

select @KNR=K_nr, @KV=K_R_vermerk, @KMWST=K_MWST, 
	@UstID=K_UstID, @LNR=K_lieferantennummer, @DBNr=K_DebitorenNr,
	@Sprache=K_rechnungSprache, @ZZ=K_Zahlungsziel
from tkunden 
where k_ID=@KID

if @KMWST=0 set @MWST=0

--select @RNrText=k_nr from tKunden where k_id=@KID

set @RNrText = isnull(@RNrText+' ','')+cast(@RNr as varchar(255))

INSERT INTO tRechnung(R_ID, R_Datum, R_K_ID, R_K_Adresse, R_Nr, R_NrText, R_Typ, R_Freihand, R_Vermerk, R_Knr, R_Lieferantennummer, R_DebitorenNr, R_UstID, R_RechnungSprache, R_Zahlungsziel) 
SELECT @ID, @Datum, @KID, @Adresse, @RNR, @RNrText, @Typ, 1, @KNR, @KV, @LNR, @DBNr, @UstID, @Sprache, @ZZ

INSERT INTO tRechnungspositionen ( RP_R_ID, RP_Leistung, RP_MwST, RP_Netto, RP_Menge, RP_Bemerkung, RP_Einheit, RP_Auftragstitel, RP_A_ID, RP_AB_ID, RP_KID )
select @ID, '<<Freihandposition>>', @MWST, 0, 0, NULL, NULL, NULL, NULL, NULL, @KID

if (select count(*) from tRechnungspositionen where rp_r_id=@ID)=0 set @ID=NULL

SELECT @ID as R_ID



GO

GRANT EXECUTE ON [dbo].[spNeueRechnungFreihand] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spNeueRechnungFreihand] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spNeueRechnungsNr]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spNeueRechnungsNr] AS' 
END

GO



/****** Objekt:  Gespeicherte Prozedur dbo.spNeueRechnungsNr    Skriptdatum: 21.01.02 18:53:11 ******/
ALTER  procedure [dbo].[spNeueRechnungsNr]

@KID uniqueidentifier, @Jahr int

as

set nocount on

/*
if exists (select * from dbo.sysobjects where id = object_id(N'[tmp]') and OBJECTPROPERTY(id, N'IsUserTable') = 1)
drop table [tmp]
*/

declare @Modus char(1), @Max int, @Kurz varchar(255), @Start int
declare @S varchar(12), @DV smalldatetime, @DB smalldatetime

select @S=cast([value] as varchar(10)) from settings where skey='BeginnGeschäftsjahr'

set @S = @S+cast(year(getdate()) as varchar)

set @DV = convert(smalldatetime, @S, 104)

if convert(smalldatetime, cast(@Jahr as varchar(20)), 112)>=@DV
begin
	set @DB = dateadd(yy,1,@DV)
end
else
begin
	set @DB=@DV
	set @DV = dateadd(yy,-1,@DV)
end

select @Modus= cast([Value] as char(1)) from settings where sKey='NumberSystem'

select @Start= isnull(cast(cast([Value] as varchar) as int),0) from settings where sKey='NumberStart'



if @Modus='0'
begin
	select @Max=max(R_Nr) from tRechnung where r_datum>=@DV and r_datum<@DB

end

if @Modus='1'
begin
	select @Max=max(R_Nr) from tRechnung where r_datum>=@DV and r_datum<@DB and r_k_id=@KID

end


if @Modus='2'
begin
	select @Kurz=K_NR from tKunden where K_ID=@KID
	select @Max=max(R_Nr) from tRechnung where r_datum>=@DV and r_datum<@DB and r_k_id in (select k_id from tKunden where K_NR=@Kurz)

end

set @Max = isnull(@Max,@Start)
if @Max<@Start set @Max = @Start
set @Max=@Max+1

select @Max as RNR

return



GO

GRANT EXECUTE ON [dbo].[spNeueRechnungsNr] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spNeueRechnungsNr] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spOffeneRechnungen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spOffeneRechnungen] AS' 
END

GO

ALTER PROCEDURE [dbo].[spOffeneRechnungen] 
@KID uniqueidentifier
/*
Offene Rechnungen ohne Zahlung für Auswahl anzeigen
*/
AS

select r_id, cast(r_nr as varchar)+'  vom '+convert(varchar, r_datum, 104)+'  ('+cast(isnull(r_nettoges,0)+isnull(r_mwstges,0) as varchar)+' EUR) ' 
from trechnung 
where r_k_id=@KID and r_zahlungsdatum is null 
order by r_nr



GO

GRANT EXECUTE ON [dbo].[spOffeneRechnungen] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spOffeneRechnungen] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spOffeneRechnungen1]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spOffeneRechnungen1] AS' 
END

GO


ALTER PROCEDURE [dbo].[spOffeneRechnungen1] 
@KNR varchar(255)
/*
Offene Rechnungen ohne Zahlung für Auswahl anzeigen
*/
AS

select r_id, cast(r_nr as varchar)+'  vom '+convert(varchar, r_datum, 104)+'  ('+cast(isnull(r_nettoges,0)+isnull(r_mwstges,0) as varchar)+' EUR) ' 
from trechnung 
where r_k_id IN (select K_ID from tKunden where K_NR=@KNR) and 
	r_zahlungsdatum is null 
order by r_nr



GO

GRANT EXECUTE ON [dbo].[spOffeneRechnungen1] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spOffeneRechnungen1] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spRechnung_Export_Archiv]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spRechnung_Export_Archiv] AS' 
END

GO


ALTER proc [dbo].[spRechnung_Export_Archiv]
/*
Rechnungen nach Geschäftsjahr exportieren als PDF

© 2010 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try

	

	declare @Pfad varchar(900)
	
	select @Pfad=cast([value] as varchar(900)) from settings where skey='Rechnungen_Archiv'
	
	if LEN(ISNULL(@Pfad,''))=0 return
	
	if RIGHT(@Pfad,1)<>'\' set @Pfad = @Pfad + '\'

	select R_ID
		, 'R'+R_NrText+'_'+right(cast(R_jahr as varchar(4)),2) as R_Nr
		, R_RechnungSprache
		, @Pfad+ cast(R_Jahr as varchar(4))+'\' as Pfad
		, 'R'+R_NrText+'_'+right(cast(R_jahr as varchar(4)),2)+'_'+R_Auftrag+'.pdf' as Datei
		
	from tRechnung
	where isnull(R_Path,'') =''
	order by R_jahr, R_Nr


--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
--end catch




GO

GRANT EXECUTE ON [dbo].[spRechnung_Export_Archiv] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spRechnung_Export_Archiv] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spRechnung_Export_Archiv] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spRechnung_Mail_Zahlungseingang]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spRechnung_Mail_Zahlungseingang] AS' 
END

GO


ALTER proc [dbo].[spRechnung_Mail_Zahlungseingang]
/*
Mailversand bei Zahlungseingang Rechnungen

© 2010 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try

	declare @Mail varchar(255), @D smalldatetime, @MailSubject varchar(255), @Msg varchar(8000), @ID varchar(max)
	
	set @D = dateadd(dd, -30, convert(smalldatetime, convert(varchar, GETDATE(), 112)))

	select @Mail=CAST([value] as varchar(255)) from dbo.Settings where sKey='RECH_Mail_Zahlungseingang'
	
	--select @Mail
	--return
	
	set @MailSubject = 'Zahlungseingang Rechnungen '+cast(getdate() as varchar(20))

	set @Msg = ''
	set @ID = ''
	
	select @ID=@ID+cast(R_ID as varchar(max))+'<<', @Msg=@Msg+'R'+R_NrText+'/'+CAST(R_Jahr as varCHAR(4))
		+' über brutto '+cast(ISNULL(R_NettoGes,0)+ISNULL(R_MwstGes,0) as varchar(500))+' EUR an '+
		+isnull(cast(R_K_Adresse as varchar(255)) ,'')
		+' vom '+CONVERT(varchar, R_Datum , 104)+' wurde am '+CONVERT(varchar, R_Zahlungsdatum, 104)+' bezahlt!<br/><br/>'+CHAR(13)+CHAR(10)
	from dbo.tRechnung 
	where R_Zahlungsdatum>=@D
		and isnull(R_InfoMail,0)=0
	order by R_Jahr, R_Nr
	
	
	if isnull(@Msg, '')<>''
	begin
		set @Msg = REPLACE(replace(@Msg, CHAR(13),' '),char(10),' ')
		update tRechnung 
		set R_InfoMail=1
		where @ID like '%'+CAST(R_ID as varchar(255))+'%'

		exec dbo.spMail_New @Mail,  @MailSubject, @Msg, null, null, null
	end


--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
--end catch



GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spRechnung_Typ]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spRechnung_Typ] AS' 
END

GO


ALTER proc [dbo].[spRechnung_Typ]

/*


© 2009 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted


select 1 as ID, 'Inlandsrechnung' as Typ
union
select 2 as ID, 'EU-Auslandsrechnung' as Typ
union
select 3 as ID, 'Rest-der-Welt-Auslandsrechnung' as Typ




GO

GRANT EXECUTE ON [dbo].[spRechnung_Typ] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spRechnung_Typ] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spRechnung_Typ] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spRechnungAbschliessen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spRechnungAbschliessen] AS' 
END

GO

ALTER procedure [dbo].[spRechnungAbschliessen]
as


insert into tBuchungen(B_Datum, B_KategorieID, B_Einnahme, B_EinnahmeMwST, B_Bemerkung, B_OriginalID)
select r.r_zahlungsdatum, rp_kid, rp_netto, rp_netto*rp_mwst/100, 'Rechnung '+r.r_nrtext, rp_id
from vRechnungspositionen, dbo.trechnung r
where r.r_zahlungsdatum is not null and r.r_id=vRechnungspositionen.rp_r_id
	and not exists (select * from dbo.tBuchungen b where b.b_originalid=vRechnungspositionen.rp_id)




GO

GRANT EXECUTE ON [dbo].[spRechnungAbschliessen] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spRechnungAbschliessen] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spRechnungAnzeigeOffen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spRechnungAnzeigeOffen] AS' 
END

GO


ALTER proc [dbo].[spRechnungAnzeigeOffen]

/*


© 2019 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

select 'Offene Rechnungen: ??br??netto '+cast(sum(isnull(r_nettoges,0)) as varchar)+' EUR, ??br??brutto  ' 
		+cast(sum(isnull(r_nettoges,0)+isnull(r_mwstges,0)) as varchar)+' EUR'
from trechnung 
where r_zahlungsdatum is null 





GO

GRANT EXECUTE ON [dbo].[spRechnungAnzeigeOffen] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spRechnungAnzeigeOffen] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spRechnungErweitern]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spRechnungErweitern] AS' 
END

GO



/****** Objekt:  Gespeicherte Prozedur dbo.spRechnungErweitern    Skriptdatum: 21.01.02 18:53:11 ******/
ALTER     Procedure [dbo].[spRechnungErweitern]
@ID uniqueidentifier, @AID uniqueidentifier
As

declare @Datum datetime, @A varchar(255), @Z char(1), @T char(1), @IZ char(1), @RD datetime, @MWST bit, @APAnzeige char(1)

select @A=isnull(cast([value] as varchar(255)),'') from settings where skey='Auftragskennung'
select @T=isnull(cast([value] as char(1)),'') from settings where skey='TypZeitraum'
select @IZ=isnull(cast([value] as char(1)),'') from settings where skey='TypIhrZeichen'
select @APAnzeige=isnull(cast([value] as char(1)),'') from settings where skey='ReAPAnzeigen'


select @Datum=R_datum from trechnung where r_ID=@ID

select @MWST=isnull(K_MWST,1) from tKunden k inner join tauftrag a
	on k.k_id=a.a_k_id
where a.a_id=@AID
	

-- Bestimmte letztes Rechnungsdatum für Auftrag
select @RD=dateadd(dd, 1, max(r_datum) )
from tRechnungspositionen rp inner join trechnung r
	on rp.rp_r_id=r.r_id
where rp_a_id=@AID

INSERT INTO tRechnungspositionen ( RP_R_ID, RP_Leistung, RP_MwST, RP_Netto, RP_Menge, RP_Bemerkung, RP_Einheit, RP_Auftragstitel, RP_A_ID, RP_AB_ID, RP_KID )
/*
SELECT @ID, tAbrechnung.AB_Leistung+' '+rtrim(isnull(dbo.tAnsprechpartner.ap_anrede+' ','')+isnull(dbo.tAnsprechpartner.ap_titel+' ','')+isnull(dbo.tAnsprechpartner.ap_zuname,''))+
	' '+convert(varchar, A_Datum, 104)+'-'+
		case @T when '2' then convert(varchar, isnull(A_ErledigtAm, @Datum), 104) 
		else convert(varchar, @Datum, 104) end
	, tAbrechnung.AB_MwST, tAbrechnung.AB_Netto, tAbrechnung.AB_Menge, tAbrechnung.AB_Bemerkung, 
tAbrechnung.AB_Einheit, isnull([a_titel],'')+' (UZ: '+isnull(k_nr,'')+cast(A_NR as varchar(25))+@A+
		+case @IZ when 2 then '' else 
		case isnull(A_Aktenzeichen,'') when '' then '' else ', IZ: '+A_Aktenzeichen end  end+		
	')'
 AS ATitel, @AID,  tAbrechnung.AB_ID , tAbrechnung.AB_KID
*/
SELECT @ID, tAbrechnung.AB_Leistung
	, case @MWST when 0 then 0 else isnull(tAbrechnung.AB_MwST,0) end, tAbrechnung.AB_Netto, tAbrechnung.AB_Menge, tAbrechnung.AB_Bemerkung, 
	tAbrechnung.AB_Einheit, isnull([a_titel],'')+
	CASE @APAnzeige WHEN '1' THEN
		char(13)+char(10)+
		rtrim(isnull(dbo.tAnsprechpartner.ap_anrede+' ','')+isnull(dbo.tAnsprechpartner.ap_titel+' ','')+isnull(dbo.tAnsprechpartner.ap_zuname,''))
		else '' end
	+'. Unser Zeichen: '+isnull(k_nr,'')+cast(A_NR as varchar(25))+@A
		+case @IZ when 2 then '' else 
		case isnull(A_Aktenzeichen,'') when '' then '' else '. Ihr Zeichen: '+A_Aktenzeichen end  end+		
			case isnull(A_Bestellnummer,'') when '' then '' else char(13)+char(10)+'Best-Nr.: '+A_Bestellnummer end+	
	char(13)+char(10)+'Bearbeitungszeitraum: '+
		case @T 
		when '2' then convert(varchar, isnull(@RD,A_Datum), 104)+'-'+convert(varchar, isnull(A_ErledigtAm, @Datum), 104) 
		when '3' then cast(month(@Datum) as varchar(20))+'/'+cast(year(@Datum) as varchar(20))
		else convert(varchar, isnull(@RD,A_Datum), 104)+'-'+convert(varchar, @Datum, 104) end
 AS ATitel, @AID,  tAbrechnung.AB_ID , tAbrechnung.AB_KID
FROM dbo.tAbrechnung INNER JOIN
    dbo.tAuftrag ON 
    dbo.tAbrechnung.AB_A_ID = dbo.tAuftrag.A_ID INNER JOIN
    dbo.tKunden ON 
    dbo.tAuftrag.A_K_ID = dbo.tKunden.K_ID LEFT OUTER JOIN
    dbo.tAnsprechpartner ON 
    dbo.tAuftrag.A_AP_ID = dbo.tAnsprechpartner.AP_ID
WHERE tAuftrag.A_ID=@AID and not exists (select * from tRechnungspositionen where rp_ab_id=tAbrechnung.AB_ID)
ORDER BY AB_Timestamp

update tAbrechnung set ab_r_id=NULL 
where ab_r_id is not null and not exists (select * from tRechnung 
	where tRechnung.r_id=tAbrechnung.ab_r_id) 

update tAbrechnung set AB_R_ID=rp.rp_r_id
from tAbrechnung, (select RP_AB_ID, RP_R_ID 
from tRechnungspositionen) as rp
where rp.rp_ab_ID=tAbrechnung.AB_ID
	and tAbrechnung.AB_R_ID is null



GO

GRANT EXECUTE ON [dbo].[spRechnungErweitern] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spRechnungErweitern] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spRechnungExport]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spRechnungExport] AS' 
END

GO


ALTER proc [dbo].[spRechnungExport]
@DV smalldatetime, @DB smalldatetime
/*
IDs der zu expotrierenden Rechnungen für einen Zeitraum holen
*/
as

set @DB = dateadd(dd, 1, @DB)

select r_id, R_RechnungSprache, cast(r_nr as varchar(255))+'_'+cast(year(r_datum) as varchar(4)) as R_Nr
from dbo.trechnung
where r_datum>=@DV and r_datum<@DB



-- exec dbo.spRechnungExport '1.1.2009', '31.1.2009'



GO

GRANT EXECUTE ON [dbo].[spRechnungExport] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spRechnungExport] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spRechnungHolen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spRechnungHolen] AS' 
END

GO


ALTER  proc [dbo].[spRechnungHolen]
@ID uniqueidentifier
as

select * from dbo.tRechnung where R_ID=@ID



GO

GRANT EXECUTE ON [dbo].[spRechnungHolen] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spRechnungHolen] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spRechnungHolenDruck]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spRechnungHolenDruck] AS' 
END

GO


ALTER proc [dbo].[spRechnungHolenDruck]
@ID uniqueidentifier
/*
Daten für Rechnungsdruck holen

© 2009 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

declare @KID uniqueidentifier, @RTyp tinyint, @EU varchar(255), @Welt varchar(255)

select @KID=R_K_ID  from dbo.tRechnung where R_ID=@ID

select @RTyp=K_rechnungTyp from tKunden where K_ID=@KID

select @EU=cast([value] as varchar(255)) from dbo.settings where skey='RechnungenEU'
select @Welt=cast([value] as varchar(255)) from dbo.settings where skey='RechnungenWelt'

select * 
	, case isnull(@RTyp,1) when 3 then @Welt when 2 then @EU else null end as Anzeigetext
from dbo.tRechnung where R_ID=@ID




GO

GRANT EXECUTE ON [dbo].[spRechnungHolenDruck] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spRechnungHolenDruck] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spRechnungJahr]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spRechnungJahr] AS' 
END

GO

ALTER  Proc [dbo].[spRechnungJahr]
@J char(4), @KID uniqueidentifier, @Art bit
as


set nocount on
set transaction isolation level read uncommitted


declare @JV smalldatetime, @JB smalldatetime, @DV smalldatetime, @DB smalldatetime, @I int, @HID uniqueidentifier, @BGJ varchar(10)

if @Art=0
begin
	set @DV = convert(smalldatetime,'1.1.'+@J, 104)
end
else
begin
	select @BGJ=cast([value] as varchar(10)) from settings where skey='BeginnGeschäftsjahr'
	set @DV = convert(smalldatetime,@BGJ+@J, 104)
end

set @DB = dateadd(dd, -1, dateadd(yy, 1, @DV))

set @JV = dateadd(yy, -1, @DV)
set @JB = dateadd(yy, -1, @DB)

set @HID = newid()

select year(b_datum)*100+month(b_datum) as Monat, sum(B_Einnahme) as Betrag
into #j
from tBuchungen
where b_datum>=@DV and b_datum<=@DB
group by year(b_datum)*100+month(b_datum)


select year(b_datum)*100+month(b_datum) as Monat, sum(B_Einnahme) as Betrag
into #v
from tBuchungen
where b_datum>=@JV and b_datum<=@JB
group by year(b_datum)*100+month(b_datum)

/*
SELECT      month(r_datum) as Monat,  SUM(case r_typ when 'G' then -1 else 1 end * 
	dbo.tRechnungspositionen.RP_Netto) AS Betrag
into #j
FROM         dbo.tRechnungspositionen INNER JOIN
                      dbo.tRechnung ON dbo.tRechnungspositionen.RP_R_ID = dbo.tRechnung.R_ID INNER JOIN
                      dbo.tAuftrag ON dbo.tRechnungspositionen.RP_A_ID = dbo.tAuftrag.A_ID
WHERE     dbo.tRechnung.R_Datum >= @DV AND dbo.tRechnung.R_Datum <= @DB
	and r_k_id = case isnull(@KID, @HID) when @HID then r_k_id else @KID end
GROUP BY month(r_datum)  

SELECT month(r_datum) as Monat, SUM(case r_typ when 'G' then -1 else 1 end * 
	dbo.tRechnungspositionen.RP_Netto) AS Betrag
into #v
FROM         dbo.tRechnungspositionen INNER JOIN
                      dbo.tRechnung ON dbo.tRechnungspositionen.RP_R_ID = dbo.tRechnung.R_ID INNER JOIN
                      dbo.tAuftrag ON dbo.tRechnungspositionen.RP_A_ID = dbo.tAuftrag.A_ID
WHERE     dbo.tRechnung.R_Datum >= @JV AND dbo.tRechnung.R_Datum <= @JB
	and r_k_id = case isnull(@KID, @HID) when @HID then r_k_id else @KID end
GROUP BY month(r_datum) 
*/

SELECT year(r_zahlungsdatum)*100+month(r_zahlungsdatum) as Monat, SUM(case r_typ when 'G' then -1 else 1 end * 
	dbo.tRechnungspositionen.RP_Netto) AS Betrag
into #z
FROM         dbo.tRechnungspositionen INNER JOIN
                      dbo.tRechnung ON dbo.tRechnungspositionen.RP_R_ID = dbo.tRechnung.R_ID INNER JOIN
                      dbo.tAuftrag ON dbo.tRechnungspositionen.RP_A_ID = dbo.tAuftrag.A_ID
WHERE     dbo.tRechnung.R_ZahlungsDatum >= @DV AND dbo.tRechnung.R_ZahlungsDatum <= @DB
	and r_k_id = case isnull(@KID, @HID) when @HID then r_k_id else @KID end
GROUP BY year(r_zahlungsdatum)*100+month(r_zahlungsdatum) 

SELECT year(r_zahlungsdatum)*100+month(r_zahlungsdatum) as Monat, SUM(case r_typ when 'G' then -1 else 1 end * 
	dbo.tRechnungspositionen.RP_Netto) AS Betrag
into #zv
FROM         dbo.tRechnungspositionen INNER JOIN
                      dbo.tRechnung ON dbo.tRechnungspositionen.RP_R_ID = dbo.tRechnung.R_ID INNER JOIN
                      dbo.tAuftrag ON dbo.tRechnungspositionen.RP_A_ID = dbo.tAuftrag.A_ID
WHERE     dbo.tRechnung.R_ZahlungsDatum >= @JV AND dbo.tRechnung.R_ZahlungsDatum <= @JB
	and r_k_id = case isnull(@KID, @HID) when @HID then r_k_id else @KID end
GROUP BY year(r_zahlungsdatum)*100+month(r_zahlungsdatum) 

select year(b_datum)*100+month(b_datum) as Monat, sum(B_Ausgabe) as Betrag
into #b
from tBuchungen
where b_datum>=@DV and b_datum<=@DB
group by year(b_datum)*100+month(b_datum)


select year(b_datum)*100+month(b_datum) as Monat, sum(B_Ausgabe) as Betrag
into #bv
from tBuchungen
where b_datum>=@JV and b_datum<=@JB
group by year(b_datum)*100+month(b_datum)


select top 0 cast(0 as int) as Monat
	, cast(null as varchar(15)) as Monat1
	, cast(0 as int) as VMonat
	, cast(0 as float) as UmsatzEUR
	, cast(0 as float) as UmsatzVorjahrEUR
	, cast(0 as float) as ZahlungseingangEUR
	, cast(0 as float) as ZahlungseingangVorjahrEUR
	, cast(0 as float) as KostenEUR
	, cast(0 as float) as KostenVorjahrEUR
	, cast(0 as float) as GewinnEUR
	, cast(0 as float) as GewinnVorjahrEUR
	, cast(0 as float) as LiquiditätEUR
	, cast(0 as float) as LiquiditätVorjahrEUR
into #m

set @I = 1
while @I<13
begin
	
	

	insert into #m(monat, monat1, umsatzeur, umsatzvorjahreur, vmonat,
		ZahlungseingangEUR, ZahlungseingangVorjahrEUR, KostenEUR, KostenVorjahrEUR,
		GewinnEUR, GewinnVorjahrEUR, LiquiditätEUR, LiquiditätVorjahrEUR)
	select year(@DV)*100+month(@DV)
		, cast(year(@DV) as varchar(15))+'/'+dbo.FormatNum(month(@DV), 2,0)
		, 0
		, 0
		, year(@JV)*100+month(@JV)
		, 0, 0, 0, 0, 0, 0, 0, 0
	set @DV = dateadd(mm, 1, @DV)
	set @JV = dateadd(mm, 1, @JV)
	set @I = @I + 1
end 


update #m set UmsatzEUR=isnull(#j.betrag,0)
from #m, #j
where #m.monat=#j.monat

update #m set UmsatzVorjahrEUR=isnull(#v.betrag,0)
from #m, #v
where #m.vmonat=#v.monat


update #m set ZahlungseingangEUR=isnull(#z.betrag,0)
from #m, #z
where #m.monat=#z.monat


update #m set ZahlungseingangVorjahrEUR=isnull(#zv.betrag,0)
from #m, #zv
where #m.vmonat=#zv.monat

update #m set KostenEUR=isnull(#b.betrag,0)
from #m, #b
where #m.monat=#b.monat


update #m set KostenVorjahrEUR=isnull(#bv.betrag,0)
from #m, #bv
where #m.vmonat=#bv.monat

update #m set GewinnEUR=isnull(UmsatzEUR,0)-isnull(KostenEUR,0), 
	GewinnVorjahrEUR=isnull(UmsatzVorjahrEUR,0)-isnull(KostenVorjahrEUR,0),
	LiquiditätEUR=isnull(ZahlungseingangEUR,0)-isnull(KostenEUR,0), 
	LiquiditätVorjahrEUR=isnull(ZahlungseingangVorjahrEUR,0)-isnull(KostenVorjahrEUR,0)

insert into #m(monat, monat1, umsatzeur, umsatzvorjahreur, ZahlungseingangEUR, ZahlungseingangVorjahrEUR,
	KostenEUR, KostenVorjahrEUR, GewinnEUR, GewinnVorjahrEUR, LiquiditätEUR, LiquiditätVorjahrEUR)
select @J*100+13, '_Gesamt', sum(UmsatzEUR), sum(umsatzVorjahrEUR), 
	sum(ZahlungseingangEUR), sum(ZahlungseingangVorjahrEUR),
	sum(KostenEUR), sum(KostenVorjahrEUR), sum(GewinnEUR), sum(GewinnVorjahrEUR),
	sum( LiquiditätEUR), sum(LiquiditätVorjahrEUR)
from #m


select Monat1 as Monat, UmsatzEUR, UmsatzVorjahrEUR, ZahlungseingangEUR, ZahlungseingangVorjahrEUR,
	KostenEUR, KostenVorjahrEUR, GewinnEUR, GewinnVorjahrEUR, 
	LiquiditätEUR, LiquiditätVorjahrEUR
from #m
order by monat

-- exec [dbo].[spRechnungJahr] 2009, null, 0



GO

GRANT EXECUTE ON [dbo].[spRechnungJahr] TO [EÜRechnung] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spRechnungKunden]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spRechnungKunden] AS' 
END

GO




ALTER   Proc [dbo].[spRechnungKunden]
@DV smalldatetime, @DB smalldatetime
as

declare @JV smalldatetime, @JB smalldatetime

set nocount on

set @JV = dateadd(yy, -1, @DV)
set @JB = dateadd(yy, -1, @DB)

SELECT     dbo.tAuftrag.A_K_ID as k_ID, SUM(case r_typ when 'G' then -1 else 1 end * dbo.tRechnungspositionen.RP_Netto) AS Betrag
Into #j
FROM         dbo.tRechnungspositionen INNER JOIN
                      dbo.tRechnung ON dbo.tRechnungspositionen.RP_R_ID = dbo.tRechnung.R_ID INNER JOIN
                      dbo.tAuftrag ON dbo.tRechnungspositionen.RP_A_ID = dbo.tAuftrag.A_ID
WHERE     dbo.tRechnung.R_Datum >= @DV AND dbo.tRechnung.R_Datum <= @DB
GROUP BY dbo.tAuftrag.A_K_ID

SELECT     dbo.tAuftrag.A_K_ID as k_ID, SUM(case r_typ when 'G' then -1 else 1 end * dbo.tRechnungspositionen.RP_Netto) AS Betrag
Into #v
FROM         dbo.tRechnungspositionen INNER JOIN
                      dbo.tRechnung ON dbo.tRechnungspositionen.RP_R_ID = dbo.tRechnung.R_ID INNER JOIN
                      dbo.tAuftrag ON dbo.tRechnungspositionen.RP_A_ID = dbo.tAuftrag.A_ID
WHERE     dbo.tRechnung.R_Datum >= @JV AND dbo.tRechnung.R_Datum <= @JB
GROUP BY dbo.tAuftrag.A_K_ID


select k_id, k_nr, k_name as Kunde, cast(0 as float) as UmsatzEUR, cast(0 as float) as UmsatzVorjahrEUR
into #k
from tKunden
where k_id IN (select k_id from #v) or k_id IN (select k_id from #j)

update #k set UmsatzEUR=round(#j.Betrag,2)
from #k, #j
where #k.k_id=#j.k_id

update #k set UmsatzVorjahrEUR=round(#v.Betrag,2)
from #k, #v
where #k.k_id=#v.k_id

set nocount off

select K_Nr, Kunde, UmsatzEUR, UmsatzVorjahrEUR
from #k
order by kunde






GO

GRANT EXECUTE ON [dbo].[spRechnungKunden] TO [EÜRechnung] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spRechnungListe]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spRechnungListe] AS' 
END

GO


ALTER PROCEDURE [dbo].[spRechnungListe]
/*
Rechnungen
*/
AS

SELECT r.*, 
	r_nettoges AS Nettobetrag, 
	r_nettoges+r_mwstges AS Bruttobetrag, 
	k.K_Nr, 
	k.K_Name, 
	k.K_Abteilung, 
	k.K_AP
FROM dbo.tRechnung r WITH (noLock) INNER JOIN dbo.tKunden k WITH (noLock) 
	ON r.R_K_ID = k.K_ID



GO

GRANT EXECUTE ON [dbo].[spRechnungListe] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spRechnungListe] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spRechnungListe1]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spRechnungListe1] AS' 
END

GO

ALTER procedure [dbo].[spRechnungListe1]
as

select R_ID, R_NrText+'  ('+convert(varchar,isnull(r_Datum,'') , 104) + ')' as R
from tRechnung




GO

GRANT EXECUTE ON [dbo].[spRechnungListe1] TO [public] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spRechnungListen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spRechnungListen] AS' 
END

GO


ALTER proc [dbo].[spRechnungListen]
@Modus tinyint
/*
Verschiedene Rechnungslisten
*/
as

-- Offene Rechnungen
if @Modus=1
SELECT [R_ID]
      ,[R_Datum]
      ,[R_Nr]
      ,[R_K_ID]
      ,[R_K_Adresse]
      ,[R_Zahlungsdatum]
      ,[R_NettoGes]
      ,[R_MwStGes]
      ,[R_Mahntext]
      ,[R_ErinnerungText]
      ,[R_NrText]
      ,[R_KID]
      ,[R_E_Word]
      ,[R_M_Word]
      ,[R_Auftrag]
      ,[R_Freihand]
      ,[R_Typ]
      ,[R_KNR]
      ,[R_Vermerk]
      ,[R_Bruttoges]
      ,[R_Lieferantennummer]
      ,[R_DebitorenNr]
      ,[R_UstID]
      ,[R_RechnungSprache]
      ,[R_Zahlungsziel]
      ,[R_EmpfDatum]
      ,[R_EmpfVermerk]
      ,[R_Jahr]
      ,[R_Path]
      ,[R_InfoMail]
      ,[R_Abschlagszahlung]
      ,[Nettobetrag]
      ,[Bruttobetrag]
      ,[K_Nr]
      ,[K_Name]
      ,[K_Abteilung]
      ,[K_AP]
      ,[K_DebitorenNr]
from dbo.vRechnungListe with (noLock)
WHERE R_Zahlungsdatum IS NULL 
ORDER BY K_Nr, R_Nr DESC




GO

GRANT EXECUTE ON [dbo].[spRechnungListen] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spRechnungListen] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spRechnungListen] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER OFF

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spRechnungLöschen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spRechnungLöschen] AS' 
END

GO



ALTER PROCEDURE [dbo].[spRechnungLöschen]
@RID uniqueidentifier

AS

delete from tRechnung where R_ID=@RID



GO

GRANT EXECUTE ON [dbo].[spRechnungLöschen] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spRechnungLöschen] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spRechnungMitarbeiter]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spRechnungMitarbeiter] AS' 
END

GO




ALTER   Proc [dbo].[spRechnungMitarbeiter]
@DV smalldatetime, @DB smalldatetime
as

declare @JV smalldatetime, @JB smalldatetime

set nocount on

set @JV = dateadd(yy, -1, @DV)
set @JB = dateadd(yy, -1, @DB)

SELECT     dbo.tAuftrag.A_MA_ID as MA_ID, SUM(case r_typ when 'G' then -1 else 1 end * 
	dbo.tRechnungspositionen.RP_Netto) AS Betrag
into #j
FROM         dbo.tRechnungspositionen INNER JOIN
                      dbo.tRechnung ON dbo.tRechnungspositionen.RP_R_ID = dbo.tRechnung.R_ID INNER JOIN
                      dbo.tAuftrag ON dbo.tRechnungspositionen.RP_A_ID = dbo.tAuftrag.A_ID
WHERE     dbo.tRechnung.R_Datum >= @DV AND dbo.tRechnung.R_Datum <= @DB
GROUP BY dbo.tAuftrag.A_MA_ID

SELECT     dbo.tAuftrag.A_MA_ID as MA_ID, SUM(case r_typ when 'G' then -1 else 1 end * 
	dbo.tRechnungspositionen.RP_Netto) AS Betrag
into #v
FROM         dbo.tRechnungspositionen INNER JOIN
                      dbo.tRechnung ON dbo.tRechnungspositionen.RP_R_ID = dbo.tRechnung.R_ID INNER JOIN
                      dbo.tAuftrag ON dbo.tRechnungspositionen.RP_A_ID = dbo.tAuftrag.A_ID
WHERE     dbo.tRechnung.R_Datum >= @JV AND dbo.tRechnung.R_Datum <= @JB
GROUP BY dbo.tAuftrag.A_MA_ID

select ma_id, ma_name as Zuname, ma_vorname as Vorname, cast(0 as float) as UmsatzEUR, 
cast(0 as float) as UmsatzVorjahrEUR
into #m
from tMitarbeiter m
where ma_id In (select ma_id from #v) OR ma_id In (select ma_id from #j)

update #m set UmsatzEUR=#j.betrag
from #m, #j
where #m.ma_id=#j.ma_id

update #m set UmsatzVorjahrEUR=#v.betrag
from #m, #v
where #m.ma_id=#v.ma_id


set nocount off

select Zuname, Vorname, UmsatzEUR, UmsatzVorjahrEUR
from #m
order by zuname, vorname





GO

GRANT EXECUTE ON [dbo].[spRechnungMitarbeiter] TO [EÜRechnung] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spRechnungPfadSetzen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spRechnungPfadSetzen] AS' 
END

GO


ALTER proc [dbo].[spRechnungPfadSetzen]
@RID uniqueidentifier, @RPfad varchar(900)
/*


© 2010 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

begin try

	update tRechnung	
	set R_Path=@RPfad
	where R_ID=@RID



end try
begin catch
	declare @Mail varchar(255), @MailMsg varchar(max)

	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
	print @MailMsg
	
	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
end catch



GO

GRANT EXECUTE ON [dbo].[spRechnungPfadSetzen] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spRechnungPfadSetzen] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spRechnungPfadSetzen] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spRechnungPositionErweitern]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spRechnungPositionErweitern] AS' 
END

GO


ALTER proc [dbo].[spRechnungPositionErweitern]
@ID uniqueidentifier, @ABID uniqueidentifier
/*
Rechnung nachträglich um eine Position erweitern
*/
as

declare @Datum datetime, @A varchar(255), @T char(1), @IZ char(1), @RD datetime, @AID uniqueidentifier, @MWST bit, @APAnzeige char(1)

select @A=isnull(cast([value] as varchar(255)),'') from settings where skey='Auftragskennung'
select @T=isnull(cast([value] as char(1)),'') from settings where skey='TypZeitraum'
select @IZ=isnull(cast([value] as char(1)),'') from settings where skey='TypIhrZeichen'
select @APAnzeige=isnull(cast([value] as char(1)),'') from settings where skey='ReAPAnzeigen'


-- 
select @AID=AB_A_ID 
from tabrechnung 
where ab_id=@ABID

select @MWST=isnull(K_MWST,1) from tKunden k inner join tauftrag a
	on k.k_id=a.a_k_id
where a.a_id=@AID


-- Bestimmte letztes Rechnungsdatum für Auftrag
select @RD=dateadd(dd, 1, max(r_datum) )
from tRechnungspositionen rp inner join trechnung r
	on rp.rp_r_id=r.r_id
where rp_a_id=@AID
select @Datum=R_datum from trechnung where r_ID=@ID

INSERT INTO tRechnungspositionen ( RP_R_ID, RP_Leistung, RP_MwST, RP_Netto, RP_Menge, RP_Bemerkung, RP_Einheit, RP_Auftragstitel, RP_A_ID, RP_AB_ID, RP_KID )
/*
SELECT @ID, tAbrechnung.AB_Leistung+' '+rtrim(isnull(dbo.tAnsprechpartner.ap_anrede+' ','')+isnull(dbo.tAnsprechpartner.ap_titel+' ','')+isnull(dbo.tAnsprechpartner.ap_zuname,''))+
	' '+convert(varchar, A_Datum, 104)+'-'+
		case @T when '2' then convert(varchar, isnull(A_ErledigtAm, @Datum), 104) 
		else convert(varchar, @Datum, 104) end
	, tAbrechnung.AB_MwST, tAbrechnung.AB_Netto, tAbrechnung.AB_Menge, tAbrechnung.AB_Bemerkung, 
tAbrechnung.AB_Einheit, isnull([a_titel],'')+' (UZ: '+isnull(k_nr,'')+cast(A_NR as varchar(25))+@A+
		+case @IZ when 2 then '' else 
		case isnull(A_Aktenzeichen,'') when '' then '' else ', IZ: '+A_Aktenzeichen end  end+		
	')'
 AS ATitel, A_ID,  tAbrechnung.AB_ID , tAbrechnung.AB_KID
*/

SELECT @ID, tAbrechnung.AB_Leistung
	, case @MWST when 0 then 0 else isnull(tAbrechnung.AB_MwST,0) end, tAbrechnung.AB_Netto, tAbrechnung.AB_Menge, tAbrechnung.AB_Bemerkung, 
	tAbrechnung.AB_Einheit, isnull([a_titel],'')+
	CASE @APAnzeige WHEN '1' THEN
		char(13)+char(10)+
		rtrim(isnull(dbo.tAnsprechpartner.ap_anrede+' ','')+isnull(dbo.tAnsprechpartner.ap_titel+' ','')+isnull(dbo.tAnsprechpartner.ap_zuname,''))
		else '' end
	+'. Unser Zeichen: '+isnull(k_nr,'')+cast(A_NR as varchar(25))+@A
		+case @IZ when 2 then '' else 
		case isnull(A_Aktenzeichen,'') when '' then '' else '. Ihr Zeichen: '+A_Aktenzeichen end  end+		
			case isnull(A_Bestellnummer,'') when '' then '' else char(13)+char(10)+'Best-Nr.: '+A_Bestellnummer end+	
	char(13)+char(10)+'Bearbeitungszeitraum: '+
		case @T 
		when '2' then convert(varchar, isnull(@RD,A_Datum), 104)+'-'+convert(varchar, isnull(A_ErledigtAm, @Datum), 104) 
		when '3' then cast(month(@Datum) as varchar(20))+'/'+cast(year(@Datum) as varchar(20))
		else convert(varchar, isnull(@RD,A_Datum), 104)+'-'+convert(varchar, @Datum, 104) end
 AS ATitel, @AID,  tAbrechnung.AB_ID , tAbrechnung.AB_KID
FROM dbo.tAbrechnung INNER JOIN
    dbo.tAuftrag ON 
    dbo.tAbrechnung.AB_A_ID = dbo.tAuftrag.A_ID INNER JOIN
    dbo.tKunden ON 
    dbo.tAuftrag.A_K_ID = dbo.tKunden.K_ID LEFT OUTER JOIN
    dbo.tAnsprechpartner ON 
    dbo.tAuftrag.A_AP_ID = dbo.tAnsprechpartner.AP_ID
WHERE AB_ID=@ABID and not exists (select * from tRechnungspositionen where rp_ab_id=tAbrechnung.AB_ID)
ORDER BY AB_Timestamp

update tAbrechnung set ab_r_id=NULL 
where ab_r_id is not null and not exists (select * from tRechnung 
	where tRechnung.r_id=tAbrechnung.ab_r_id) 

update tAbrechnung set AB_R_ID=rp.rp_r_id
from tAbrechnung, (select RP_AB_ID, RP_R_ID 
from tRechnungspositionen) as rp
where rp.rp_ab_ID=tAbrechnung.AB_ID
	and tAbrechnung.AB_R_ID is null



GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spRechnungSort]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spRechnungSort] AS' 
END

GO


ALTER proc [dbo].[spRechnungSort]
@SID uniqueidentifier
/*
Rehcnungen sortiert anzeigen
*/
as

select *
from tRechnung a inner join tsort s
	on a.r_id=s.h_o_guid
where h_s_guid=@SID
order by h_sortid


GO

GRANT EXECUTE ON [dbo].[spRechnungSort] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spRechnungSort] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spRechnungSort] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spRechnungÜbersicht]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spRechnungÜbersicht] AS' 
END

GO


ALTER  Proc [dbo].[spRechnungÜbersicht]
@DV smalldatetime, @DB smalldatetime
as

SELECT  dbo.tRechnung.R_Datum AS RDatum, 
		dbo.tRechnung.R_Zahlungsdatum as Zahlungseingang, 
		dbo.tRechnung.R_Nr AS RNr, 
		dbo.tKunden.K_Nr AS KNr,
		dbo.tKunden.K_DebitorenNr as DebitorenNr,
		dbo.tKunden.K_Name AS Kunde, 
        dbo.tRechnung.R_NettoGes AS Netto, 
		dbo.tRechnung.R_MwStGes AS MwSt, 
		dbo.tRechnung.R_NettoGes + dbo.tRechnung.R_MwStGes AS Brutto
FROM         dbo.tRechnung INNER JOIN
                      dbo.tKunden ON dbo.tRechnung.R_K_ID = dbo.tKunden.K_ID
WHERE     dbo.tRechnung.R_Zahlungsdatum >= @DV AND 
                      dbo.tRechnung.R_Zahlungsdatum <= @DB

UNION
select NULL, NULL, NULL, NULL, null, '_Gesamt', sum(dbo.tRechnung.R_NettoGes) AS Netto, sum(dbo.tRechnung.R_MwStGes) AS MwSt, 
			sum(dbo.tRechnung.R_NettoGes + dbo.tRechnung.R_MwStGes) AS Brutto
FROM         dbo.tRechnung INNER JOIN
                      dbo.tKunden ON dbo.tRechnung.R_K_ID = dbo.tKunden.K_ID
WHERE     dbo.tRechnung.R_Zahlungsdatum >= @DV AND 
                      dbo.tRechnung.R_Zahlungsdatum <= @DB
ORDER BY R_nr

-- exec [dbo].[spRechnungÜbersicht] '1.1.2008', '31.1.2009'



GO

GRANT EXECUTE ON [dbo].[spRechnungÜbersicht] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spRechnungÜbersicht] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spRechnungübersicht1]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spRechnungübersicht1] AS' 
END

GO


ALTER proc [dbo].[spRechnungübersicht1]
@DV smalldatetime, @DB smalldatetime
/*
Übersicht der in einem Zeitraum gestellten Rechnungen
*/
as

SELECT  dbo.tRechnung.R_Datum AS RDatum, 
		dbo.tRechnung.R_Zahlungsdatum as Zahlungseingang, 
		dbo.tRechnung.R_Nr AS RNr, 
		dbo.tKunden.K_Nr AS KNr,
		dbo.tKunden.K_DebitorenNr as DebitorenNr,
		dbo.tKunden.K_Name AS Kunde, 
        dbo.tRechnung.R_NettoGes AS Netto, 
		dbo.tRechnung.R_MwStGes AS MwSt, 
		dbo.tRechnung.R_NettoGes + dbo.tRechnung.R_MwStGes AS Brutto
FROM         dbo.tRechnung INNER JOIN
                      dbo.tKunden ON dbo.tRechnung.R_K_ID = dbo.tKunden.K_ID
WHERE     dbo.tRechnung.R_Datum >= @DV AND 
                      dbo.tRechnung.R_Datum <= @DB

UNION

select NULL, NULL, NULL, NULL, null, '_Gesamt', sum(dbo.tRechnung.R_NettoGes) AS Netto, sum(dbo.tRechnung.R_MwStGes) AS MwSt, 
			sum(dbo.tRechnung.R_NettoGes + dbo.tRechnung.R_MwStGes) AS Brutto
FROM         dbo.tRechnung INNER JOIN
                      dbo.tKunden ON dbo.tRechnung.R_K_ID = dbo.tKunden.K_ID
WHERE     dbo.tRechnung.R_Datum >= @DV AND 
                      dbo.tRechnung.R_Datum <= @DB
ORDER BY R_nr

-- exec [dbo].[spRechnungÜbersicht1] '1.1.2008', '31.1.2009'



GO

GRANT EXECUTE ON [dbo].[spRechnungübersicht1] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spRechnungübersicht1] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spRechnungVersandMail]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spRechnungVersandMail] AS' 
END

GO


ALTER proc [dbo].[spRechnungVersandMail]

/*
Versende Rechnungen per Mail an dafür freigeschaltete Kunden. 

© 2019 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted


declare @BTDE varchar(255), @BTEN varchar(255), @BodyDE varchar(max), @BodyEn varchar(max), @Intern varchar(255)

SELECT @Intern=cast([Value] as varchar(255))
FROM dbo.settings
where sKey='MailRechnungen'

SELECT @BTDE=cast([Value] as varchar(max))
FROM dbo.settings
where sKey='RechnungenMailBetreff'

SELECT @BTEN=cast([Value] as varchar(max))
FROM dbo.settings
where sKey='RechnungenMailBetreffEng'


SELECT @BodyDe=cast([Value] as varchar(max))
FROM dbo.settings
where sKey='RechnungenMailText'

SELECT @BodyEN=cast([Value] as varchar(max))
FROM dbo.settings
where sKey='RechnungenMailTextEng'


UPDATE TKunden
SET K_R_VersandPerMailDatum=GetDate()
WHERE K_R_VersandPerMail=1
	AND K_R_VersandPerMailDatum IS NULL




declare @Mail varchar(4000), @Subject varchar(255), @Msg varchar(max), @Att varchar(max), @RID uniqueidentifier, @Body varchar(max)

DECLARE UC CURSOR LOCAL READ_ONLY FOR
select R_ID, isnull(K_R_EMail, K_EMail) as MailAdresse, 
	case when K_RechnungSprache='E' then @BTEN else @BTDE end+' R'+cast(R_Nr as varchar(25))+'/'+right(cast(R_Jahr as varchar(4)),2) as RNr, 
	case when K_RechnungSprache='E' then @BodyEN else @BodyDE end as MailBody, 
	R_Path
	--, k.*
FROM tRechnung r INNER JOIN tKunden k
	ON r.R_K_ID=K.K_ID
WHERE K_R_VersandPerMail=1
	AND R_Datum>=K_R_VersandPerMailDatum
	AND R_Datum<getdate()
	AND isnull(R_Path,'')<>''
	AND isnull(K_R_EMail, isnull(K_EMail,''))<>''
	AND R_TransferDatum IS NULL

OPEN UC

FETCH NEXT FROM UC
INTO @RID, @Mail, @Subject, @Body, @Att

WHILE (@@FETCH_STATUS = 0)
BEGIN

	--print @RID

	--print @Subject

	--print @Att

	--print @Body



	--set @Mail = 'robert.leisner@bodoconsult.de'

	if right(@Mail, 1)=';' set @Mail=@Mail+@Intern else set @Mail=@Mail+';'+@Intern 

	print @Mail

	EXEC dbo.spMAIL_New @Mail, @Subject, @Body, null, null, null, @Att
	
	update trechnung
	set R_TransferDatum=getdate()
	where R_ID=@RID

    FETCH NEXT FROM UC
    INTO @RID, @Mail, @Subject, @Body, @Att
END

CLOSE UC

DEALLOCATE UC







GO

GRANT EXECUTE ON [dbo].[spRechnungVersandMail] TO [Admin] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spRechungenInBuchungen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spRechungenInBuchungen] AS' 
END

GO



ALTER      procedure [dbo].[spRechungenInBuchungen]
/*
Rechnungen in Buchungen übernehmen für Statistiken
*/
as

set nocount on


declare @D datetime, @ST varchar(20)

select @ST=cast([value] as varchar(20)) from settings where skey='Steuerverfahren'
select @D=convert(datetime, cast([Value] as varchar), 104) from settings where skey='LastUpdate'

if @ST is null set @ST='SOLL'
set @ST = upper(@ST)

-- Korrekturmaßnahme für Buchungen, bei denen Access
--delete from [dbo].[tBuchungen] where b_kategorieid='7FC93301-62D4-49C9-9D96-ED2DE390ACF6'
--delete from [dbo].[tRegelBuchungen] where rb_kategorieid='7FC93301-62D4-49C9-9D96-ED2DE390ACF6'


/*
insert into dbo.tBearbeiteteRechnungen(r_id)
select r_id from trechnung r
where r.r_zahlungsdatum >dateadd(dd,-5, @D)
and not exists (select * from tBearbeiteteRechnungen where tBearbeiteteRechnungen.r_ID=r.r_id)
*/


-- Ansprechpartner-Referenz checken, damit ggfs. Partner auf Rechnung angedruckt wird
update tAnsprechpartner
set AP_Referenz=null
WHERE AP_Referenz=''


-- Übernehme noch nicht gebuchte Rechnungen
insert into dbo.tBearbeiteteRechnungen(r_id)
select r.r_id 
from trechnung r inner join trechnungspositionen rp
	on r.r_id=rp.rp_r_id LEFT JOIN tBuchungen B
	ON B.b_originalid=rp.rp_id
	left join tBearbeiteteRechnungen br
	on br.r_ID=r.r_id
where B.B_ID is null
	and case @ST when 'SOLL' then r_datum else r_zahlungsdatum end is not null
	and br.R_ID is null
group by r.r_id


-- Übernehme geänderte Rechnungen
insert into dbo.tBearbeiteteRechnungen(r_id)
select rp_r_id
from vRechnungspositionen v inner join tbuchungen b
	on v.rp_id=b.b_originalid left join tBearbeiteteRechnungen br
	on br.r_ID=v.rp_r_id
where (rp_netto<>b_einnahme or  rp_netto*rp_mwst/100<>b_einnahmemwst)
	and br.r_id is null
	--and not exists (select * from  where tBearbeiteteRechnungen.r_ID=v.rp_r_id)
group by rp_r_id


-- Erstelle Hilfstablle für bearbeitete Rechnungen
create table #r(r_id uniqueidentifier)

insert into #r(R_ID)
select r_id
from tBearbeiteteRechnungen


-- Löschen bereits bestehende Rechnungen
delete from tBuchungen 
where B_OriginalID in (select rp_id
	from vRechnungspositionen, #r
	where #r.r_id=vRechnungspositionen.rp_r_id)

-- Übernehme bearbeitete Rechnungen
insert into tBuchungen(B_Datum, B_KategorieID, B_Einnahme, B_EinnahmeMwST, B_Bemerkung, B_OriginalID)
select case @ST when 'SOLL' then r.r_datum else r.r_zahlungsdatum end, rp_kid, rp_netto, rp_netto*rp_mwst/100, 'Rechnung '+r.r_nrtext, rp_id
from vRechnungspositionen, #r, trechnung as r
where #r.r_id=vRechnungspositionen.rp_r_id and #r.r_id=r.r_id

-- Bearbeitete Rechnungen löschen 
delete from tBearbeiteteRechnungen 
where r_id in (select r_id from #r)

-- Auftragsdaten aktualisieren
update tauftrag 
set A_Rechung = 0
where isnull(A_Rechung, -1)<>0
	
update tauftrag 
set A_Leist = 0
where isnull(A_Leist,-1)<>0

update tauftrag 
set A_OffLeist = 0
where isnull(A_offLeist,-1)<>0

create table #erg(A_ID uniqueidentifier, Anzahl int)

-- Anzahl Rechnungen ermitteln
insert into #erg(A_ID, Anzahl)
select RP_A_ID, COUNT(*)
from (select RP_A_ID, R_ID 
from tRechnung r inner join dbo.tRechnungspositionen rp 
	on R_ID=RP_R_ID
group by RP_A_ID, R_ID) as x
group by RP_A_ID	

update tauftrag 
set A_Rechung = Anzahl
from tauftrag inner join #erg
	on tauftrag.A_ID=#erg.A_ID
where isnull(A_Rechung,0)<>isnull(#erg.Anzahl,-1)

delete from #erg

-- Anzahl Leistungen ermitteln
insert into #erg(A_ID, Anzahl)
select AB_A_ID, count(*)
from dbo.tAbrechnung 
group by  AB_A_ID

update tauftrag 
set A_Leist = Anzahl
from tauftrag inner join #erg
	on tauftrag.A_ID=#erg.A_ID
where isnull(A_Leist,0)<>isnull(#erg.Anzahl,-1)

delete from #erg

-- Offene Leistungen ermitteln
insert into #erg(A_ID, Anzahl)
select AB_A_ID, count(*)
from dbo.tAbrechnung left join dbo.tRechnungspositionen 
	on RP_AB_ID=dbo.tAbrechnung.AB_ID
where RP_ID is null
group by  AB_A_ID


update tauftrag 
set A_OffLeist = Anzahl
from tauftrag inner join #erg
	on tauftrag.A_ID=#erg.A_ID
where isnull(A_OffLeist,0)<>isnull(#erg.Anzahl,-1)



--update tauftrag 
--set A_Rechung =(select count(*) from dbo.tRechnung where R_ID in (select RP_R_ID from dbo.tRechnungspositionen where RP_A_ID=tAuftrag.A_ID)), 
--	A_Leist = (select count(*) from dbo.tAbrechnung where AB_A_ID=dbo.tAuftrag.A_ID), 
--	A_OffLeist = (select count(*) from dbo.tAbrechnung where AB_A_ID=dbo.tAuftrag.A_ID and not exists(select RP_ID from dbo.tRechnungspositionen where RP_AB_ID=dbo.tAbrechnung.AB_ID))
----where A_erledigtam is null

-- Auftragspositionen
update tabrechnung 
set ab_r_id = null 
where ab_r_id is not null 
	and not exists (select * from trechnung where r_id=tabrechnung.ab_r_id)

update tabrechnung 
set ab_r_id=rp_r_id
from tabrechnung a, trechnungspositionen rp 
where a.ab_Id=rp.rp_ab_id and a.ab_r_id is null

-- Ergänze fehlende Kundennummer in Rechnungen
update trechnung 
set r_knr=k.k_nr
from trechnung r, tkunden k
where r.r_k_id=k.k_id and r_knr is null


-- Aufräumarbeiten
drop table #erg
drop table #r




GO

GRANT EXECUTE ON [dbo].[spRechungenInBuchungen] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spRechungenInBuchungen] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spRegelBuchungenDelete]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spRegelBuchungenDelete] AS' 
END

GO


ALTER proc [dbo].[spRegelBuchungenDelete]
@ID uniqueidentifier
/*
RegelBuchung löschen
*/
as

delete from tRegelBuchungen where rb_id=@ID



GO

GRANT EXECUTE ON [dbo].[spRegelBuchungenDelete] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spRegelBuchungenDelete] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spRegelBuchungenHolen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spRegelBuchungenHolen] AS' 
END

GO


ALTER proc [dbo].[spRegelBuchungenHolen]
@ID uniqueidentifier
/*
Regelbuchung holen
*/
as

select *
from tregelbuchungen
where rb_id=@ID



GO

GRANT EXECUTE ON [dbo].[spRegelBuchungenHolen] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spRegelBuchungenHolen] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS OFF

GO

SET QUOTED_IDENTIFIER OFF

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spRegelBuchungenListe]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spRegelBuchungenListe] AS' 
END

GO

ALTER PROCEDURE [dbo].[spRegelBuchungenListe] AS


SELECT tRegelBuchungen.*, tKategorien.K_Name FROM tRegelBuchungen 
inner join  tKategorien ON  tRegelBuchungen.RB_KategorieID=tKategorien.K_ID

ORDER BY tRegelBuchungen.RB_Tag DESC;


GO

GRANT EXECUTE ON [dbo].[spRegelBuchungenListe] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spRegelBuchungenListe] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spRegelBuchungenNeu]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spRegelBuchungenNeu] AS' 
END

GO


ALTER proc [dbo].[spRegelBuchungenNeu]
/*
Neue Regelbuchung anlegen
*/
as

set nocount on

declare @ID uniqueidentifier

set @ID = newid()

insert into tregelbuchungen(rb_id, rb_kategorieid, rb_einnahme, rb_einnahmemwst, rb_ausgabe, rb_ausgabemwst)
select @ID, '7FC93301-62D4-49C9-9D96-ED2DE390ACF6', 0, 0, 0, 0

select @ID as ID



GO

GRANT EXECUTE ON [dbo].[spRegelBuchungenNeu] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spRegelBuchungenNeu] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spSEC_FixedDatabaseRoles]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spSEC_FixedDatabaseRoles] AS' 
END

GO


ALTER proc [dbo].[spSEC_FixedDatabaseRoles]
/*
Proc delivers all fixed database roles

Call: EXEC MediaDB.dbo.spSEC_ServerRoles

© 2017 Bodoconsult EDV-Dienstleistungen GmbH
*/
as

SELECT DP1.name AS DatabaseRoleName,   
   isnull (DP2.name, 'No members') AS DatabaseUserName   
 FROM sys.database_role_members AS DRM  
 RIGHT OUTER JOIN sys.database_principals AS DP1  
   ON DRM.role_principal_id = DP1.principal_id  
 LEFT OUTER JOIN sys.database_principals AS DP2  
   ON DRM.member_principal_id = DP2.principal_id  
WHERE DP1.type = 'R' and DP1.is_fixed_role=1
ORDER BY DP1.name; 




GO

GRANT EXECUTE ON [dbo].[spSEC_FixedDatabaseRoles] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spSEC_FixedDatabaseRoles] TO [EÜRechnung] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spSEC_RoleMembers]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spSEC_RoleMembers] AS' 
END

GO



ALTER proc [dbo].[spSEC_RoleMembers]
/*
Proc delivers all database roles and their members with access to MediaDB

Call: EXEC MediaDB.dbo.spSEC_RoleMembers

© 2017 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try

select r.name as RoleName, u.name as UserName, u.isntuser as [UserIsNtUser], u.issqluser as [UserIsSqlUser] , isnull(su.is_disabled,0) as Disabled
from sys.sysusers u 
		inner join sys.sysmembers m on u.uid=m.memberuid  left join sys.server_principals su
	on u.sid=su.sid
inner join sys.sysusers r on m.groupuid=r.uid 
where r.issqlrole=1 
order by r.name, u.Name

--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
--end catch



GO

GRANT EXECUTE ON [dbo].[spSEC_RoleMembers] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spSEC_RoleMembers] TO [EÜRechnung] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spSEC_Roles]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spSEC_Roles] AS' 
END

GO


ALTER proc [dbo].[spSEC_Roles]
/*
Proc delivers all database roles with access to MediaDB

Call: EXEC MediaDB.dbo.spSEC_Roles

© 2017 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try

	select name as RoleName 
	from sys.sysusers 
	where issqlrole=1 order by name

--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
--end catch




GO

GRANT EXECUTE ON [dbo].[spSEC_Roles] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spSEC_Roles] TO [EÜRechnung] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spSEC_ServerRoles]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spSEC_ServerRoles] AS' 
END

GO


ALTER proc [dbo].[spSEC_ServerRoles]
/*
Proc delivers all server roles

Call: EXEC MediaDB.dbo.spSEC_ServerRoles

© 2017 Bodoconsult EDV-Dienstleistungen GmbH
*/
as

SELECT --sys.server_role_members.role_principal_id, 
	role.name AS RoleName,   
    --sys.server_role_members.member_principal_id, 
	member.name AS MemberName  
FROM sys.server_role_members  
JOIN sys.server_principals AS role  
    ON sys.server_role_members.role_principal_id = role.principal_id  
JOIN sys.server_principals AS member  
    ON sys.server_role_members.member_principal_id = member.principal_id;




GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spSEC_Users]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spSEC_Users] AS' 
END

GO



ALTER proc [dbo].[spSEC_Users]
/*
Proc delivers all users with access to MediaDB

Call: EXEC MediaDB.dbo.spSEC_Users

© 2017 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try


select u.name as UserName, u.isntuser as [UserIsNtUser], u.issqluser as [UserIsSqlUser] , isnull(su.is_disabled,0) as Disabled
from sys.sysusers u left join sys.server_principals su
	on u.sid=su.sid
where isntuser=1 or issqluser=1 
order by u.name


--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
--end catch




GO

GRANT EXECUTE ON [dbo].[spSEC_Users] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spSEC_Users] TO [EÜRechnung] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spSortAdd]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spSortAdd] AS' 
END

GO


ALTER proc [dbo].[spSortAdd]
@SID uniqueidentifier, @OID uniqueidentifier, @SortID int
/*
Sortierwerte in Tabelle eintragen
*/
as

insert into tSort(H_S_guID, H_O_guID, H_SortID)
select @SID, @OID, @SortID
where not exists (select * from tsort where h_s_guid=@SID and h_o_guid=@OID)



GO

GRANT EXECUTE ON [dbo].[spSortAdd] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spSortAdd] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spSortAdd] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spSortDelete]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spSortDelete] AS' 
END

GO


ALTER proc [dbo].[spSortDelete]
@SID uniqueidentifier
/*
Suche löschen
*/
as

delete from tsort
where h_s_guid=@SID



GO

GRANT EXECUTE ON [dbo].[spSortDelete] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spSortDelete] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spSortDelete] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spST_DokumentAnzeige]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spST_DokumentAnzeige] AS' 
END

GO



ALTER proc [dbo].[spST_DokumentAnzeige]
@OID uniqueidentifier
as

SELECT     dbo.ST_Dokument.D_O_ID, dbo.ST_Dokument.D_Typ, dbo.ST_Dokument.D_Path, dbo.ST_Dokument.D_Datum, dbo.ST_Dokument.D_User, d_Show
FROM         dbo.ST_Dokument LEFT OUTER JOIN
                      dbo.ST_DokumentTyp ON dbo.ST_Dokument.D_Typ = dbo.ST_DokumentTyp.DT_Typ
WHERE dbo.ST_Dokument.D_O_ID=@OID
ORDER BY d_datum desc, d_user





GO

GRANT EXECUTE ON [dbo].[spST_DokumentAnzeige] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentAnzeige] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentAnzeige] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spST_DokumentAnzeigeIE]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spST_DokumentAnzeigeIE] AS' 
END

GO





ALTER    proc [dbo].[spST_DokumentAnzeigeIE]
@OID uniqueidentifier
as



select d_ID as ID, d_path as [File], '0' as RelatedID, 'F' as [Typ], d_datum as [Date], 
	isnull(dt_bezeichnung+' ','')+d_typ as DocTyp, D_Show as Show, 'EXEC dbo.spST_DokumentShow ''{'+ cast(D_ID as varchar(100)) +'}''' as ShowAction,
	'EXEC dbo.spST_DokumentMove ''{'+ cast(D_ID as varchar(100)) +'}'', ''??NP??''' as MoveAction,
	'EXEC dbo.spST_DokumentKill ''{'+ cast(D_ID as varchar(100)) +'}''' as KillAction
from st_dokument d left join st_dokumenttyp dt
	on d.d_typ=dt.dt_typ
where d_o_id=@OID





GO

GRANT EXECUTE ON [dbo].[spST_DokumentAnzeigeIE] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentAnzeigeIE] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentAnzeigeIE] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spST_DokumentChecker]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spST_DokumentChecker] AS' 
END

GO



ALTER proc [dbo].[spST_DokumentChecker]
@ID varchar(50)
as


select A_ID as O_GUID, A_Path as O_Path
from tauftrag
where a_DocIdentifier=@ID




GO

GRANT EXECUTE ON [dbo].[spST_DokumentChecker] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentChecker] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentChecker] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spST_DokumentDBCheck]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spST_DokumentDBCheck] AS' 
END

GO



ALTER proc [dbo].[spST_DokumentDBCheck]
as


select d_id, d_path
from st_dokument d



GO

GRANT EXECUTE ON [dbo].[spST_DokumentDBCheck] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentDBCheck] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentDBCheck] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spST_DokumentDelete]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spST_DokumentDelete] AS' 
END

GO




ALTER proc [dbo].[spST_DokumentDelete]
@DID uniqueidentifier
as

delete from st_dokument where d_id=@DID



GO

GRANT EXECUTE ON [dbo].[spST_DokumentDelete] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentDelete] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentDelete] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spST_DokumentExtensionHolen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spST_DokumentExtensionHolen] AS' 
END

GO




ALTER proc [dbo].[spST_DokumentExtensionHolen]
@EA varchar(10), @EN varchar(10) out
as

select @EN=DE_ExtNeu
from dbo.ST_DokumentExtension
where DE_ExtAlt=@EA

if @EN is null set @EN=@EA



GO

GRANT EXECUTE ON [dbo].[spST_DokumentExtensionHolen] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentExtensionHolen] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentExtensionHolen] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spST_DokumentFindStandard]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spST_DokumentFindStandard] AS' 
END

GO



ALTER proc [dbo].[spST_DokumentFindStandard]
as

select top 1 dt_typ
from st_dokumenttyp
where dt_findstandard=1



GO

GRANT EXECUTE ON [dbo].[spST_DokumentFindStandard] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentFindStandard] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentFindStandard] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spST_DokumentIdentifierHolen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spST_DokumentIdentifierHolen] AS' 
END

GO


ALTER proc [dbo].[spST_DokumentIdentifierHolen] 
@T varchar(255)
as

select DI_Path
from st_dokumentidentifier 
where DI_name=@T


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spST_DokumentIdentifierHolen1]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spST_DokumentIdentifierHolen1] AS' 
END

GO



ALTER proc [dbo].[spST_DokumentIdentifierHolen1] 
/*
Hole für ein Objekt über dessen GUID den Pfad für Dateien
*/
@OID uniqueidentifier -- Objekt-ID
as

select DI_Path
from st_dokumentidentifier 
where DI_ID=@OID



GO

GRANT EXECUTE ON [dbo].[spST_DokumentIdentifierHolen1] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentIdentifierHolen1] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentIdentifierHolen1] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spST_DokumentKill]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spST_DokumentKill] AS' 
END

GO




ALTER  proc [dbo].[spST_DokumentKill]
@F uniqueidentifier
as

delete from st_dokument where d_ID=@F




GO

GRANT EXECUTE ON [dbo].[spST_DokumentKill] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentKill] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentKill] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER OFF

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spST_DokumentKillDB]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spST_DokumentKillDB] AS' 
END

GO




ALTER proc [dbo].[spST_DokumentKillDB]
as


select d_id, d_path
from st_dokument d, st_dokumentkill k
where right(d_path, len(k.dk_name)+1)='.'+k.dk_name




GO

GRANT EXECUTE ON [dbo].[spST_DokumentKillDB] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentKillDB] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentKillDB] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spST_DokumentMove]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spST_DokumentMove] AS' 
END

GO



ALTER proc [dbo].[spST_DokumentMove] 
@DID uniqueidentifier, @NP varchar(2000)
as

update st_dokument set d_path=@NP
where d_id=@DID



GO

GRANT EXECUTE ON [dbo].[spST_DokumentMove] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentMove] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentMove] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spST_DokumentNew]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spST_DokumentNew] AS' 
END

GO








ALTER      proc [dbo].[spST_DokumentNew]
@ID uniqueidentifier, @Typ varchar(10), @E varchar(2000), @C bit
as

if len(rtrim(isnull(@Typ,'')))=0 set @Typ='SO'
set @Typ=upper(@Typ)


insert into st_dokument(d_o_id, d_typ, d_path, d_count)
select @ID, @Typ, @E, @C
where not exists (select * from st_dokument where d_path=@E)

insert into st_dokumenttyp(dt_typ, dt_bezeichnung)
select @Typ, '<<Automatisierter Import>>'
where not exists (select * from st_dokumenttyp where dt_typ=@Typ)




GO

GRANT EXECUTE ON [dbo].[spST_DokumentNew] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentNew] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentNew] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spST_DokumentNew1]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spST_DokumentNew1] AS' 
END

GO











ALTER proc [dbo].[spST_DokumentNew1]
@ID uniqueidentifier, @Typ varchar(10), @E varchar(2000), @C bit, @D datetime
as

if len(rtrim(isnull(@Typ,'')))=0 set @Typ='SO'
set @Typ=upper(@Typ)



insert into st_dokument(d_o_id, d_typ, d_path, d_count, d_datum)
select @ID, @Typ, @E, @C, @D
where not exists (select * from st_dokument where d_path=@E)

if @@rowcount=0
begin
	update st_dokument set d_typ=@Typ  where d_path=@E and d_typ<>@Typ

	update st_dokument set d_count=1 where d_path=@E and d_count<>@C
end

update st_dokument set d_datum=@D where d_path=@E

insert into st_dokumenttyp(dt_typ, dt_bezeichnung)
select @Typ, '<<Automatisierter Import>>'
where not exists (select * from st_dokumenttyp where dt_typ=@Typ)





GO

GRANT EXECUTE ON [dbo].[spST_DokumentNew1] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentNew1] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentNew1] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spST_DokumentObjekt]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spST_DokumentObjekt] AS' 
END

GO





ALTER  proc [dbo].[spST_DokumentObjekt]
@ID uniqueidentifier, @Typ varchar(10), @E varchar(2000) output
as

select top 1 @E=d_path 
from st_dokument 
where d_O_id=@ID and d_typ=case isnull(@Typ,'') when '' then d_typ else @Typ end






GO

GRANT EXECUTE ON [dbo].[spST_DokumentObjekt] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentObjekt] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentObjekt] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spST_DokumentObjektListe]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spST_DokumentObjektListe] AS' 
END

GO




ALTER proc [dbo].[spST_DokumentObjektListe]
@OID uniqueidentifier
as

SELECT     dbo.ST_Dokument.D_O_ID, dbo.ST_Dokument.D_Typ, dbo.ST_Dokument.D_Path, dbo.ST_Dokument.D_Datum, dbo.ST_Dokument.D_User
FROM         dbo.ST_Dokument LEFT OUTER JOIN
                      dbo.ST_DokumentTyp ON dbo.ST_Dokument.D_Typ = dbo.ST_DokumentTyp.DT_Typ
WHERE dbo.ST_Dokument.D_O_ID=@OID
ORDER BY d_datum desc, d_user




GO

GRANT EXECUTE ON [dbo].[spST_DokumentObjektListe] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentObjektListe] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentObjektListe] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spST_DokumentObjektListeTyp]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spST_DokumentObjektListeTyp] AS' 
END

GO





ALTER proc [dbo].[spST_DokumentObjektListeTyp]
@OID uniqueidentifier, @Typ varchar(10)
as

SELECT     dbo.ST_Dokument.D_O_ID, dbo.ST_Dokument.D_Typ, dbo.ST_Dokument.D_Path, dbo.ST_Dokument.D_Datum, dbo.ST_Dokument.D_User
FROM         dbo.ST_Dokument LEFT OUTER JOIN
                      dbo.ST_DokumentTyp ON dbo.ST_Dokument.D_Typ = dbo.ST_DokumentTyp.DT_Typ
WHERE dbo.ST_Dokument.D_O_ID=@OID and dbo.ST_DokumentTyp.DT_Typ=@Typ
ORDER BY d_datum desc, d_user





GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spST_DokumentShow]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spST_DokumentShow] AS' 
END

GO



ALTER proc [dbo].[spST_DokumentShow]
@DID uniqueidentifier
as

declare @OID uniqueidentifier

SELECT     @OID=dbo.ST_Dokument.D_O_ID
FROM         dbo.ST_Dokument
WHERE dbo.ST_Dokument.D_ID=@DID

UPDATE dbo.st_Dokument SET D_Show=case D_ID when @DID then 1 else 0 end where D_O_ID=@OID




GO

GRANT EXECUTE ON [dbo].[spST_DokumentShow] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentShow] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentShow] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spST_DokumentTypCheck]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spST_DokumentTypCheck] AS' 
END

GO



ALTER proc [dbo].[spST_DokumentTypCheck]
@typ varchar(10)
/*
Prüfe, ob es sich um erlaubten Dokumenttyp handelt (nicht Automatiserter Import)

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

begin try

	if exists (select * from ST_DokumentTyp where DT_Typ=@typ and DT_Bezeichnung<>'<<Automatisierter Import>>')
		select 1 as Erg
	else
		select 0 as Erg

end try
begin catch
	declare @Mail varchar(255), @MailMsg varchar(max)

	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
	print @MailMsg
	
	--exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
end catch



GO

GRANT EXECUTE ON [dbo].[spST_DokumentTypCheck] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentTypCheck] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentTypCheck] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER OFF

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spST_DokumentTypListe]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spST_DokumentTypListe] AS' 
END

GO






ALTER   proc [dbo].[spST_DokumentTypListe]
as

select dt_typ, dt_typ+isnull(' '+dt_bezeichnung,'') as DT, dt_find
from st_dokumenttyp
where isnull(dt_typ,'')<>''
order by dt_typ





GO

GRANT EXECUTE ON [dbo].[spST_DokumentTypListe] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentTypListe] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentTypListe] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spST_DokumentTypZähler]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spST_DokumentTypZähler] AS' 
END

GO







ALTER  proc [dbo].[spST_DokumentTypZähler]
@AID uniqueidentifier, @Typ varchar(20), @ZA varchar(10) out
as

declare @Z int

select @Z = count(*) from st_Dokument 
where d_typ=@Typ and d_o_id=@AID and d_count=1

set @ZA = dbo.FormatNum(isnull(@Z,0)+1,4,0)


select * 
from st_Dokument 
where  d_o_id=@AID 
--and d_typ=@Typ 
--and d_count=1



GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spST_DokumentTypZähler1]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spST_DokumentTypZähler1] AS' 
END

GO



ALTER  proc [dbo].[spST_DokumentTypZähler1]
@AID uniqueidentifier, @Typ varchar(20)
as

declare @Z int

select @Z = count(*) from st_Dokument 
where d_typ=@Typ and d_o_id=@AID and d_count=1

select dbo.FormatNum(isnull(@Z,0)+1,4,0)




GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spST_DokumentUpdateIdentifier]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spST_DokumentUpdateIdentifier] AS' 
END

GO


ALTER proc [dbo].[spST_DokumentUpdateIdentifier]

/*

Bereite Aufträge vor

© 2019 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

update tauftrag set a_docidentifier=k_nr+cast(a_nr as varchar(50))
from tauftrag a, tkunden k
where a.a_k_id=k.k_id and isnull(a_docidentifier,'')<>k_nr+cast(a_nr as varchar(50))

insert into st_dokumentidentifier(di_id, di_name, di_path)
select a_id, a_docidentifier, a_path
from tauftrag
where a_docidentifier is not null 
	and a_path is not null
	and not exists (select * from st_dokumentidentifier 
			where st_dokumentidentifier.di_id=tAuftrag.a_id)

insert into st_dokumentidentifier(di_id, di_name, di_path)
select k_id, k_docidentifier, k_path
from tKunden
where k_docidentifier is not null and not exists (select * from st_dokumentidentifier 
where st_dokumentidentifier.di_id=tKunden.k_id)



GO

GRANT EXECUTE ON [dbo].[spST_DokumentUpdateIdentifier] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentUpdateIdentifier] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentUpdateIdentifier] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spST_DokumentUpdateIdentifier2]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spST_DokumentUpdateIdentifier2] AS' 
END

GO


ALTER proc [dbo].[spST_DokumentUpdateIdentifier2]

/*

Teil: Identifier updaten

© 2019 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

update tauftrag set a_docidentifier=k_nr+cast(a_nr as varchar(50))
from tauftrag a, tkunden k
where a.a_k_id=k.k_id and a_docidentifier is null

insert into st_dokumentidentifier(di_id, di_name, di_path)
select a_id, a_docidentifier, a_path
from tauftrag
where a_docidentifier is not null and not exists (select * from st_dokumentidentifier 
where st_dokumentidentifier.di_id=tAuftrag.a_id)

insert into st_dokumentidentifier(di_id, di_name, di_path)
select k_id, k_docidentifier, k_path
from tKunden
where k_docidentifier is not null and not exists (select * from st_dokumentidentifier 
where st_dokumentidentifier.di_id=tKunden.k_id)



GO

GRANT EXECUTE ON [dbo].[spST_DokumentUpdateIdentifier2] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentUpdateIdentifier2] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spST_DokumentUpdateIdentifier2] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spStichworteAuftrag]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spStichworteAuftrag] AS' 
END

GO


ALTER  proc [dbo].[spStichworteAuftrag]
@KID uniqueidentifier, @V datetime, @B datetime, @AV int, @AB int
as

declare @ID uniqueidentifier

set @ID = newid()

SELECT     dbo.tKunden.K_Nr + dbo.formatnum(dbo.tAuftrag.A_Nr, 4,0) AS AuftragsNr, 
		dbo.tAuftrag.A_Titel as Auftrag, 
                      dbo.tStichworte.S_Stichwort as Stichwort
FROM         dbo.tAuftrag INNER JOIN
                      dbo.tKunden ON dbo.tAuftrag.A_K_ID = dbo.tKunden.K_ID INNER JOIN
                      dbo.tAuftragStichworte ON dbo.tAuftrag.A_ID = dbo.tAuftragStichworte.AS_A_ID INNER JOIN
                      dbo.tStichworte ON dbo.tAuftragStichworte.AS_S_ID = dbo.tStichworte.S_ID
WHERE K_ID=case isnull(@KID,@ID) when @ID then K_ID else @KID end
	AND A_datum>= CASE isnull(@V, '1/1/1900') WHEN '1/1/1900' then A_datum else @V end
	AND a_datum<= CASE isnull(@B, '1/1/1900') WHEN '1/1/1900' then A_datum else @B end
	AND A_Nr>=CASE isnull(@AV, 0) WHEN 0 then A_Nr else @AV end
	AND A_Nr<=CASE isnull(@AB, 0) WHEN 0 then A_Nr else @AB end
ORDER BY AuftragsNr, dbo.tStichworte.S_Stichwort



GO

GRANT EXECUTE ON [dbo].[spStichworteAuftrag] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spStichworteAuftrag] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spStichworteAuftrag] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spStichwortErsetzen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spStichwortErsetzen] AS' 
END

GO


ALTER Proc [dbo].[spStichwortErsetzen]
@AID uniqueidentifier, @NID uniqueidentifier
as

if @NID<>@AID
begin

	insert into tAuftragStichworte(AS_S_ID, AS_A_ID)
	select @NID, AS_A_ID
	from tAuftragStichworte
	where AS_S_ID=@AID and AS_A_ID NOT in 
	(select AS_A_ID
	from tAuftragStichworte
	where AS_S_ID=@NID)
	
	delete from tauftragstichworte where as_s_id=@AID
	
	delete from tStichworte where s_id=@AID

end




GO

GRANT EXECUTE ON [dbo].[spStichwortErsetzen] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spStichwortErsetzen] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spStichwortListe]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spStichwortListe] AS' 
END

GO


ALTER  procedure [dbo].[spStichwortListe]
as

select s_id, s_stichwort 
from tStichworte 
where s_stichwort is not null
order by s_stichwort





GO

GRANT EXECUTE ON [dbo].[spStichwortListe] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spStichwortListe] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spStichwortListe] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spStornoRechnung]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spStornoRechnung] AS' 
END

GO

ALTER Procedure [dbo].[spStornoRechnung]
@RID uniqueidentifier
As
	delete from tBuchungen where b_originalid=@RID
	return 



GO

GRANT EXECUTE ON [dbo].[spStornoRechnung] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spStornoRechnung] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spTRANS_BodoReporting]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spTRANS_BodoReporting] AS' 
END

GO


ALTER proc [dbo].[spTRANS_BodoReporting]
/*
Kennzahlen nach BodoReporting übertragen für Reporting

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try

declare @I_ID int, @AO_Owner varchar(255)
	
select @I_ID = CAST(cast([value] as varchar(255)) as int) from dbo.Settings where sKey='BodoReporting_Umsatz_ID'

create table #erg(ID_I_ID int
	, ID_Datum varchar(25)
	, ID_Wert2 money
	)

insert into #erg(ID_I_ID, ID_Datum, ID_Wert2)
select @I_ID
	, year(R_datum)*100+month(R_datum) as Monat
	, sum(R_NettoGes) as Netto
from dbo.tRechnung
where R_K_ID<>'9C795B33-C34A-4F21-9142-5F81F3FFA5A9'    -- Nicht Netz Halle
group by year(R_datum)*100+month(R_datum)

update BodoReporting.dbo.t_ItemData
set ID_Wert2=e.ID_Wert2
from #erg e inner join BodoReporting.dbo.t_ItemData r
	on e.ID_I_ID=r.ID_I_ID
		and e.ID_Datum=r.ID_Datum
where isnull(r.ID_Wert2,0)<>isnull(e.ID_Wert2,0)
insert into BodoReporting.dbo.t_ItemData(ID_I_ID, ID_Datum, ID_Wert2)
select e.ID_I_ID, e.ID_Datum, e.ID_Wert2
from #erg e left join BodoReporting.dbo.t_ItemData r
	on e.ID_I_ID=r.ID_I_ID
		and e.ID_Datum=r.ID_Datum
where r.ID_GUID is null


--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
--end catch



GO

GRANT EXECUTE ON [dbo].[spTRANS_BodoReporting] TO [Admin] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spTRANS_Steuerberater_Monatsabschluß]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spTRANS_Steuerberater_Monatsabschluß] AS' 
END

GO


ALTER proc [dbo].[spTRANS_Steuerberater_Monatsabschluß]

/*


© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try

declare @Monat int, @D smalldatetime

set @D = DATEADD(M, -1, GETDATE())

set @Monat = YEAR(@D)*100+MONTH(@D)

exec dbo.spTRANS_Steuerberater_Rechnungen @Monat

--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
--end catch



GO

GRANT EXECUTE ON [dbo].[spTRANS_Steuerberater_Monatsabschluß] TO [Admin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spTRANS_Steuerberater_Monatsabschluß] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spTRANS_Steuerberater_Monatsabschluß] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spTRANS_Steuerberater_Rechnungen]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spTRANS_Steuerberater_Rechnungen] AS' 
END

GO




ALTER proc  [dbo].[spTRANS_Steuerberater_Rechnungen]
@Monat int
/*
Rechnungen an Steuerberater senden

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try





declare @Att nvarchar(max), @Msg nvarchar(max), @Subject varchar(255), @To varchar(255)


declare @ASID uniqueidentifier, @F_Path varchar(900), @F_Title varchar(255), @F_Keyword varchar(255), @AccountId int, @F_ID uniqueidentifier, @Date datetime

declare @Files table (F_Path varchar(900), F_Title varchar(255), F_Keyword varchar(255), F_ID uniqueidentifier)


select @AccountId=cast([value] as int) from dbo.settings where sKey='BodoFileTransferAccountId'

if isnull(@AccountID,0)=0 return

set @Date = getdate()

--Print @AccountID

insert into @Files(F_Path, F_title, F_Keyword, F_ID)
select R_Path
	, left('Rechnung R'+CAST(R_Nr as varchar(25))+'/'+CAST(R_jahr as varchar(25))+' '+convert(varchar, R_Datum, 104)
		+' '+K_Nr+' '+K_name
		+' Netto: '+[dbo].[FormatNum](R_NettoGes, 2, 2)
		+' MwSt: '+ [dbo].[FormatNum](R_MwSTGes, 2, 2)
		+' Brutto: '+ [dbo].[FormatNum](isnull(R_BruttoGes, ISNULL(R_NettoGes,0)+ISNULL(R_MwSTGes,0)), 2, 2), 255)
		, 'Ausgangsrechnung',
		newid()
from tRechnung r inner join tkunden k
	on r.R_K_ID=k.k_id
where YEAR(r_datum)*100+MONTH(r_datum)=@Monat
	and R_Path is not null

insert into @Files(F_Path, F_title, F_Keyword, F_ID)
select E_InvoicePath
	, left('Rechnung R'+CAST(E_InvoiceNr as varchar(25))+'/'+CAST(E_jahr as varchar(25))+' '+convert(varchar, E_Date, 104)
		+' '+K_Nr+' '+K_name
		+' Netto: '+[dbo].[FormatNum](E_AmountNet, 2, 2)
		+' MwSt: '+ [dbo].[FormatNum](E_AmountVat, 2, 2)
		+' Brutto: '+ [dbo].[FormatNum](isnull(E_AmountTotal, ISNULL(E_AmountNet,0)+ISNULL(E_AmountVat,0)), 2, 2), 255)
		, 'Ausgangsrechnung',
		newid()
from tExterneRechnungen r inner join tkunden k
	on r.E_CustomerId=k.k_id
where YEAR(e_date)*100+MONTH(e_date)=@Monat
	and E_invoicePath is not null

--select *, @AccountId as AccountId from @Files

DECLARE FC CURSOR LOCAL READ_ONLY FOR
SELECT F_ID, F_Path, F_Title, F_Keyword
FROM @Files f


OPEN FC

FETCH NEXT FROM FC
INTO @F_ID, @F_path, @F_Title, @F_Keyword

WHILE (@@FETCH_STATUS = 0)
BEGIN

	print @F_Path

	EXEC BodoFileTransfer.dbo.spFiles_New @F_ID, @F_path, @F_Title, @F_Keyword, @AccountId, @Date

    FETCH NEXT FROM FC
    INTO @F_ID, @F_path, @F_Title, @F_Keyword
END

CLOSE FC

DEALLOCATE FC


/*
select @To = CAST([value] as varchar(255)) from Settings where sKey='MailSteuerberater'

--set @To = 'robert.leisner@bodoconsult.de'

declare @Beginn varchar(255)

select @Beginn = CAST([value] as varchar(255)) from Settings where sKey='BeginnGeschäftsjahr'

update tExterneRechnungen 
set E_Jahr = dbo. fnCheckGeschäftsjahr(E_Date)
where E_Jahr is null 


--print @to

--set @To = 'robert.leisner@bodoconsult.de'



set @Subject = 'Rechnungen '+CAST(@Monat as varchar(25))
set @Att=''
set @Msg = ''

select @Msg = @Msg +'<tr><td>R'+CAST(R_Nr as varchar(25))+'/'+CAST(R_jahr as varchar(25))+'</td><td>'
		+convert(varchar, R_Datum, 104)+'</td><td>'
		+K_Nr+'</td><td>'
		+K_Name+'</td><td>'
		+[dbo].[FormatNum](R_NettoGes, 2, 2)+'</td><td>'
		+[dbo].[FormatNum](R_MwSTGes, 2, 2)+'</td><td>'
		+[dbo].[FormatNum](isnull(R_BruttoGes, ISNULL(R_NettoGes,0)+ISNULL(R_MwSTGes,0)), 2, 2)+'</td></tr>'
		, @Att = @Att + R_Path+';'
from tRechnung r inner join tkunden k
	on r.R_K_ID=k.k_id
where YEAR(r_datum)*100+MONTH(r_datum)=@Monat
	and R_Path is not null

if @Msg is null set @Msg=''

select @Msg = @Msg +'<tr><td>'+CAST(E_InvoiceNr as varchar(25))+'/'+CAST(E_jahr as varchar(25))+'</td><td>'
		+convert(varchar, E_Date, 104)+'</td><td>'
		+K_Nr+'</td><td>'
		+K_Name+'</td><td>'
		+[dbo].[FormatNum](E_AmountNet, 2, 2)+'</td><td>'
		+[dbo].[FormatNum](E_AmountVat, 2, 2)+'</td><td>'
		+[dbo].[FormatNum](E_AmountTotal, 2, 2)+'</td></tr>'
		, @Att = @Att + E_InvoicePath+';'
from tExterneRechnungen r inner join tkunden k
	on r.E_CustomerId=k.k_id
where YEAR(e_date)*100+MONTH(e_date)=@Monat
	and E_invoicePath is not null



-- Kein mailtext
if LEN(@Msg)=0 return

set @Att = LEFT(@Att, len(@Att)-1)

set @Msg = '<table>'+@Msg+'</table>'

--print @Att
--print @Msg

exec dbo.spMAIL_New @To, @Subject, @Msg, null, null, 0, @Att

--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
--end catch
*/




GO

GRANT EXECUTE ON [dbo].[spTRANS_Steuerberater_Rechnungen] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spTRANS_Steuerberater_Rechnungen] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spTRANS_Vermoegen_ID_Liquiditaet]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spTRANS_Vermoegen_ID_Liquiditaet] AS' 
END

GO


ALTER proc [dbo].[spTRANS_Vermoegen_ID_Liquiditaet]
/*
Bewegungen in Liquidität übernehmen

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try

	declare @AO_ID int, @AO_Owner varchar(255)
	
	select @AO_ID = CAST(cast([value] as varchar(255)) as int) from dbo.Settings where sKey='VermoegenDB_AO_ID'
	
	--insert into t_positionen(p_id, p_ao_id, p_datum, p_einnahme, p_ausgabe, p_owner, P_KategorieID, p_zahltage, p_bemerkung)
	
	select @AO_Owner=AO_Owner
	from dbo.extAnlageobjekte
	where AO_ID=@AO_ID
	
	create table #r(R_ID uniqueidentifier
		, AO_ID int
		, R_Datum smalldatetime
		, Einnahme real
		, Ausgabe real
		, AO_Owner varchar(255)
		, P_KategorieID int
		, P_Zahltage bit
		, P_Bemerkung varchar(255)
		, K_Zahlungsziel int)
	
	insert into #r(R_ID
		, AO_ID
		, R_Datum
		, Einnahme
		, Ausgabe
		, AO_Owner 
		, P_KategorieID
		, P_Zahltage
		, P_Bemerkung
		, K_Zahlungsziel)
	select R_ID
		, @AO_ID
		, DATEADD(dd, isnull(K_Zahlungsziel, 30), R_Datum)
		, isnull(R_Nettoges,0)+ISNULL(R_MWstGes,0)-ISNULL(R_Abschlagszahlung,0)
		, 0
		, @AO_Owner
		, 0
		, 1
		, 'R'+R_NrText+' / '+right(cast(R_Jahr as char(4)),2)+' '+K_Nr
		, isnull(K_ZahlungszielReal, K_Zahlungsziel)
	from trechnung r inner join tKunden k
		on r.R_K_ID=k.K_ID
	where R_Zahlungsdatum is null		


	-- Rechnungen älter als ein Jahr
	update #r
	set R_Datum=DATEADD(WK, 3, GETDATE())
	where R_Datum<Dateadd(yy, -1, GETDATE())
	
		
	
	update #r
	set R_Datum=dateadd(dd, K_Zahlungsziel, GETDATE())
	where R_Datum<GETDATE()

	update #r
	set R_Datum=Dateadd(dd, 7, CONVERT(smalldatetime, convert(varchar, R_Datum, 112), 112))


	delete from dbo.extPositionen
		where P_AO_ID=@AO_ID
			and P_Source='R'
			and not exists (select * from #r where R_ID=P_ID)

	--print 'Hallo'

	update dbo.extPositionen
	set p_datum=R_datum
		, p_bemerkung=#r.P_Bemerkung
		, P_Einnahme=#r.Einnahme
		, P_Ausgabe=#r.Ausgabe
	from #r inner join dbo.extPositionen p
		on #r.R_ID=p.P_ID	
		
	insert into extPositionen(p_id, p_ao_id, p_datum, p_einnahme, p_ausgabe, p_owner, P_KategorieID, p_zahltage, p_bemerkung, p_source)
	select R_ID
		, AO_ID
		, R_Datum
		, Einnahme
		, Ausgabe
		, AO_Owner 
		, #r.P_KategorieID
		, #r.P_Zahltage
		, #r.P_Bemerkung 
		, 'R'
	from #r left join extPositionen p
		on #r.R_ID=p.P_ID
	where p.P_ID is null

--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
--end catch



GO

GRANT EXECUTE ON [dbo].[spTRANS_Vermoegen_ID_Liquiditaet] TO [Admin] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spUmsatz]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spUmsatz] AS' 
END

GO


ALTER  Procedure [dbo].[spUmsatz]
@Von datetime, @Bis datetime
As

set @Bis = dateadd(dd, 1, @Bis)

SELECT tRechnung.R_K_ID AS K_ID, 
    SUM((1 + tRechnungspositionen.RP_MwST / 100) 
    * case r_typ when 'G' then -1 else 1 end * tRechnungspositionen.RP_Netto) AS Brutto, 
    SUM(case r_typ when 'G' then -1 else 1 end * tRechnungspositionen.RP_Netto) AS Netto
FROM dbo.tRechnungspositionen INNER JOIN
    dbo.tRechnung ON 
    dbo.tRechnungspositionen.RP_R_ID = dbo.tRechnung.R_ID
WHERE (dbo.tRechnung.R_Datum >= @Von) AND 
    (dbo.tRechnung.R_Datum < @Bis)
GROUP BY dbo.tRechnung.R_K_ID
ORDER BY Brutto DESC




GO

GRANT EXECUTE ON [dbo].[spUmsatz] TO [EÜRechnung] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spUmsatzKundenDetails]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spUmsatzKundenDetails] AS' 
END

GO


ALTER proc [dbo].[spUmsatzKundenDetails]
@Von datetime, @Bis datetime, @KID uniqueidentifier, @STID uniqueidentifier
/*
Einzelne Umsatzpositionen anzeigen
*/
as

if @STID is null set @STID='{B76A792F-5F19-41F4-8BCB-0370757503DF}'

if @Von is null set @Von = dateadd(yy, -1, getdate())
if @Bis is null set @Bis = getdate()

set @bis = dateadd(dd, 1, @Bis)

select a_docidentifier as A_Nr, A_Titel, isnull(ap_anrede+' ','')+isnull(AP_Titel+' ','')+AP_Zuname as Ansprechpartner, A_Datum, A_Aktenzeichen, x.Netto
from tauftrag a left join 
(select ab_a_id, sum(ab_netto) as Netto
from tabrechnung ab
group by ab_a_id) as x
	on a.a_id=x.ab_a_id
	left join tansprechpartner ap
	on a.a_ap_id=ap.ap_id

where
	a_typ=0
	
	and

	a_k_id=isnull(@KID, A_K_ID)
	
	and a_datum>=@Von

	and a_datum < @Bis 

	

	and (exists (select * from tAuftragStichworte
		where AS_S_ID= case @STID when '{B76A792F-5F19-41F4-8BCB-0370757503DF}' then AS_S_ID else @STID end and a.a_id=as_a_id)
		OR A_ID=case @STID when '{B76A792F-5F19-41F4-8BCB-0370757503DF}' then A_ID else '{B76A792F-5F19-41F4-8BCB-0370757503DF}' end
	)

order by a_datum





GO

GRANT EXECUTE ON [dbo].[spUmsatzKundenDetails] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spUmsatzKundenDetails] TO [Faktura] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spUser_Name]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spUser_Name] AS' 
END

GO


ALTER proc [dbo].[spUser_Name]
/*
Versuche für aktuellen Benutzer den Klartextnamen zu finden
*/
as

set nocount on



select isnull(ma_vorname,'')+isnull(' '+ma_name,'')
from tmitarbeiter
where ma_usernt=user_name()



GO

GRANT EXECUTE ON [dbo].[spUser_Name] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spUser_Name] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spUser_Name] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spVerschlüsselungListe]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spVerschlüsselungListe] AS' 
END

GO


ALTER proc [dbo].[spVerschlüsselungListe]
/*
Art der eMailverschlüsselung auswählen

© 2009 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

select 0 as ID, 'Keine Verschlüsselung (Standard)' as AT

UNION

select 1 as ID, 'Mit Verschlüsselung' as AT

UNION

select 2 as ID, 'Explizit keine Verschlüsselung' as AT




GO

GRANT EXECUTE ON [dbo].[spVerschlüsselungListe] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spVerschlüsselungListe] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spVerschlüsselungListe] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spVorlagenListe]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spVorlagenListe] AS' 
END

GO


ALTER proc [dbo].[spVorlagenListe]
@Typ char(1)
/*
Liste aller Spezialvorlagen
*/
as


select V_Name, V_Pfad
from tVorlagen
where v_typ='A'
order by v_name



GO

GRANT EXECUTE ON [dbo].[spVorlagenListe] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spVorlagenListe] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spVorlagenListe] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spVorschlägeListe]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spVorschlägeListe] AS' 
END

GO

ALTER procedure [dbo].[spVorschlägeListe]
as

select v_name 
from dbo.tVorschläge 
order by v_name





GO

GRANT EXECUTE ON [dbo].[spVorschlägeListe] TO [EÜRechnung] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spVorschlägeListe] TO [Faktura] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spVorschlägeListe] TO [Mitarbeiter] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spWartung_Indizes]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spWartung_Indizes] AS' 
END

GO


ALTER proc [dbo].[spWartung_Indizes]
as

declare @M sysname, @SQL nvarchar(1000)

set nocount on

DECLARE UC CURSOR FOR
select name
from sysobjects
where type='U'
order by name

OPEN UC

FETCH NEXT FROM UC
INTO @M

WHILE (@@FETCH_STATUS = 0)
BEGIN

	set @SQL = 'dbcc dbreindex ('+@M+') WITH NO_INFOMSGS'

	--begin try
		exec dbo.sp_executesql @SQL
	--	end try
	--	begin catch
	--
	--	end catch


    FETCH NEXT FROM UC
    INTO @M
END

CLOSE UC

DEALLOCATE UC



GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Test]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[Test] AS' 
END

GO

ALTER procedure [dbo].[Test]
as




GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[fnCheckGeschäftsjahr]') AND type in (N'FN', N'IF', N'TF', N'FS', N'FT'))
BEGIN
execute dbo.sp_executesql @statement = N'
CREATE FUNCTION dbo.fnCheckGeschäftsjahr 
(	
@Date datetime
)
/*


© 2009 Bodoconsult EDV-Dienstleistungen GmbH
*/
RETURNS int
AS
BEGIN
	
	declare @Beginn varchar(255)

	select @Beginn = CAST([value] as varchar(255)) from Settings where sKey=''BeginnGeschäftsjahr''

	declare @ende datetime
	
	set @ende = convert(datetime, @Beginn+cast(year(@date) as varchar(255)), 104)

	if @date < @ende return year(@date)-1

	return year(@date)
END
' 
END


GO

GRANT EXECUTE ON [dbo].[fnCheckGeschäftsjahr] TO [public] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[fnFieldExists]') AND type in (N'FN', N'IF', N'TF', N'FS', N'FT'))
BEGIN
execute dbo.sp_executesql @statement = N'
create function dbo.fnFieldExists
(@TName sysname, @FName sysname)
returns bit
as
begin
	declare @OID int

	set @OID = object_id(@TName)
	if @OID is null return 0

	if exists (select * from syscolumns where id=@OID and name=@FName) 
	return 1	

	return 0
end

' 
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[fnFuncExists]') AND type in (N'FN', N'IF', N'TF', N'FS', N'FT'))
BEGIN
execute dbo.sp_executesql @statement = N'
create function [dbo].[fnFuncExists]
(@PName sysname)
returns bit
as
begin
	IF  EXISTS (SELECT * FROM sysobjects WHERE name=@Pname 
		AND xtype in (N''FN''))
	RETURN 1

	return 0
end

' 
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[fnIndexExists]') AND type in (N'FN', N'IF', N'TF', N'FS', N'FT'))
BEGIN
execute dbo.sp_executesql @statement = N'create function [dbo].[fnIndexExists]
(@TName sysname, @IndexName sysname)
returns bit
as
begin
	declare @OID int

	set @OID = object_id(@TName)
	if @OID is null return 0

	if exists (select * from sysindexes 
	where id=@OID and name=@IndexName) return 1
		

	return 0
end

' 
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[fnProcExists]') AND type in (N'FN', N'IF', N'TF', N'FS', N'FT'))
BEGIN
execute dbo.sp_executesql @statement = N'
create function dbo.fnProcExists
(@PName sysname)
returns bit
as
begin
	IF  EXISTS (SELECT * FROM sysobjects WHERE name=@Pname AND xtype in (N''P''))
	RETURN 1
	return 0
end

' 
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[fnTableExists]') AND type in (N'FN', N'IF', N'TF', N'FS', N'FT'))
BEGIN
execute dbo.sp_executesql @statement = N'create function [dbo].[fnTableExists]
(@TName sysname)
returns bit
as
begin
	declare @OID int

	set @OID = object_id(@TName)
	if @OID is not null return 1

	return 0
end

' 
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[FormatNum]') AND type in (N'FN', N'IF', N'TF', N'FS', N'FT'))
BEGIN
execute dbo.sp_executesql @statement = N'

CREATE FUNCTION [dbo].[FormatNum]
	(
@N float,
@I smallint,
@D smallint
	)
	/*
	Formatiere Nummern mit führenden Nullen
	*/
RETURNS varchar(255)
AS
	BEGIN
		DECLARE @E varchar(255), @Z int, @M as money
		
		set @M = cast(round(@N, @I) as money)

		--set @E = convert(varchar, @N,1 )

		--set @E = cast(@N as varchar(255))

		set @E = convert(varchar, @M,2 )

		if len(@E)-patindex(''%.%'', @E)<@D 
			set @E=@E+replicate(''0'',(@D-len(@E)+patindex(''%.%'', @E)))
		else
			set @E=left(@E,patindex(''%.%'', @E)+@D)
		
		set @E = replace(@E,''.'','''')


		--set @E=		(@D-len(@E)+patindex(''%.%'', @E))
		
		if len(@E) < @I set @E = replicate(''0'', @I-len(@E))+@E

		

	RETURN @E
	END



' 
END


GO

GRANT EXECUTE ON [dbo].[FormatNum] TO [public] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[GetDateForISOWeek]') AND type in (N'FN', N'IF', N'TF', N'FS', N'FT'))
BEGIN
execute dbo.sp_executesql @statement = N'


CREATE  FUNCtion dbo.GetDateForISOWeek  (
    @KW int
)
RETURNS smalldatetime
BEGIN
    DECLARE @AT tinyint, @D1 smalldatetime, @D2 smalldatetime, @KW1 int, @Y int


	set @AT = 5

	set @Y=@KW/100

	set @KW = @KW-@Y*100

	set @D1 = cast(@Y as varchar)+''0101''

	set @D1=dateadd(dd, -datepart(dw, @D1)+1, @D1)

	if dbo.getisoweek(@D1)=53 set @KW=@KW+1

	set @D1=dateadd(dd, 6, dateadd(ww, @KW-1, @D1))
	

	return @D1
end





' 
END


GO

GRANT EXECUTE ON [dbo].[GetDateForISOWeek] TO [public] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[GetDateFromSAP]') AND type in (N'FN', N'IF', N'TF', N'FS', N'FT'))
BEGIN
execute dbo.sp_executesql @statement = N'
CREATE function dbo.GetDateFromSAP
( @D int )
returns datetime
begin

declare @Date datetime, @DS varchar(30)

set @DS = cast(@D as varchar)

if len(@DS)<8 set @DS=''0''+@DS

set @Date = convert(datetime,substring(@DS, 3, 2)+''/''+substring(@DS, 1,2)+''/''+right(@DS, 4),101)

return @Date
end


' 
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER OFF

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[GetISOweek]') AND type in (N'FN', N'IF', N'TF', N'FS', N'FT'))
BEGIN
execute dbo.sp_executesql @statement = N'
CREATE    FUNCtion dbo.GetISOweek  (
    @DATE datetime
)
RETURNS tinyint
BEGIN
    DECLARE @ISOweek  tinyint

    SET @ISOweek = DATEPART(wk, @DATE) + 1 -
        DATEPART(wk, CAST( DATEPART( yy, @DATE ) AS CHAR(4) ) + ''0104'' )
--Special cases: Jan 1-3 may belong to the previous year
    IF ( @ISOweek = 0 )
    BEGIN
        SET @DATE = CAST( DATEPART( yy, @DATE ) - 1 AS CHAR(4) ) +
            ''12'' + CAST( 24 + DATEPART( DAY, @DATE ) AS CHAR(2) )

    SET @ISOweek = DATEPART(wk, @DATE) + 1 -
        DATEPART(wk, CAST( DATEPART( yy, @DATE ) AS CHAR(4) ) + ''0104'' )
        SET @ISOWeek = @ISOWeek + 1
    END
--Special case: Dec 29-31 may belong to the next year
    IF ( ( DATEPART( mm, @DATE ) = 12 ) AND
       ( ( DATEPART( dd, @DATE ) - DATEPART( dw, @DATE) ) >= 28 ) )
        SET @ISOweek=1
   RETURN(@ISOweek)
END





' 
END


GO

GRANT EXECUTE ON [dbo].[GetISOweek] TO [public] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[GetISOweek1]') AND type in (N'FN', N'IF', N'TF', N'FS', N'FT'))
BEGIN
execute dbo.sp_executesql @statement = N'



CREATE  FUNCtion dbo.GetISOweek1  (
    @DATE datetime
)
RETURNS int
BEGIN
    DECLARE @ISOweek  int

    SET @ISOweek = DATEPART(wk, @DATE) + 1 -
        DATEPART(wk, CAST( DATEPART( yy, @DATE ) AS CHAR(4) ) + ''0104'' )
--Special cases: Jan 1-3 may belong to the previous year
    IF ( @ISOweek = 0 )
    BEGIN
        SET @DATE = CAST( DATEPART( yy, @DATE ) - 1 AS CHAR(4) ) +
            ''12'' + CAST( 24 + DATEPART( DAY, @DATE ) AS CHAR(2) )
-- Nicht so doll: rekursiver Aufruf
        SET @ISOweek = DATEPART(wk, @DATE) + 1 -
        	DATEPART(wk, CAST( DATEPART( yy, @DATE ) AS CHAR(4) ) + ''0104'' )+1
        
    END
--Special case: Dec 29-31 may belong to the next year
    IF ( ( DATEPART( mm, @DATE ) = 12 ) AND
       ( ( DATEPART( dd, @DATE ) - DATEPART( dw, @DATE) ) >= 28 ) )
        SET @ISOweek=(year(@date)+1)*100+1
    ELSE
	SET @ISOWeek = (year(@date))*100+(@ISOWeek )
   RETURN(@ISOweek)
END




' 
END


GO

GRANT EXECUTE ON [dbo].[GetISOweek1] TO [public] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[GetMonthForISOWeek]') AND type in (N'FN', N'IF', N'TF', N'FS', N'FT'))
BEGIN
execute dbo.sp_executesql @statement = N'
CREATE FUNCtion dbo.GetMonthForISOWeek  (
    @KW int
)
RETURNS int
BEGIN
    DECLARE @AT tinyint, @D1 smalldatetime, @D2 smalldatetime, @Y int, @KW1 int


	set @AT = 5

	set @Y=@KW/100

	set @KW = @KW-@Y*100

	set @D1 = cast(@Y as varchar)+''0101''

	set @D1=dateadd(dd, -datepart(dw, @D1)+1, @D1)

	if dbo.getisoweek(@D1)=53 set @KW=@KW+1

	set @D1=dateadd(dd, 6, dateadd(ww, @KW-1, @D1))

	--
	set @Y = datepart(yy, @D1)*100+datepart(mm,@D1)
	

	return @Y
end

' 
END


GO

GRANT EXECUTE ON [dbo].[GetMonthForISOWeek] TO [public] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[GetQuartal]') AND type in (N'FN', N'IF', N'TF', N'FS', N'FT'))
BEGIN
execute dbo.sp_executesql @statement = N'
CREATE FUNCTION [dbo].[GetQuartal] (@D datetime)  
RETURNS tinyint AS  
BEGIN 
	declare @M tinyint, @Q tinyint

	set @M = datepart(mm, @D)

	if @M In (1, 2,3) set @Q=1
	if @M In (4, 5,6) set @Q=2
	if @M In (7, 8,9) set @Q=3
	if @M In (10, 11,12) set @Q=4

	return @Q

	
END


' 
END


GO

GRANT EXECUTE ON [dbo].[GetQuartal] TO [public] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[GetWorkDaysForISOWeek]') AND type in (N'FN', N'IF', N'TF', N'FS', N'FT'))
BEGIN
execute dbo.sp_executesql @statement = N'
CREATE   FUNCtion dbo.GetWorkDaysForISOWeek  (
    @KW int
)
RETURNS int
BEGIN
    DECLARE @AT tinyint, @D1 smalldatetime, @D2 smalldatetime, @Y int, @KW1 int


	set @AT = 5

	set @Y=@KW/100

	set @KW = @KW-@Y*100

	set @D1 = cast(@Y as varchar)+''0101''

	set @D1=dateadd(dd, -datepart(dw, @D1)+1, @D1)

	if dbo.getisoweek(@D1)=53 set @KW=@KW+1

	set @D1=dateadd(ww, @KW-1, @D1)
	set @D2=dateadd(dd,5,@D1)

	while @D1<@D2
	begin
		set @AT = @AT-cast(dbo.IstDatumFeiertag(@D1) as tinyint)
		set @D1=dateadd(dd,1,@D1)
	end


	--set @KW = cast(replace(convert(varchar,@D2, 104),''.'','''') as int)

	return @AT
END


' 
END


GO

GRANT EXECUTE ON [dbo].[GetWorkDaysForISOWeek] TO [public] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER OFF

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[GetWorkDaysForMonth]') AND type in (N'FN', N'IF', N'TF', N'FS', N'FT'))
BEGIN
execute dbo.sp_executesql @statement = N'
CREATE    FUNCtion dbo.GetWorkDaysForMonth  (
    @M int
)
RETURNS int
BEGIN
    DECLARE @AT tinyint, @D1 smalldatetime, @D2 smalldatetime

	set @AT = 0

	
	set @D1 =convert(smalldatetime, cast(@M*100+1 as varchar), 112)
	set @D2 = dateadd(mm, 1, @D1)

	while @D1<@D2
	begin
		if not (datepart(dw, @D1)=7 or datepart(dw, @D1)=1 or dbo.IstDatumFeiertag(@D1)=1)
			set @AT=@AT+1

		set @D1=dateadd(dd,1,@D1)
	end

	return @AT
END



' 
END


GO

GRANT EXECUTE ON [dbo].[GetWorkDaysForMonth] TO [public] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[IstDatumFeiertag]') AND type in (N'FN', N'IF', N'TF', N'FS', N'FT'))
BEGIN
execute dbo.sp_executesql @statement = N'

CREATE  FUNCTION dbo.IstDatumFeiertag (@Datum smalldatetime)  
RETURNS bit AS  
BEGIN 

declare @F bit, @D int, @M int, @O smalldatetime

set @F = 0
set @Datum=convert(smalldatetime, @Datum, 104)


set @D = day(@Datum)
set @M = month(@Datum)

--Weihnachten
--if @D=24 and @M=12 set @F=1		-- ggfs. anpassen, falls Arbeitstag
if @D=25 and @M=12 set @F=1
if @D=26 and @M=12 set @F=1

--Sylvester
--if @D=31 and @M=12 set @F=1		-- ggfs. anpassen, falls Arbeitstag

--Neujahr
if @D=1 and @M=1 set @F=1	

--Dreiköing
if @D=6 and @M=1 set @F=1

--Maifeiertag
if @D=1 and @M=5 set @F=1	

--Tag der Deutschen Einheit
if @D=3 and @M=10 set @F=1	

--Allerheiligen
if @D=1 and @M=11 set @F=1		-- ggfs. anpassen, falls Arbeitstag

--Mariä Himmelfahrt
if @D=15 and @M=8 set @F=1		-- ggfs. anpassen, falls Arbeitstag

--Reformationstag
--if @D=31 and @M=10 set @F=1		-- ggfs. anpassen, falls Arbeitstag

--Ostern ermitteln (nach Gauss; Jahr 1900-2099)
set @O = ''1.1.2003''

declare @I1 int, @I2 int, @I3 int, @I4 int, @I5 int, @ITZ int

set @I1= year(@Datum) % 19
set @I2= year(@Datum) % 4
set @I3= year(@Datum) % 7


set @i4 = (19 * @i1 + 24) % 30
set @i5 = (2 * @i2 + 4 * @i3 + 6 * @i4 + 5) % 7
set @iTZ = 22 + @i4 + @i5 

If @iTZ > 31                            -- März oder April
begin
        set @iTZ = @iTZ - 31                            -- Wenn April, dann - 31 Tage
        If @iTZ = 26 set @iTZ = 19                 -- Wenn 26.4. dann 19.4.
        If (@iTZ = 25 And @i4 = 28 And @i1 > 10) set @iTZ = 18
	-- Ostern im April
        set @O = convert(smalldatetime, cast(@itz as varchar)+''.4.''+cast(year(@Datum) as varchar),104) 
end
Else
	-- Ostern im Maerz
	set @O = convert(smalldatetime, cast(@itz as varchar)+''.3.''+cast(year(@Datum) as varchar),104) 



--Rosenmontag
--if @Datum = dateadd(dd, -48, @O)  set @F=1

--Faschingsdienstag
--if @Datum = dateadd(dd, -47, @O)  set @F=1

--Aschermittwoch
--if @Datum = dateadd(dd, -46, @O)  set @F=1

--Karfreitag
if @Datum = dateadd(dd, -2, @O)  set @F=1

--Ostersonntag
if @O = @Datum  set @F=1

--Ostermontag
if @Datum = dateadd(dd, 1, @O)  set @F=1


-- Christi Himmelfahrt
if @Datum = dateadd(dd, 39, @O)  set @F=1

-- Pfingstsonntag
if @Datum = dateadd(dd, 49, @O)  set @F=1


-- Pfingstmontag
if @Datum = dateadd(dd, 50, @O)  set @F=1

--Fronleichnam
if @Datum = dateadd(dd, 60, @O)  set @F=1


return @F
END



' 
END


GO

GRANT EXECUTE ON [dbo].[IstDatumFeiertag] TO [public] AS [dbo]

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('38228e4d-15a3-11d6-b918-0030840dd45d', 'AdresseFenster', 'Bodoconsult GmbH, Ostring 45A, 85591 Vaterstetten', 'Fensteradresse für Briefkuvert')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('06a93b20-4f0c-48ac-9c75-e723340c54ca', 'AppName', 'Faktura', 'App name')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('b27a6d69-773c-4245-989f-7595b4049ddb', 'AuftragDruck', '', 'Auftrag als Bericht drucken: leer = Auftrag; 1 = Auftrag1')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('3f18be9b-c4d2-4ec0-aa4f-e1f99dcb40dd', 'Auftragskennung', NULL, 'Anhang an Auftragsnummern, z.B. zur Unterscheidung von Firmen')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('b347255c-9b15-4c27-87ad-952db3cbeca0', 'Auftragspfad', '\\BCGS03DS\Data$\bodoconsult\020_Aufträge', 'Pfad zum Speichern der Dateien zu einem Auftrag')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('76c947ab-9c57-44b7-bcc2-794a1e8a0974', 'AuftragspfadBlock', '50', 'Nach wievielen Aufträgen wird ein neuer Ordner angelegt')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('0dde8fee-3266-4fb5-8162-f43e7b6c6c05', 'AuftragspfadNummern', '4', 'Länge der Nummerndarstellung für Auftragspfad')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('ddbc7f7b-1a52-11d6-b91f-0030840dd45d', 'BackupSQL', 'BACKUP DATABASE [Faktura] TO  DISK = N''\\bodoserver\bodoconsult\vorlagen\faktura.sik'' WITH  INIT ,  NOUNLOAD ,  NAME = N''FakturaDB Sicherung'',  NOSKIP ,  STATS = 10,  NOFORMAT', 'SQL-Anweisung zum Sichern der Datenbank')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('73042387-0a61-424b-8d1a-34518d71c448', 'BeginnGeschäftsjahr', '1.7.', 'Beginn des Geschäftsjahr')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('b4dad5c4-75b5-4004-910c-899bd60a27d1', 'BodoFileTransferAccountId', '2', 'ID of an account in app BodoFileTransfer (used to transfer invoice to tax accounting)')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('44be130c-11dc-45db-8f39-c7c4d5653ec8', 'BodoReporting_Umsatz_ID', '4', 'BodoReporting: ID des Items, welches Umsatz dieser Faktura-DB reported')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('92375512-8b21-4e2e-9e91-0686e7317ffe', 'City', 'Vaterstetten', 'City')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('f8d45206-3e1c-4fd5-b028-0b2182a4afe2', 'Company', 'Bodoconsult EDV-Dienstleistungen GmbH', 'Überbegriff für alle in der aktuellen Datenbank verwalteten Accounts')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('49053300-3bf5-452b-b32d-1ba09e0bc9b4', 'CryptCode', '', 'Code für Email-Betreff, der zur Verschlüsselung der Mail führt')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('ef3cac65-3b3e-42bc-b72d-09c1ddcb061f', 'CryptCodeNot', '[NOPGP]', 'Anweisung für eMail-Versand explizit ohne PGP-Verschlüsselung')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('38228e57-15a3-11d6-b918-0030840dd45d', 'DirVorlagen', '\\192.168.10.121\data$\Bodoconsult\000_Vorlagen\006_Faktura', 'Vorlagenverzeichnis für Briefe')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('33ff62a7-403a-4e4a-98c9-b9ce74eff722', 'DOC_Inbox', '\\BCGS03DS\Data$\bodoconsult\020_Aufträge\_Inbox', 'Eingangsordner für automatische Dokumentenzuordnung')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('58ce39df-ce62-45da-b66d-0665de25ddc9', 'DOC_InboxNotProcessed', '\\BCGS03DS\Data$\bodoconsult\020_Aufträge\_Inbox\Errors', 'Ablageordner für automatische Dokumentenzuordnung: Nicht verarbeitete Dateien')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('dab4cc12-3cb1-44b0-912a-b4d6ff2dbf09', 'DOC_InboxWork', '\\BCGS03DS\Data$\bodoconsult\020_Aufträge\_Inbox\Work', 'Arbeitsverzeichnis für automatischen Dokumentenimport')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('68808806-7d70-44ad-a286-498ef4d1d3be', 'DOC_Pattern', '??ID??_??Y??_??T??_??Z??_??X??', 'Muster zur Dokumentenzuordnung')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('76fda1ed-95de-4f99-aa55-8173091e5416', 'DOC_PatternIn', 'I_T_X', 'Eingangsmuster zur Dokumentenzuordnung')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('dd4c7f00-31c7-4ae9-acaa-2d5f15c04925', 'DOC_SMTP_EMail', 'administrator@bodoconsult.de', 'eMail-Adresse SMTP-User')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('07abf77b-1c4e-47cd-8978-155345cca79c', 'DOC_SMTP_MailTo', 'info@bodoconsult.de', 'eMail-Adresse Empfänger')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('95544597-6368-4778-983c-d29d7c8a7486', 'DOC_SMTP_Pwd', NULL, 'SMTP-Password xICE-verschlüsselt')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('2321398a-684b-4d79-af43-5a99e27e6954', 'DOC_SMTP_Server', '192.168.12.15', 'SMTP-Server')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('99f77f76-ce35-4692-85f8-59d4b5503916', 'DOC_SMTP_User', 'bodoconsult/administrator', 'SMTP-User')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('0c58b752-7d75-4f8d-b2e2-d2623ce6a263', 'DOC_Typ_Pos', '3', 'Numerische Position des Dateityps im Archiv-Dateinamen')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('af78fb47-e0c6-4ad5-92c3-c26e4b72ca0b', 'EingabeformatDatum', '99,99,0000;0;_', 'Eingabemaske für Datumswerte')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('38228e4b-15a3-11d6-b918-0030840dd45d', 'Firma', 'Bodoconsult EDV-Dienstleistungen GmbH', 'Firmenname')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('38228e4c-15a3-11d6-b918-0030840dd45d', 'FirmaBeschreibung', NULL, 'Beschreibung der Firma (für Briefkopf)')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('38228e4e-15a3-11d6-b918-0030840dd45d', 'FirmaBeschreibungENG', NULL, 'Englische Beschreibung der Firma (für Briefkopf)')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('fe60b549-af12-42cc-92cd-b62dc610c4c3', 'GEN_CompanyShort', 'Bodoconsult', 'Kurzversion Firmenname für <Title>-HTML-Tag')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('38228e4f-15a3-11d6-b918-0030840dd45d', 'GVLinks', 'Bodoconsult EDV-Dienstleistungen GmbH
Ostring 45A, 85591 Vaterstetten
Steuer-Nr: 114/122/70152
Ust-ID: DE281956207', 'Fußzeile Rechnung Links')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('38228e50-15a3-11d6-b918-0030840dd45d', 'GVMitte', 'Geschäftsführer: Robert Leisner
Sitz der Gesellschaft: Vaterstetten
HRB München 126545', 'Fußzeile Rechnung Mitte')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('38228e51-15a3-11d6-b918-0030840dd45d', 'GVRechts', 'Tel. +49 (0)8106 / 4173
Email: info@bodoconsult.de
www.bodoconsult.de', 'Fußzeile Rechnung Rechts')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('38228e52-15a3-11d6-b918-0030840dd45d', 'KontoVerb', 'IBAN DE73 7016 9450 0003 2966 36, 
BIC GENODEF1ASG', 'Kontoverbindung für deutsche Rechnung')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('38228e53-15a3-11d6-b918-0030840dd45d', 'KontoVerbENG', 'Bank name: Raiffeisen-Volksbank Ebersberg eG
IBAN DE73 7016 9450 0003 2966 36
BIC GENODEF1ASG', 'Kontoverbindung für englische Rechnung')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('38228e4a-15a3-11d6-b918-0030840dd45d', 'LastUpdate', '09.12.2026', NULL)

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('2bf10234-d532-40a9-8e8c-39ba5be082d5', 'LegalNotice', NULL, 'Legale notice für Email-Signatur')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('a77601a7-1de0-4fd4-a65c-07ad874e867c', 'LocalTin', '114/122/70152', 'Local tax identification number')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('e0109309-46f7-4a2a-ab92-c65dfd38b165', 'MailAuftragBcc', 'info@bodoconsult.de', 'Mailadresse, an die auftragsrelevante Email in BCC gesendet werden sollen, kann leer sein')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('7b1ff53f-acf0-45ce-b480-ca44f56e140f', 'MailClient', 'Outlook', 'Verwendeter Mail-Client: leer=beliebiger Client Outlook=Microsoft(r) Outlook')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('b1cb930c-91cd-4c97-a241-1de38524c80e', 'MailLogo', 'c:\bodoconsult\Logos\BodoConsult.gif', 'Pfad zum Logo für Mailsignatur')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('a628329c-a4a4-42a6-8d90-19d8ad193abc', 'MailLogoBodoWebMailer', '\\192.168.10.121\softwarestore$\Logos\Intern\logo_bcg.gif', 'Logo für Mail-Signatur')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('53cc5a87-5310-430f-ac4f-dfc94c78eb6f', 'MailRechnungen', 'robert.leisner@bodoconsult.de', 'Email-Adresse interner Empfänger Rechnungsversand')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('9fd9cf0d-049a-464b-96f1-bfeddbc1c5de', 'MailSignatur', 'Bodoconsult EDV-Dienstleistungen GmbH
Ostring 45a
85591 Vaterstetten
Tel.: 08106 4173
Fax: 08106 369 861
Amtsgericht München HRB 126545
GF: Robert Leisner, Bastian Töpfer', 'Signatur unterhalb des Namens im einem Email')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('5d69366a-2033-49d4-b7a5-0f96ba0e8d29', 'MailSignatureBodoWebMailer', 'BodoConsultSignature', 'Signatur für Mails')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('fdf80767-5f8b-4463-af8c-3355d48cf788', 'MailSteuerberater', 'dirk.marschall@steuerberater-im-lehel.de;robert.leisner@bodoconsult.de', 'Mailadresse des Steuerberaters')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('78e4f43c-349c-42e6-9817-07b97ed848dd', 'MwST', '0.16', 'Mehrwertsteuersatz (0.16 für 16%)')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('72ec3864-5d79-48db-9b99-2bc1c543d4ea', 'NumberStart', '999', 'Startnummer für 1. Rechnung im Jahr')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('38228e56-15a3-11d6-b918-0030840dd45d', 'NumberSystem', '0', 'Nummerierungsystem für Rechnungen (0 global, 1 für jeden Kunden einzeln, 2 für Kundengruppe [anhand von Kundennummer])')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('75213316-6e9f-4808-af9f-640ee26805ff', 'NumberSystemAuftrag', '2', 'Nummerierungsystem für Aufträge (0 global, 1 für jeden Kunden einzeln, 2 für Kundengruppe [anhand von Kundennummer])')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('38b79837-ef6a-4edf-8f5e-f98846802644', 'PostCode', '85591', 'Postcode')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('c598257e-5867-4965-9785-4ee21439c8d9', 'ReAPAnzeigen', '1', 'Rechnung: Ansprechpartner anzeigen 0 = nein; 1 = ja')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('079737c1-16ce-4041-bb02-d57b7584ff36', 'ReBottom2DEU', 'Wir bedanken uns für den Auftrag, hoffen, dass Sie zufrieden waren und freuen uns auf eine weitere gute Zusammenarbeit.', 'Danke für Auftrag')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('2f793495-457f-405e-9de1-cf8868eaa317', 'ReBottomDEU', 'Bitte überweisen Sie den Rechnungsgesamtbetrag (brutto) innerhalb von ??days?? Kalendertagen ab Rechnungsdatum, also bis zum ??payday??,  unter Angabe der Rechnungsnummer auf folgendes Konto:', 'Text mit Zahlungsziel für deutsche Rechnung unter den Rechnungspositionen. Muss Parameter ??days?? enhalten.')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('1777ed92-ebde-4128-9806-b3278ea5870f', 'ReBottomEng', 'We would be grateful if you would transfer the invoice amount to the following account, stating the invoice number, within ??days?? days:', 'Text mit Zahlungsziel für englische Rechnung unter den Rechnungspositionen. Muss Parameter ??days?? enhalten.')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('44f77aeb-6239-419b-bb89-239523eec9f1', 'REC_POS', '8', 'Position Rechnungskopf rechts')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('011751a3-d0e4-41a3-8207-548f8c306a84', 'RECH_Mail_Erinnerung', 'robert.leisner@bodoconsult.de', 'Mail-Verteiler für Erinnerung an offene Rechnung')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('9aa98172-7644-42e6-9e8e-a8cb768fbd8c', 'RECH_Mail_Zahlungseingang', 'robert.leisner@bodoconsult.de', 'Mailempfänger bei Zahlungseingang')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('80756679-6b99-4298-af8a-0eab4dfa7cdc', 'Rechnungen', '2', 'Rechnungsart: leer=Standardrechnung 1=kurze Rechnung')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('7f418442-03c2-43d3-9b98-4eaf64aa79b3', 'Rechnungen_Archiv', '\\BCGS03DS\data$\bodoconsult\002_Finanzen\010_Rechnungen', 'Pfad zum Rechnungsarchiv')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('3a964364-fdd6-4dc4-a590-2468291e950e', 'RechnungenENG', '1', 'Rechnungsart für englischsprachige Rechnungen: leer=Standardrechnung 1=kurze Rechnung')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('38c9cf4c-4652-4974-aca5-f12cb05c96f3', 'RechnungenEU', 'Reverse Charge. Umkehr der Steuerschuldnerschaft gem. § 13b UStG', 'Text für EU-Rechnungen')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('1c279991-3a23-4bac-9c76-1b00e6de808c', 'RechnungenMailBetreff', 'Unsere Rechnung ', 'Betreff für Emails im Rechnungsversand DE')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('73ecad0d-21f0-469a-b3ad-531c4c90f54f', 'RechnungenMailBetreffEng', 'Our invoice ', 'Betreff für Emails im Rechnungsversand EN')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('79ce18ac-f9d7-419d-baa4-14e5300eee17', 'RechnungenMailText', '<p>Sehr geehrte Damen und Herren,</p><p>im Anhang dieser Mail finden Sie unsere aktuelle Rechnung für unsere Dienste in Ihrem Auftrag.</p><p>Das ist eine automatisch erzeugte Email.</p><p>Mit freundlichen Grüßen</p>', 'Text für Emails im Rechnungsversand DE')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('5f866d9f-470e-48b6-ad6b-f163971c7d16', 'RechnungenMailTextEng', '<p>Dear Sirs and Madams,</p><p>In the attachment of this mail you will find our current invoices for our services.</p><p>This is an automated mail.</p><p>Best regards</p>', 'Text für Emails im Rechnungsversand EN')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('2f1517f2-528d-4d8f-8b6a-5d8f5b2e4c8f', 'RechnungenSortierung', '1', 'Sortierung der Rechnungspositionen (1 normal, 2 nach Erstellung)')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('e6536d92-ffa9-4231-aecb-50d9e498302d', 'RechnungenWelt', 'Es handelt sich um eine im Inland nicht steuerbare sonstige Leistung.', 'Text für Rest-der-Welt-Rechnungen')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('4deba8ce-e989-4a96-8495-7435bfdc5b96', 'ReTextEng', 'Dear Sirs,

Further to the order mentioned above, our charges with regard to the work recently carried out are as follows:', 'Anredetext in englischer Sprache für englische Rechnung')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('d9dab23e-15b7-4bba-949b-c3f6524148bf', 'Steuersystem', 'Soll', 'Soll (Sollversteuerung) Ist (Istversteuerung)')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('c2d96d00-ebd0-40be-a3c3-319e0d69bef3', 'Steuerverfahren', 'SOLL', 'SOLL oder IST-Besteuerung')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('539dc380-3023-4979-8178-c2be8b48a207', 'Street', 'Ostring 45a', 'Street')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('38228e58-15a3-11d6-b918-0030840dd45d', 'TageErinnerung', '21', 'Anzahl der Tage nach denen eine Erinnerung des Kunden erfolgen soll')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('38228e59-15a3-11d6-b918-0030840dd45d', 'TageMahnung', '42', 'Anzahl der Tagem, nach der gemahnt wird')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('2132e6f2-3f93-4b4e-b46f-9b89c66ed20b', 'TypIhrZeichen', '1', 'Anzeige Ihr Zeichen pro Position (1= ja, 2= nein)')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('c6a6dc9b-5d13-4867-b473-6a3e44d28354', 'TypZeitraum', '3', 'Zeitraum für Positionsabrechnung (1= bis Rechnungsdatum, 2= bis Auftragsende oder Rehcnungsdatum)')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('c20660db-5f39-44f7-8afa-1d05f87b75a9', 'VAT_ID', 'DE281956207', 'VAT ID')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('28922004-5b27-411f-8dc9-79d9a6371360', 'VBARun', 'StartAuswertung(??ID??)', '<<Interne Verwendung! Nicht ändern!!!>>')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('839f74ff-0736-40f3-9894-dafaa139fe34', 'VermoegenDB_AO_ID', '207', 'Integer-ID des zugehörigen Anlageobjekts in Vermoegensdatenbank')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('38228e54-15a3-11d6-b918-0030840dd45d', 'Zahlungsziel', '14', 'Zahlungsziel INLAND in Tagen')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('38228e55-15a3-11d6-b918-0030840dd45d', 'ZahlungszielENG', '30', 'Zahlungsziel AUSLAND in Tagen')

GO

