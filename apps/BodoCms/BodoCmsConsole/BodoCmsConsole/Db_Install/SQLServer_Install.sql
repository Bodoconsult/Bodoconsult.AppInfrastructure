--
-- Database general
--
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = N'BodoCMS')
BEGIN
CREATE DATABASE [BodoCMS]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'BodoCMS', FILENAME = N'D:\SQLData\BodoCMS.mdf' , SIZE = 7488KB , MAXSIZE = UNLIMITED, FILEGROWTH = 1024KB )
 LOG ON 
( NAME = N'BodoCMS_log', FILENAME = N'D:\SQLData\BodoCMS.ldf' , SIZE = 3840KB , MAXSIZE = 2048GB , FILEGROWTH = 10%)
 COLLATE Latin1_General_CI_AS
 WITH CATALOG_COLLATION = DATABASE_DEFAULT, LEDGER = OFF
END


GO

IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [BodoCMS].[dbo].[sp_fulltext_database] @action = 'disable'
end

GO

ALTER DATABASE [BodoCMS] SET ANSI_NULL_DEFAULT OFF 

GO

ALTER DATABASE [BodoCMS] SET ANSI_NULLS OFF 

GO

ALTER DATABASE [BodoCMS] SET ANSI_PADDING OFF 

GO

ALTER DATABASE [BodoCMS] SET ANSI_WARNINGS OFF 

GO

ALTER DATABASE [BodoCMS] SET ARITHABORT OFF 

GO

ALTER DATABASE [BodoCMS] SET AUTO_CLOSE OFF 

GO

ALTER DATABASE [BodoCMS] SET AUTO_SHRINK OFF 

GO

ALTER DATABASE [BodoCMS] SET AUTO_UPDATE_STATISTICS ON 

GO

ALTER DATABASE [BodoCMS] SET CURSOR_CLOSE_ON_COMMIT OFF 

GO

ALTER DATABASE [BodoCMS] SET CURSOR_DEFAULT  GLOBAL 

GO

ALTER DATABASE [BodoCMS] SET CONCAT_NULL_YIELDS_NULL OFF 

GO

ALTER DATABASE [BodoCMS] SET NUMERIC_ROUNDABORT OFF 

GO

ALTER DATABASE [BodoCMS] SET QUOTED_IDENTIFIER OFF 

GO

ALTER DATABASE [BodoCMS] SET RECURSIVE_TRIGGERS OFF 

GO

ALTER DATABASE [BodoCMS] SET  DISABLE_BROKER 

GO

ALTER DATABASE [BodoCMS] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 

GO

ALTER DATABASE [BodoCMS] SET DATE_CORRELATION_OPTIMIZATION OFF 

GO

ALTER DATABASE [BodoCMS] SET TRUSTWORTHY OFF 

GO

ALTER DATABASE [BodoCMS] SET ALLOW_SNAPSHOT_ISOLATION OFF 

GO

ALTER DATABASE [BodoCMS] SET PARAMETERIZATION SIMPLE 

GO

ALTER DATABASE [BodoCMS] SET READ_COMMITTED_SNAPSHOT OFF 

GO

ALTER DATABASE [BodoCMS] SET HONOR_BROKER_PRIORITY OFF 

GO

ALTER DATABASE [BodoCMS] SET RECOVERY SIMPLE 

GO

ALTER DATABASE [BodoCMS] SET  MULTI_USER 

GO

ALTER DATABASE [BodoCMS] SET PAGE_VERIFY CHECKSUM  

GO

ALTER DATABASE [BodoCMS] SET DB_CHAINING OFF 

GO

ALTER DATABASE [BodoCMS] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 

GO

ALTER DATABASE [BodoCMS] SET TARGET_RECOVERY_TIME = 0 SECONDS 

GO

ALTER DATABASE [BodoCMS] SET DELAYED_DURABILITY = DISABLED 

GO

ALTER DATABASE [BodoCMS] SET ACCELERATED_DATABASE_RECOVERY = OFF  

GO

ALTER DATABASE [BodoCMS] SET QUERY_STORE = OFF

GO

ALTER DATABASE [BodoCMS] SET  READ_WRITE 

GO

USE [BodoCMS]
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

IF NOT EXISTS (SELECT * FROM sys.database_principals WHERE name = N'WebMaster' AND type = 'R')
CREATE ROLE [WebMaster]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Settings]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[Settings](
	[S_ID] [uniqueidentifier] ROWGUIDCOL  NOT NULL,
	[sKey] [varchar](255) COLLATE Latin1_General_CI_AS NOT NULL,
	[Value] [nvarchar](max) COLLATE Latin1_General_CI_AS NULL,
	[Description] [text] COLLATE Latin1_General_CI_AS NULL,
 CONSTRAINT [PK_Settings] PRIMARY KEY NONCLUSTERED 
(
	[S_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[Settings] TO [public] AS [dbo]

GO

GRANT INSERT ON [dbo].[Settings] TO [public] AS [dbo]

GO

GRANT SELECT ON [dbo].[Settings] TO [public] AS [dbo]

GO

GRANT UPDATE ON [dbo].[Settings] TO [public] AS [dbo]

GO

GRANT DELETE ON [dbo].[Settings] TO [WebMaster] AS [dbo]

GO

GRANT INSERT ON [dbo].[Settings] TO [WebMaster] AS [dbo]

GO

GRANT SELECT ON [dbo].[Settings] TO [WebMaster] AS [dbo]

GO

GRANT UPDATE ON [dbo].[Settings] TO [WebMaster] AS [dbo]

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

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[t_Auswertungen]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[t_Auswertungen](
	[A_ID] [int] NOT NULL,
	[A_Kurz] [varchar](255) COLLATE Latin1_General_CI_AS NULL,
	[A_Titel] [varchar](255) COLLATE Latin1_General_CI_AS NULL,
	[A_SQL] [varchar](1000) COLLATE Latin1_General_CI_AS NULL,
	[A_Format] [varchar](50) COLLATE Latin1_General_CI_AS NULL,
	[A_Paper] [bit] NOT NULL,
	[A_GUID] [uniqueidentifier] NOT NULL,
	[A_StartColSum] [tinyint] NULL,
	[A_Remark] [varchar](255) COLLATE Latin1_General_CI_AS NULL,
	[A_VBA] [varchar](255) COLLATE Latin1_General_CI_AS NULL,
	[A_Report] [varchar](50) COLLATE Latin1_General_CI_AS NULL,
	[A_Form] [varchar](255) COLLATE Latin1_General_CI_AS NULL,
	[A_FormModus] [tinyint] NULL,
	[A_Tmp] [bit] NOT NULL,
	[A_Vorlage] [varchar](255) COLLATE Latin1_General_CI_AS NULL,
 CONSTRAINT [PK_t_Auswertung] PRIMARY KEY NONCLUSTERED 
(
	[A_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_t_Auswertungen_A_Format]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_Auswertungen] ADD  CONSTRAINT [DF_t_Auswertungen_A_Format]  DEFAULT ('#,##0.00') FOR [A_Format]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_t_Auswertungen_A_Paper]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_Auswertungen] ADD  CONSTRAINT [DF_t_Auswertungen_A_Paper]  DEFAULT ((0)) FOR [A_Paper]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_t_Auswertungen_A_GUID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_Auswertungen] ADD  CONSTRAINT [DF_t_Auswertungen_A_GUID]  DEFAULT (newid()) FOR [A_GUID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__t_Auswert__A_Tmp__6DCC4D03]') AND type = 'D')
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
	[M_Sort] [varchar](50) COLLATE Latin1_General_CI_AS NOT NULL,
	[M_ID] [int] NOT NULL,
	[m_user] [varchar](255) COLLATE Latin1_General_CI_AS NOT NULL,
 CONSTRAINT [PK_t_Menu] PRIMARY KEY NONCLUSTERED 
(
	[M_ID] ASC,
	[m_user] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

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
	[MF_User] [varchar](255) COLLATE Latin1_General_CI_AS NOT NULL,
	[MF_MS_ID] [int] NULL,
 CONSTRAINT [PK_t_MenuFavorites] PRIMARY KEY CLUSTERED 
(
	[MF_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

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
	[RIB_Name] [varchar](255) COLLATE Latin1_General_CI_AS NOT NULL,
	[RIB_XML] [text] COLLATE Latin1_General_CI_AS NULL,
 CONSTRAINT [PK_t_MenuRibbons] PRIMARY KEY CLUSTERED 
(
	[RIB_GUID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END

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
	[MS_Buttontext] [varchar](255) COLLATE Latin1_General_CI_AS NULL,
	[MS_Title] [varchar](255) COLLATE Latin1_General_CI_AS NULL,
	[MS_Description] [varchar](255) COLLATE Latin1_General_CI_AS NULL,
	[MS_RelatedToMenuID] [int] NULL,
	[MS_GUID] [uniqueidentifier] NOT NULL,
	[MS_SortID] [int] NULL,
	[MS_Form] [varchar](50) COLLATE Latin1_General_CI_AS NULL,
	[MS_Modus] [tinyint] NULL,
	[MS_DataSheet] [varchar](255) COLLATE Latin1_General_CI_AS NULL,
	[MS_Function] [varchar](255) COLLATE Latin1_General_CI_AS NULL,
	[MS_Active] [bit] NOT NULL,
	[MS_User] [varchar](4000) COLLATE Latin1_General_CI_AS NULL,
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

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_t_MenuStructure_MS_GUID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_MenuStructure] ADD  CONSTRAINT [DF_t_MenuStructure_MS_GUID]  DEFAULT (newid()) FOR [MS_GUID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_t_MenuStructure_MS_Active]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_MenuStructure] ADD  CONSTRAINT [DF_t_MenuStructure_MS_Active]  DEFAULT ((1)) FOR [MS_Active]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__t_MenuStr__MS_Fa__74794A92]') AND type = 'D')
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
	[MU_User] [varchar](255) COLLATE Latin1_General_CI_AS NOT NULL,
	[MU_Prozent] [float] NOT NULL,
	[MU_Color10] [int] NOT NULL,
	[MU_Color11] [int] NOT NULL,
	[MU_Color20] [int] NOT NULL,
	[MU_Color21] [int] NOT NULL,
	[MU_Color30] [int] NOT NULL,
	[MU_Color31] [int] NOT NULL,
	[MU_RibbonXML] [text] COLLATE Latin1_General_CI_AS NULL,
 CONSTRAINT [PK_t_MenuUser] PRIMARY KEY CLUSTERED 
(
	[MU_User] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_t_MenuUser_MU_Prozent]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_MenuUser] ADD  CONSTRAINT [DF_t_MenuUser_MU_Prozent]  DEFAULT ((0.37)) FOR [MU_Prozent]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__t_MenuUse__MU_Co__76619304]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_MenuUser] ADD  DEFAULT ((12632256)) FOR [MU_Color10]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__t_MenuUse__MU_Co__7755B73D]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_MenuUser] ADD  DEFAULT ((0)) FOR [MU_Color11]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__t_MenuUse__MU_Co__7849DB76]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_MenuUser] ADD  DEFAULT ((12632256)) FOR [MU_Color20]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__t_MenuUse__MU_Co__793DFFAF]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_MenuUser] ADD  DEFAULT ((0)) FOR [MU_Color21]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__t_MenuUse__MU_Co__7A3223E8]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_MenuUser] ADD  DEFAULT ((12632256)) FOR [MU_Color30]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__t_MenuUse__MU_Co__7B264821]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_MenuUser] ADD  DEFAULT ((0)) FOR [MU_Color31]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tAdSets]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tAdSets](
	[AS_ID] [int] IDENTITY(1,1) NOT NULL,
	[AS_Name] [varchar](255) COLLATE Latin1_General_CI_AS NOT NULL,
	[AS_GUID] [uniqueidentifier] NOT NULL,
	[AS_Active] [bit] NOT NULL,
	[AS_W1_Url] [varchar](500) COLLATE Latin1_General_CI_AS NULL,
	[AS_W1_Image] [varchar](1000) COLLATE Latin1_General_CI_AS NULL,
	[AS_W1_Format] [varchar](50) COLLATE Latin1_General_CI_AS NULL,
	[AS_W2_Url] [varchar](500) COLLATE Latin1_General_CI_AS NULL,
	[AS_W2_Image] [varchar](1000) COLLATE Latin1_General_CI_AS NULL,
	[AS_W2_Format] [varchar](50) COLLATE Latin1_General_CI_AS NULL,
 CONSTRAINT [PK_tAdSets] PRIMARY KEY CLUSTERED 
(
	[AS_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[tAdSets] TO [WebMaster] AS [dbo]

GO

GRANT INSERT ON [dbo].[tAdSets] TO [WebMaster] AS [dbo]

GO

GRANT SELECT ON [dbo].[tAdSets] TO [WebMaster] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tAdSets] TO [WebMaster] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tAdSets_AS_GUID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAdSets] ADD  CONSTRAINT [DF_tAdSets_AS_GUID]  DEFAULT (newid()) FOR [AS_GUID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tAdSets_AS_Active]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tAdSets] ADD  CONSTRAINT [DF_tAdSets_AS_Active]  DEFAULT ((0)) FOR [AS_Active]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tDataTypes]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tDataTypes](
	[DT_ID] [int] IDENTITY(1,1) NOT NULL,
	[DT_GUID] [uniqueidentifier] NOT NULL,
	[DT_Name] [varchar](50) COLLATE Latin1_General_CI_AS NOT NULL,
 CONSTRAINT [PK_tDataTypes] PRIMARY KEY CLUSTERED 
(
	[DT_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[tDataTypes] TO [WebMaster] AS [dbo]

GO

GRANT INSERT ON [dbo].[tDataTypes] TO [WebMaster] AS [dbo]

GO

GRANT SELECT ON [dbo].[tDataTypes] TO [WebMaster] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tDataTypes] TO [WebMaster] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tDataTypes_DT_GUID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tDataTypes] ADD  CONSTRAINT [DF_tDataTypes_DT_GUID]  DEFAULT (newid()) FOR [DT_GUID]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tDirectories]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tDirectories](
	[D_ID] [int] IDENTITY(1,1) NOT NULL,
	[D_GUID] [uniqueidentifier] NOT NULL,
	[D_Name] [nvarchar](50) COLLATE Latin1_General_CI_AS NOT NULL,
	[D_NameURL] [nvarchar](50) COLLATE Latin1_General_CI_AS NULL,
	[D_Freigabe] [bit] NOT NULL,
	[D_ShowMainMenu] [bit] NOT NULL,
	[D_SubDomain] [bit] NOT NULL,
	[D_SortID] [int] NULL,
	[D_NameHeader] [nvarchar](255) COLLATE Latin1_General_CI_AS NULL,
	[D_HeaderRemoveNumbers] [bit] NOT NULL,
	[D_Header_Image] [nvarchar](900) COLLATE Latin1_General_CI_AS NULL,
	[D_Sitemap] [bit] NOT NULL,
 CONSTRAINT [PK_tDirectories] PRIMARY KEY CLUSTERED 
(
	[D_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[tDirectories] TO [WebMaster] AS [dbo]

GO

GRANT INSERT ON [dbo].[tDirectories] TO [WebMaster] AS [dbo]

GO

GRANT SELECT ON [dbo].[tDirectories] TO [WebMaster] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tDirectories] TO [WebMaster] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tDirectories_D_GUID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tDirectories] ADD  CONSTRAINT [DF_tDirectories_D_GUID]  DEFAULT (newid()) FOR [D_GUID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tDirectories_D_Freigabe]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tDirectories] ADD  CONSTRAINT [DF_tDirectories_D_Freigabe]  DEFAULT ((0)) FOR [D_Freigabe]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tDirectories_D_ShowMainMenu]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tDirectories] ADD  CONSTRAINT [DF_tDirectories_D_ShowMainMenu]  DEFAULT ((1)) FOR [D_ShowMainMenu]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tDirectories_D_SubDomain]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tDirectories] ADD  CONSTRAINT [DF_tDirectories_D_SubDomain]  DEFAULT ((0)) FOR [D_SubDomain]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tDirector__D_Hea__2CF2ADDF]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tDirectories] ADD  DEFAULT ((1)) FOR [D_HeaderRemoveNumbers]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tDirector__D_Sit__0A688BB1]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tDirectories] ADD  DEFAULT ((1)) FOR [D_Sitemap]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tFiles]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tFiles](
	[F_ID] [uniqueidentifier] NOT NULL,
	[F_Name] [varchar](900) COLLATE Latin1_General_CI_AS NOT NULL,
	[F_Remark] [ntext] COLLATE Latin1_General_CI_AS NULL,
	[F_Date] [smalldatetime] NOT NULL,
	[F_Exists] [bit] NOT NULL,
	[F_Name1] [varchar](255) COLLATE Latin1_General_CI_AS NULL,
 CONSTRAINT [PK_tFiles] PRIMARY KEY CLUSTERED 
(
	[F_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[tFiles] TO [WebMaster] AS [dbo]

GO

GRANT INSERT ON [dbo].[tFiles] TO [WebMaster] AS [dbo]

GO

GRANT SELECT ON [dbo].[tFiles] TO [WebMaster] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tFiles] TO [WebMaster] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tFiles_F_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tFiles] ADD  CONSTRAINT [DF_tFiles_F_ID]  DEFAULT (newid()) FOR [F_ID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tFiles_F_Date]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tFiles] ADD  CONSTRAINT [DF_tFiles_F_Date]  DEFAULT (getdate()) FOR [F_Date]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tFiles__F_Exists__571DF1D5]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tFiles] ADD  DEFAULT ((1)) FOR [F_Exists]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tFolder]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tFolder](
	[FO_ID] [uniqueidentifier] NOT NULL,
	[FO_Name] [varchar](900) COLLATE Latin1_General_CI_AS NOT NULL,
	[FO_Exists] [bit] NOT NULL,
	[FO_Name1] [varchar](255) COLLATE Latin1_General_CI_AS NOT NULL,
	[FO_Summary] [bit] NOT NULL,
	[FO_Keywords] [varchar](1000) COLLATE Latin1_General_CI_AS NULL,
	[FO_Description] [varchar](max) COLLATE Latin1_General_CI_AS NULL,
	[FO_MainLink] [bit] NULL,
	[FO_MainLinkSortId] [int] NULL,
	[FO_MainLinkName] [varchar](255) COLLATE Latin1_General_CI_AS NULL,
	[FO_Header_Image] [nvarchar](900) COLLATE Latin1_General_CI_AS NULL,
	[FO_AdSetId] [int] NULL,
 CONSTRAINT [PK_tFolder] PRIMARY KEY CLUSTERED 
(
	[FO_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[tFolder] TO [WebMaster] AS [dbo]

GO

GRANT INSERT ON [dbo].[tFolder] TO [WebMaster] AS [dbo]

GO

GRANT SELECT ON [dbo].[tFolder] TO [WebMaster] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tFolder] TO [WebMaster] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_Table_1_F_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tFolder] ADD  CONSTRAINT [DF_Table_1_F_ID]  DEFAULT (newid()) FOR [FO_ID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tFolder__FO_Summ__5CA1C101]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tFolder] ADD  DEFAULT ((0)) FOR [FO_Summary]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tFolder__F_MainL__0B5CAFEA]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tFolder] ADD  DEFAULT ((0)) FOR [FO_MainLink]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tFolder__FO_AdSe__0E391C95]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tFolder] ADD  DEFAULT ((0)) FOR [FO_AdSetId]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tImages]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tImages](
	[I_ID] [int] IDENTITY(1,1) NOT NULL,
	[I_GUID] [uniqueidentifier] NOT NULL,
	[I_Name] [nvarchar](255) COLLATE Latin1_General_CI_AS NOT NULL,
	[I_Path] [nvarchar](900) COLLATE Latin1_General_CI_AS NOT NULL,
	[I_Width] [int] NULL,
	[I_Height] [int] NULL,
	[I_Thumbnail] [bit] NULL,
	[I_TargetPath] [nvarchar](900) COLLATE Latin1_General_CI_AS NULL,
	[I_SlideShow] [bit] NULL,
	[I_SubTitle] [nvarchar](max) COLLATE Latin1_General_CI_AS NULL,
	[I_TargetDir] [nvarchar](900) COLLATE Latin1_General_CI_AS NULL,
 CONSTRAINT [PK_tImages] PRIMARY KEY CLUSTERED 
(
	[I_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[tImages] TO [WebMaster] AS [dbo]

GO

GRANT INSERT ON [dbo].[tImages] TO [WebMaster] AS [dbo]

GO

GRANT SELECT ON [dbo].[tImages] TO [WebMaster] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tImages] TO [WebMaster] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tImages_I_GUID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tImages] ADD  CONSTRAINT [DF_tImages_I_GUID]  DEFAULT (newid()) FOR [I_GUID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tImages__I_Thumb__45F365D3]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tImages] ADD  CONSTRAINT [DF__tImages__I_Thumb__45F365D3]  DEFAULT ((1)) FOR [I_Thumbnail]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tImages_I_SlideShow]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tImages] ADD  CONSTRAINT [DF_tImages_I_SlideShow]  DEFAULT ((0)) FOR [I_SlideShow]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tImportseiten]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tImportseiten](
	[I_ID] [varchar](50) COLLATE Latin1_General_CI_AS NOT NULL,
	[I_Title] [varchar](max) COLLATE Latin1_General_CI_AS NOT NULL,
	[I_Keywords] [varchar](255) COLLATE Latin1_General_CI_AS NOT NULL,
	[I_LinkInfo] [varchar](max) COLLATE Latin1_General_CI_AS NULL,
	[I_LastChange] [smalldatetime] NOT NULL,
	[I_RelatedID] [varchar](100) COLLATE Latin1_General_CI_AS NULL,
	[I_SubLinks] [bit] NOT NULL,
	[I_SortID] [int] NOT NULL,
	[I_Sitemap] [bit] NOT NULL,
	[I_CMS_ID] [int] NULL,
	[I_CMS_RelatedID] [int] NULL,
	[I_Inhalt] [varchar](max) COLLATE Latin1_General_CI_AS NULL,
	[I_Url] [varchar](255) COLLATE Latin1_General_CI_AS NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[tImportseiten] TO [WebMaster] AS [dbo]

GO

GRANT INSERT ON [dbo].[tImportseiten] TO [WebMaster] AS [dbo]

GO

GRANT SELECT ON [dbo].[tImportseiten] TO [WebMaster] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tImportseiten] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tLastChanges]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tLastChanges](
	[O_ID] [uniqueidentifier] NOT NULL,
	[O_O_ID] [uniqueidentifier] NOT NULL,
	[O_Date] [datetime] NOT NULL,
 CONSTRAINT [PK_tLastChanges] PRIMARY KEY CLUSTERED 
(
	[O_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[tLastChanges] TO [WebMaster] AS [dbo]

GO

GRANT INSERT ON [dbo].[tLastChanges] TO [WebMaster] AS [dbo]

GO

GRANT SELECT ON [dbo].[tLastChanges] TO [WebMaster] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tLastChanges] TO [WebMaster] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tLastChanges_O_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tLastChanges] ADD  CONSTRAINT [DF_tLastChanges_O_ID]  DEFAULT (newid()) FOR [O_ID]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tMasterPages]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tMasterPages](
	[MP_ID] [int] IDENTITY(1,1) NOT NULL,
	[MP_GUID] [uniqueidentifier] NOT NULL,
	[MP_Name] [nvarchar](255) COLLATE Latin1_General_CI_AS NOT NULL,
	[MP_Header] [nvarchar](2000) COLLATE Latin1_General_CI_AS NULL,
	[MP_Rows] [nvarchar](2000) COLLATE Latin1_General_CI_AS NULL,
	[MP_Footer] [nvarchar](2000) COLLATE Latin1_General_CI_AS NULL,
 CONSTRAINT [PK_tMasterPages] PRIMARY KEY CLUSTERED 
(
	[MP_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[tMasterPages] TO [WebMaster] AS [dbo]

GO

GRANT INSERT ON [dbo].[tMasterPages] TO [WebMaster] AS [dbo]

GO

GRANT SELECT ON [dbo].[tMasterPages] TO [WebMaster] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tMasterPages] TO [WebMaster] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tMasterPages_MP_GUID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tMasterPages] ADD  CONSTRAINT [DF_tMasterPages_MP_GUID]  DEFAULT (newid()) FOR [MP_GUID]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tMasterPagesFields]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tMasterPagesFields](
	[F_ID] [int] IDENTITY(1,1) NOT NULL,
	[F_GUID] [uniqueidentifier] NOT NULL,
	[F_DT_ID] [int] NOT NULL,
	[F_Name] [nvarchar](255) COLLATE Latin1_General_CI_AS NOT NULL,
	[F_MP_ID] [int] NULL,
 CONSTRAINT [PK_tMasterPagesFields] PRIMARY KEY CLUSTERED 
(
	[F_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[tMasterPagesFields] TO [WebMaster] AS [dbo]

GO

GRANT INSERT ON [dbo].[tMasterPagesFields] TO [WebMaster] AS [dbo]

GO

GRANT SELECT ON [dbo].[tMasterPagesFields] TO [WebMaster] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tMasterPagesFields] TO [WebMaster] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tMasterPagesFields_F_GUID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tMasterPagesFields] ADD  CONSTRAINT [DF_tMasterPagesFields_F_GUID]  DEFAULT (newid()) FOR [F_GUID]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tLastChanges]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tLastChanges](
	[O_ID] [uniqueidentifier] NOT NULL,
	[O_O_ID] [uniqueidentifier] NOT NULL,
	[O_Date] [datetime] NOT NULL,
 CONSTRAINT [PK_tLastChanges] PRIMARY KEY CLUSTERED 
(
	[O_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[tLastChanges] TO [WebMaster] AS [dbo]

GO

GRANT INSERT ON [dbo].[tLastChanges] TO [WebMaster] AS [dbo]

GO

GRANT SELECT ON [dbo].[tLastChanges] TO [WebMaster] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tLastChanges] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tPages]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tPages](
	[P_ID] [int] IDENTITY(1,1) NOT NULL,
	[P_GUID] [uniqueidentifier] NOT NULL,
	[P_P_ID] [int] NOT NULL,
	[P_Name] [nvarchar](500) COLLATE Latin1_General_CI_AS NULL,
	[P_Author] [nvarchar](255) COLLATE Latin1_General_CI_AS NULL,
	[P_Description] [varchar](max) COLLATE Latin1_General_CI_AS NULL,
	[P_Keywords] [nvarchar](255) COLLATE Latin1_General_CI_AS NULL,
	[P_SortID] [int] NULL,
	[P_NameURL] [nchar](50) COLLATE Latin1_General_CI_AS NULL,
	[P_Type] [char](1) COLLATE Latin1_General_CI_AS NOT NULL,
	[P_URL] [varchar](255) COLLATE Latin1_General_CI_AS NULL,
	[P_MP_ID] [int] NULL,
	[P_Sitemap] [bit] NOT NULL,
	[P_SitemapKey] [nvarchar](255) COLLATE Latin1_General_CI_AS NULL,
	[p_content] [nvarchar](max) COLLATE Latin1_General_CI_AS NULL,
	[P_TitleURL] [varchar](255) COLLATE Latin1_General_CI_AS NULL,
	[P_Header_Image] [nvarchar](900) COLLATE Latin1_General_CI_AS NULL,
	[P_Sitemap_PRIO] [float] NOT NULL,
	[P_Sitemap_FREQ] [varchar](50) COLLATE Latin1_General_CI_AS NOT NULL,
	[P_SourceID] [varchar](100) COLLATE Latin1_General_CI_AS NULL,
	[P_SubLinks] [bit] NOT NULL,
	[P_AdSet_ID] [int] NULL,
 CONSTRAINT [PK_tPages] PRIMARY KEY CLUSTERED 
(
	[P_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[tPages] TO [WebMaster] AS [dbo]

GO

GRANT INSERT ON [dbo].[tPages] TO [WebMaster] AS [dbo]

GO

GRANT SELECT ON [dbo].[tPages] TO [WebMaster] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tPages] TO [WebMaster] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tLastChanges_O_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tLastChanges] ADD  CONSTRAINT [DF_tLastChanges_O_ID]  DEFAULT (newid()) FOR [O_ID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_TPages_P_GUID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tPages] ADD  CONSTRAINT [DF_TPages_P_GUID]  DEFAULT (newid()) FOR [P_GUID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tPages__P_Type__0DAF0CB0]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tPages] ADD  CONSTRAINT [DF__tPages__P_Type__0DAF0CB0]  DEFAULT ('P') FOR [P_Type]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tPages_P_Sitemap]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tPages] ADD  CONSTRAINT [DF_tPages_P_Sitemap]  DEFAULT ((0)) FOR [P_Sitemap]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tPages_P_Sitemap_PRIO]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tPages] ADD  CONSTRAINT [DF_tPages_P_Sitemap_PRIO]  DEFAULT ((0.1)) FOR [P_Sitemap_PRIO]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tPages_P_Sitemap_FREQ]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tPages] ADD  CONSTRAINT [DF_tPages_P_Sitemap_FREQ]  DEFAULT ('weekly') FOR [P_Sitemap_FREQ]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__tPages__P_SubLin__0B91BA14]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tPages] ADD  DEFAULT ((1)) FOR [P_SubLinks]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tPagesFields]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tPagesFields](
	[PF_ID] [int] IDENTITY(1,1) NOT NULL,
	[PF_GUID] [uniqueidentifier] NOT NULL,
	[PF_F_ID] [int] NOT NULL,
	[PF_String] [nvarchar](2000) COLLATE Latin1_General_CI_AS NULL,
	[PF_P_ID] [int] NOT NULL,
	[PF_Number] [real] NULL,
	[PF_Boolean] [bit] NULL,
	[PF_Date] [datetime] NULL,
	[PF_DS_ID] [int] NOT NULL,
	[PF_ContentFinale] [nvarchar](2000) COLLATE Latin1_General_CI_AS NULL,
 CONSTRAINT [PK_tPagesFields] PRIMARY KEY CLUSTERED 
(
	[PF_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[tPagesFields] TO [WebMaster] AS [dbo]

GO

GRANT INSERT ON [dbo].[tPagesFields] TO [WebMaster] AS [dbo]

GO

GRANT SELECT ON [dbo].[tPagesFields] TO [WebMaster] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tPagesFields] TO [WebMaster] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tPagesFields_PF_GUID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tPagesFields] ADD  CONSTRAINT [DF_tPagesFields_PF_GUID]  DEFAULT (newid()) FOR [PF_GUID]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tPagesLinks]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tPagesLinks](
	[PL_ID] [int] IDENTITY(1,1) NOT NULL,
	[PL_GUID] [uniqueidentifier] NOT NULL,
	[PL_From_ID] [int] NOT NULL,
	[PL_To_ID] [int] NOT NULL,
	[PL_BiDirectional] [bit] NOT NULL,
	[PL_SortID] [int] NOT NULL,
 CONSTRAINT [PK_tPagesLinks] PRIMARY KEY CLUSTERED 
(
	[PL_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[tPagesLinks] TO [WebMaster] AS [dbo]

GO

GRANT INSERT ON [dbo].[tPagesLinks] TO [WebMaster] AS [dbo]

GO

GRANT SELECT ON [dbo].[tPagesLinks] TO [WebMaster] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tPagesLinks] TO [WebMaster] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tPagesLinks_PL_GUID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tPagesLinks] ADD  CONSTRAINT [DF_tPagesLinks_PL_GUID]  DEFAULT (newid()) FOR [PL_GUID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tPagesLinks_PL_BiDirectional]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tPagesLinks] ADD  CONSTRAINT [DF_tPagesLinks_PL_BiDirectional]  DEFAULT ((0)) FOR [PL_BiDirectional]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tPagesPrepare]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tPagesPrepare](
	[PP_ID] [uniqueidentifier] NOT NULL,
	[PP_P_ID] [int] NOT NULL,
	[PP_ContentFinale] [nvarchar](max) COLLATE Latin1_General_CI_AS NULL,
 CONSTRAINT [PK_tPagesPrepare] PRIMARY KEY CLUSTERED 
(
	[PP_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[tPagesPrepare] TO [WebMaster] AS [dbo]

GO

GRANT INSERT ON [dbo].[tPagesPrepare] TO [WebMaster] AS [dbo]

GO

GRANT SELECT ON [dbo].[tPagesPrepare] TO [WebMaster] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tPagesPrepare] TO [WebMaster] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tPagesPrepare_PP_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tPagesPrepare] ADD  CONSTRAINT [DF_tPagesPrepare_PP_ID]  DEFAULT (newid()) FOR [PP_ID]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tRemarks]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[tRemarks](
	[R_ID] [uniqueidentifier] NOT NULL,
	[R_File] [varchar](900) COLLATE Latin1_General_CI_AS NOT NULL,
	[R_Remark] [ntext] COLLATE Latin1_General_CI_AS NULL,
 CONSTRAINT [PK_tRemarks] PRIMARY KEY CLUSTERED 
(
	[R_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[tRemarks] TO [WebMaster] AS [dbo]

GO

GRANT INSERT ON [dbo].[tRemarks] TO [WebMaster] AS [dbo]

GO

GRANT SELECT ON [dbo].[tRemarks] TO [WebMaster] AS [dbo]

GO

GRANT UPDATE ON [dbo].[tRemarks] TO [WebMaster] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_tRemarks_R_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[tRemarks] ADD  CONSTRAINT [DF_tRemarks_R_ID]  DEFAULT (newid()) FOR [R_ID]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[GetSetting]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[GetSetting] AS' 
END

GO


ALTER PROCEDURE [dbo].[GetSetting](@Key varchar(255))
AS SELECT     Value
FROM         dbo.Settings WITH (noLock)
WHERE     (sKey = @Key)


GO

GRANT EXECUTE ON [dbo].[GetSetting] TO [public] AS [dbo]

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

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAdset_Replace]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAdset_Replace] AS' 
END

GO


ALTER proc [dbo].[spAdset_Replace]
@Old int, @New int
/*


© 2019 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted



update tPages set P_AdSet_ID=@New where P_AdSet_ID=@Old

update tFolder set FO_AdSetID=@New where FO_AdSetID=@Old

delete from tAdsets where AS_ID=@Old



GO

GRANT EXECUTE ON [dbo].[spAdset_Replace] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAdSets_Fetch]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAdSets_Fetch] AS' 
END

GO


ALTER proc [dbo].[spAdSets_Fetch]
@AS_ID int
/*


© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

SELECT [AS_ID]
      ,[AS_Name]
      ,[AS_GUID]
      ,[AS_Active]
      ,[AS_W1_Url]
      ,[AS_W1_Image]
      ,[AS_W1_Format]
      ,[AS_W2_Url]
      ,[AS_W2_Image]
      ,[AS_W2_Format]
  FROM [dbo].[tAdSets]
where AS_ID=@AS_ID






GO

GRANT EXECUTE ON [dbo].[spAdSets_Fetch] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAdsets_FetchAll]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAdsets_FetchAll] AS' 
END

GO


ALTER proc [dbo].[spAdsets_FetchAll]

/*


© 2019 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

select *
from dbo.tAdSets
where AS_Active=1



GO

GRANT EXECUTE ON [dbo].[spAdsets_FetchAll] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spAdSets_FetchIds]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spAdSets_FetchIds] AS' 
END

GO


ALTER proc [dbo].[spAdSets_FetchIds]
/*


© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

select AS_ID
from tAdsets
where AS_Active=1
order by AS_ID



GO

GRANT EXECUTE ON [dbo].[spAdSets_FetchIds] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER OFF

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spDirectories_CheckDirectories]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spDirectories_CheckDirectories] AS' 
END

GO


ALTER proc [dbo].[spDirectories_CheckDirectories]
@CheckDir varchar(255)
/*
Prüfe, ob Verzeichnis ein Bildarchiv ist

© 2009 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

declare @Dir varchar(255)

select @Dir=[value]
from settings
where skey='Web_TargetPath'

if right(@Dir,1)<>'\' set @Dir = @Dir+'\'
if right(@CheckDir,1)<>'\' set @CheckDir = @CheckDir+'\'

if exists (select * from tdirectories where @Dir+D_Name+'\'=@CheckDir)
select 1
else
select 0




GO

GRANT EXECUTE ON [dbo].[spDirectories_CheckDirectories] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spDirectories_MitFreigabe]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spDirectories_MitFreigabe] AS' 
END

GO


ALTER proc [dbo].[spDirectories_MitFreigabe]
/*
Freigegebene Verzeichnisse ermitteln

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

begin try

	select * 
	from tdirectories 
	where d_freigabe=1

end try
begin catch
	declare @Mail varchar(255), @MailMsg varchar(max)

	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
	print @MailMsg
	
	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
end catch



GO

GRANT EXECUTE ON [dbo].[spDirectories_MitFreigabe] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spDirectoriesList]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spDirectoriesList] AS' 
END

GO

ALTER proc [dbo].[spDirectoriesList]
as

select *
from tdirectories
where d_freigabe=1

GO

GRANT EXECUTE ON [dbo].[spDirectoriesList] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spDirectoriesListURL]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spDirectoriesListURL] AS' 
END

GO


ALTER proc [dbo].[spDirectoriesListURL]
as

select *
from tdirectories
where d_freigabe=1 and d_showmainmenu=1




GO

GRANT EXECUTE ON [dbo].[spDirectoriesListURL] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spFiles_GetName1]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spFiles_GetName1] AS' 
END

GO


ALTER proc [dbo].[spFiles_GetName1]
@F varchar(900)
/*


© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

begin try

	select F_Name1	from tFiles where f_Name=@F

end try
begin catch
	declare @Mail varchar(255), @MailMsg varchar(max)

	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
	print @MailMsg
	
	--exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
end catch



GO

GRANT EXECUTE ON [dbo].[spFiles_GetName1] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spFilesUpdate]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spFilesUpdate] AS' 
END

GO

ALTER proc [dbo].[spFilesUpdate]
@F varchar(900), @D datetime, @N varchar(255)
/*
Datei registrieren
1) Neu angelegt: heutiges Datum
2) Nach letzter Übertragung geändert: Setze Datum auf LastModified-Date
*/
as

declare @DA datetime

set @DA = getdate()

if exists (select * from tfiles where f_name=@F)
begin
		update tFiles 
		set F_exists=1, f_date=@D
		where f_name=@F and f_date<@D

		if @@rowcount=0
		begin
			update tFiles 
			set F_exists=1
			where f_name=@F
		end

end
else
begin
		insert into tFiles(f_name, f_exists,  f_date, f_Name1)
		select @F, 1, @DA, replace(replace(replace(replace(@N, '_',' '),'.png', ''), '.jpg', ''), '.gif','')

end


select F_Name1	from tFiles where f_Name=@F

GO

GRANT EXECUTE ON [dbo].[spFilesUpdate] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spFilesUpdateEnd]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spFilesUpdateEnd] AS' 
END

GO

ALTER proc [dbo].[spFilesUpdateEnd]
as


delete from tFiles where f_exists=0

delete from tFolder where fo_exists=0






GO

GRANT EXECUTE ON [dbo].[spFilesUpdateEnd] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spFilesUpdateStart]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spFilesUpdateStart] AS' 
END

GO

ALTER proc [dbo].[spFilesUpdateStart]
/*
Ermittlung der zu übertragenden Dateien vorbereiten
*/
as


update tFiles set F_Exists= 0

update tFolder set FO_Exists= 0




GO

GRANT EXECUTE ON [dbo].[spFilesUpdateStart] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spFolder_Fetch]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spFolder_Fetch] AS' 
END

GO


ALTER proc [dbo].[spFolder_Fetch]
@F varchar(900)
/*
Hole Anzeigename für eine Datei

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

begin try

	declare @home nvarchar(900)

	select @Home=cast([value] as nvarchar(900)) from dbo.settings where skey='Web_TargetPath'

	if right(@Home, 1)<>'\' set @Home=@Home+'\'

	
	
	select f.*, isnull(f.FO_Header_Image, d.D_Header_Image) as HeaderImage
	from tFolder f,  tDirectories d
	WHERE f.FO_Name LIKE @Home+d.D_Name+'%'
		AND FO_Name=@F

end try
begin catch
	declare @Mail varchar(255), @MailMsg varchar(max)

	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
	print @MailMsg
	
	--exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
end catch




GO

GRANT EXECUTE ON [dbo].[spFolder_Fetch] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spFolder_GetName1]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spFolder_GetName1] AS' 
END

GO


ALTER proc [dbo].[spFolder_GetName1]
@F varchar(900)
/*
Hole Anzeigename für eine Datei

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

begin try

	select FO_Name1	from tFolder where FO_Name=@F

end try
begin catch
	declare @Mail varchar(255), @MailMsg varchar(max)

	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
	print @MailMsg
	
	--exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
end catch



GO

GRANT EXECUTE ON [dbo].[spFolder_GetName1] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spFolder_GetName2]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spFolder_GetName2] AS' 
END

GO


ALTER proc [dbo].[spFolder_GetName2]
@F varchar(900)
/*
Hole name für eine Datei

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

begin try

	select isnull(FO_MainLinkName, FO_Name1) as FO_Name1	from tFolder where FO_Name=@F

end try
begin catch
	declare @Mail varchar(255), @MailMsg varchar(max)

	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
	print @MailMsg
	
	--exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
end catch



GO

GRANT EXECUTE ON [dbo].[spFolder_GetName2] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spFolder_New]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spFolder_New] AS' 
END

GO


ALTER proc [dbo].[spFolder_New]
@F varchar(900), @N varchar(255)
/*


© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

begin try

	if exists (select * from tfolder where FO_Name=@F)
	begin
		update tFolder
		set FO_Exists=1
		where  FO_Name=@F
	end
	else
	begin
		insert into tFolder(FO_name, FO_Exists, FO_Name1)
		select @F, 1, @N
	
	end
end try
begin catch
	declare @Mail varchar(255), @MailMsg varchar(max)

	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
	print @MailMsg
	
	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
end catch



GO

GRANT EXECUTE ON [dbo].[spFolder_New] TO [WebMaster] AS [dbo]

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

update [dbo].[tFiles]
set [F_Name]=replace([F_Name], @OldPath, @NewPath)

update [dbo].[tFolder]
set [FO_Name]=replace([FO_Name], @OldPath, @NewPath)

update [dbo].[tFolder]
set [FO_Header_Image]=replace([FO_Header_Image], @OldPath, @NewPath)


update [dbo].[tImages]
set [I_Path]=replace([I_Path], @OldPath, @NewPath)

update [dbo].[tImages]
set [I_TargetPath]=replace([I_TargetPath], @OldPath, @NewPath)

update [dbo].[tImages]
set [I_TargetDir]=replace([I_TargetDir], @OldPath, @NewPath)

update [dbo].[tPages]
set [P_Header_Image]=replace([P_Header_Image], @OldPath, @NewPath)

-- exec dbo.spHELP_Migration_ChangePaths '\\alterserver\freigabe', '\\neuerserver\freigabe'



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

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spImages_CheckNeeded]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spImages_CheckNeeded] AS' 
END

GO


ALTER proc [dbo].[spImages_CheckNeeded]
@Name varchar(255)
/*
Prüfe, ob Bild in Datenbank verwendet wird

© 2010 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

declare @Search varchar(255)

set @Search = '%'+@Name+'%'

if exists (select * from timages where i_path like @Search)
begin
	select 1 as Erg
	return
end 

if exists (select * from tpages where p_content like @Search)
begin
	select 1 as Erg
	return
end 

select 0 as Erg





GO

GRANT EXECUTE ON [dbo].[spImages_CheckNeeded] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spImages_Exists]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spImages_Exists] AS' 
END

GO


ALTER proc [dbo].[spImages_Exists]
@TargetPath nvarchar(900)
/*
Prüfe, ob Bild bereits registriert ist

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

begin try

	if exists (select * from dbo.tImages where I_TargetPath=@TargetPath)
		select 1 as Erg
	else
		select 0 as Erg

end try
begin catch
	declare @Mail varchar(255), @MailMsg varchar(max)

	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
	print @MailMsg
	
	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
end catch



GO

GRANT EXECUTE ON [dbo].[spImages_Exists] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spImages_GetData]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spImages_GetData] AS' 
END

GO


ALTER proc [dbo].[spImages_GetData]
@TargetPath nvarchar(900)
/*
Daten für Bild über Pfad suchen

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

begin try

	select *
	from tImages
	where I_TargetPath=@TargetPath
	order by I_Name

end try
begin catch
	declare @Mail varchar(255), @MailMsg varchar(max)

	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
	print @MailMsg
	
	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
end catch



GO

GRANT EXECUTE ON [dbo].[spImages_GetData] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spImages_GetDataByFolder]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spImages_GetDataByFolder] AS' 
END

GO


ALTER proc [dbo].[spImages_GetDataByFolder]
@Path nvarchar(900)
/*
Bilder für SlideShow ermitteln

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

begin try

	if right(@Path,1)<>'\' set @Path = @Path+'\'

	select *
	from tImages
	where I_TargetDir = @Path
		order by I_Name

end try
begin catch
	declare @Mail varchar(255), @MailMsg varchar(max)

	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
	print @MailMsg
	
	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
end catch



GO

GRANT EXECUTE ON [dbo].[spImages_GetDataByFolder] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spImages_GetDataBySourcePath]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spImages_GetDataBySourcePath] AS' 
END

GO


ALTER proc [dbo].[spImages_GetDataBySourcePath]
@SourcePath nvarchar(900)
/*
Daten für Bild über Source-Pfad suchen

© 2019 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

begin try

	select *
	from tImages
	where I_Path=@SourcePath

end try
begin catch
	declare @Mail varchar(255), @MailMsg varchar(max)

	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
	print @MailMsg
	
	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
end catch





GO

GRANT EXECUTE ON [dbo].[spImages_GetDataBySourcePath] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spImages_GetNewHeaderImages]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spImages_GetNewHeaderImages] AS' 
END

GO


ALTER proc [dbo].[spImages_GetNewHeaderImages]
/*
Header-Bilder erfassen

© 2019 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted


declare  @Images table (I_Path nvarchar(900))

insert into @Images(I_Path)
select P_header_Image
from tPages 
where isnull(P_header_Image,'')<>''
group by P_header_Image

insert into @Images(I_Path)
select D_header_Image
from tDirectories d left join @Images i
	ON d.D_header_Image=i.I_Path
where isnull(D_header_Image,'')<>''
	AND i.I_Path IS NULL
group by D_header_Image
 

select n.I_Path
FROM @Images n LEFT JOIn tImages i
	ON n.I_Path=i.I_Path
WHERE i.I_Path IS NULL



GO

GRANT EXECUTE ON [dbo].[spImages_GetNewHeaderImages] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spImages_New]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spImages_New] AS' 
END

GO


ALTER proc [dbo].[spImages_New]
	@I_GUID uniqueidentifier
	, @I_Name nvarchar(255)
	,@I_Path nvarchar(900)
   ,@I_Width int
   ,@I_Height int
   ,@I_Thumbnail bit
   ,@I_TargetPath nvarchar(900)
   ,@I_SlideShow bit
   ,@I_SubTitle nvarchar(max)
/*


© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

begin try

	INSERT INTO [dbo].[tImages]
           ([I_GUID]
           ,[I_Name]
           ,[I_Path]
           ,[I_Width]
           ,[I_Height]
           ,[I_Thumbnail]
           ,[I_TargetPath]
           ,[I_SlideShow]
           ,[I_SubTitle])
     VALUES
           (@I_GUID
           ,@I_Name
           ,@I_Path
           ,@I_Width
           ,@I_Height
           ,@I_Thumbnail
           ,@I_TargetPath
           ,@I_SlideShow
           ,@I_SubTitle)

end try
begin catch
	declare @Mail varchar(255), @MailMsg varchar(max)

	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
	print @MailMsg
	
	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
end catch



GO

GRANT EXECUTE ON [dbo].[spImages_New] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spImages_NoThumbs]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spImages_NoThumbs] AS' 
END

GO


ALTER proc [dbo].[spImages_NoThumbs]
/*
Überflüssige Thumbs löschen

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

begin try

	select I_TargetPath
	from tImages
	where I_Path=I_TargetPath
		and I_Thumbnail=0

end try
begin catch
	declare @Mail varchar(255), @MailMsg varchar(max)

	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
	print @MailMsg
	
	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
end catch



GO

GRANT EXECUTE ON [dbo].[spImages_NoThumbs] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spImages_Prepare]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spImages_Prepare] AS' 
END

GO


ALTER proc [dbo].[spImages_Prepare]
/*
Bilder vorbereiten

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

begin try

	declare @Source nvarchar(900), @Target nvarchar(900)
	
	select @Source=CAST(value as nvarchar(900))+'\Images\' from dbo.Settings where sKey='Web_MasterPath'
	
	select @Target=CAST(value as nvarchar(900))+'\Images\' from dbo.Settings where sKey='Web_TargetPath'

	update tImages set I_Thumbnail=0 where I_Thumbnail is null
	
	update tImages set I_SlideShow=0 where I_SlideShow is null
	
	update tImages set I_TargetPath=REPLACE(I_Path, @Source, @Target) where I_TargetPath is null
	
	update tImages 
	set I_TargetDir = LEFT(I_TargetPath, LEN(I_TargetPath) - charindex('\',reverse(I_TargetPath),1) + 1)
	where I_TargetDir is null
	
	--update tImages set I_SubTitle=REPLACE(REPLACE(REPLACE(REPLACE(I_name, '_',' '), '.png', ''), '.jpg', ''), '.gif', '') where I_SubTitle is null
	

end try
begin catch
	declare @Mail varchar(255), @MailMsg varchar(max)

	--select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

	--set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
	--print @MailMsg
	
	--exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
end catch






GO

GRANT EXECUTE ON [dbo].[spImages_Prepare] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spImages_SlideShow]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spImages_SlideShow] AS' 
END

GO


ALTER proc [dbo].[spImages_SlideShow]
@Path nvarchar(900)
/*
Bilder für SlideShow ermitteln

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

begin try

	if right(@Path,1)<>'\' set @Path = @Path+'\'

	select *
	from tImages
	where I_TargetDir = @Path
		and I_SlideShow=1
		order by I_Name

end try
begin catch
	declare @Mail varchar(255), @MailMsg varchar(max)

	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
	print @MailMsg
	
	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
end catch



GO

GRANT EXECUTE ON [dbo].[spImages_SlideShow] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spImages_ToCheck]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spImages_ToCheck] AS' 
END

GO


ALTER proc [dbo].[spImages_ToCheck]
/*
Bilder, deren Existenz geprüft werden muss

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

begin try

	SELECT [I_ID]
		  ,[I_Path]
		  , I_TargetPath
		  , I_Thumbnail
		  , I_Width
		  , I_Height
		  , I_Name
	FROM [dbo].[tImages]
	ORDER BY I_ID

end try
begin catch
	declare @Mail varchar(255), @MailMsg varchar(max)

	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
	print @MailMsg
	
	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
end catch





GO

GRANT EXECUTE ON [dbo].[spImages_ToCheck] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spImages_ToCopy]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spImages_ToCopy] AS' 
END

GO


ALTER proc [dbo].[spImages_ToCopy]

/*
Bilder, die kopiert werden müssen

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

begin try

	SELECT [I_ID]
		  ,[I_GUID]
		  ,[I_Name]
		  ,[I_Path]
		  ,[I_Width]
		  ,[I_Height]
		  ,[I_Thumbnail]
		  ,[I_TargetPath]
		  ,[I_SlideShow]
	  FROM [dbo].[tImages]
	  WHERE isnull(I_Path,'')<>isnull(I_TargetPath,'')
	  ORDER BY I_ID

end try
begin catch
	declare @Mail varchar(255), @MailMsg varchar(max)

	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
	print @MailMsg
	
	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
end catch




GO

GRANT EXECUTE ON [dbo].[spImages_ToCopy] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spImagesCopy]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spImagesCopy] AS' 
END

GO



ALTER proc [dbo].[spImagesCopy]
as

select *
from timages
order by i_id





GO

GRANT EXECUTE ON [dbo].[spImagesCopy] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spImportExterneSeiten]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spImportExterneSeiten] AS' 
END

GO


ALTER proc [dbo].[spImportExterneSeiten]

/*
Externe Seiten importieren

© 2009 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


--set nocount on
set transaction isolation level read uncommitted


-- Nicht mehr vorhandene Seiten löschen
if exists (select * from timportseiten)
delete from tPages
where p_sourceid is not null
	and not exists (select * from timportseiten where i_id=p_sourceid)

-- prüfe, ob Seite bereits importiert wurde
update timportseiten
set I_CMS_ID=P_ID
from timportseiten i inner join tPages p
	on i.i_id=p.p_sourceid
	

-- Vorhandene Seiten updaten (ohne Inhalt)
update tPages
set P_name=cast(I_Title as nvarchar(500))
	, P_keywords=I_keywords
	, P_SortID=I_SortID
	, P_Sitemap=I_Sitemap
	, P_SubLinks=I_SubLinks
	, P_URL=I_Url
	, P_TitleURL=I_LinkInfo
from timportseiten i inner join tPages p
	on i.i_id=p.p_sourceid

-- Neue Seiten hinzufügen
insert into tPages(P_SourceID, P_Name, P_Keywords, P_Content, P_SortID, P_Sitemap, P_P_ID, P_TitleURL, P_Url, P_SubLinks)
select I_ID, cast(I_Title as nvarchar(500)), I_keywords, I_Inhalt, I_SortID, I_Sitemap, -1, I_LinkInfo, I_Url, I_SubLinks
from timportseiten i left join tPages p
	on i.i_id=p.p_sourceid
where p.p_id is null

-- prüfe, ob Seite bereits importiert wurde
update timportseiten
set I_CMS_ID=P_ID
from timportseiten i inner join tPages p
	on i.i_id=p.p_sourceid

-- Seitenzugehörigkeit ermitteln
update timportseiten
set I_CMS_RelatedID=i.I_CMS_ID
from timportseiten inner join timportseiten i
	on timportseiten.I_RelatedID=i.I_ID

update timportseiten
set I_CMS_RelatedID=1
from timportseiten 
where I_RelatedID='0'

update timportseiten
set I_CMS_RelatedID=-1
from timportseiten 
where I_RelatedID='X'

-- Links austauschen
declare @Alt varchar(255), @neu varchar(255)


DECLARE UC CURSOR FOR
SELECT I_ID, isnull(min(I_Url), 'p'+cast(min(I_CMS_ID) as varchar(25))+'.htm')
FROM timportseiten
where I_CMS_ID<>1
group by I_ID

OPEN UC

FETCH NEXT FROM UC
INTO @Alt, @Neu

WHILE (@@FETCH_STATUS = 0)
BEGIN

	update tImportseiten
	set I_Inhalt=replace(replace(I_Inhalt, 'a'+@Alt+'.htm', @Neu), @Alt+'.htm', @Neu)
	where I_Inhalt like '%'+@Alt+'.htm%'

    FETCH NEXT FROM UC
    INTO @Alt, @Neu
END

CLOSE UC

DEALLOCATE UC




-- Inhalt aktualisieren (mit korrigierten URL)
update tPages
set P_Content=I_Inhalt, P_P_ID=I_CMS_RelatedID, P_TitleURL=I_LinkInfo
from timportseiten i inner join tPages p
	on i.i_id=p.p_sourceid




GO

GRANT EXECUTE ON [dbo].[spImportExterneSeiten] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spImportPages]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spImportPages] AS' 
END

GO


ALTER proc [dbo].[spImportPages]
@I_ID varchar(50),
@I_Title varchar(max),
@I_Keywords varchar(255),
@I_LinkInfo varchar(255),
@I_Inhalt varchar(max),
@I_LastChange smalldatetime,
@I_RelatedID varchar(50),
@I_SubLinks tinyint,
@I_SortID int,
@I_Sitemap tinyint,
@I_URl varchar(255)=null
/*
Seitenimport aus externen Systemen

© 2009 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted


INSERT INTO [dbo].[tImportseiten]
           ([I_ID]
           ,[I_Title]
           ,[I_Keywords]
           ,[I_LinkInfo]
			, I_Inhalt
           ,[I_LastChange]
           ,[I_RelatedID]
           ,[I_SubLinks]
           ,[I_SortID]
           ,[I_Sitemap]
           , I_Url)
     VALUES
           (@I_ID
           ,@I_Title
           ,@I_Keywords
           ,@I_LinkInfo
			, @I_inhalt
           ,@I_LastChange
           ,@I_RelatedID
           ,@I_SubLinks
           ,isnull(@I_SortID,0)
           ,@I_Sitemap
           , @I_Url)




GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER OFF

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spImportPrepare]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spImportPrepare] AS' 
END

GO


ALTER proc [dbo].[spImportPrepare]

/*
Importe individuell vorbereiten

© 2009 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

update tImportseiten
set I_SubLinks=0
where I_ID like 'r[0-9]%'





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

ALTER   procedure [dbo].[spMAIL_New]
@TO varchar(4000), 
@Subject varchar(255), 
@Msg text, 
@Q varchar(1000)=null, 
@Delimiter varchar(5)=null, 
@NoHeader bit=null
/*
Mailversand
*/
as

--declare @H varchar(5)

--if @delimiter is null set @Delimiter=''

--if @NoHeader=1 set @H='FALSE' else set @H='TRUE'

--insert into bodobasisdb.dbo.t_mail(sm_to, sm_subject, sm_body, sm_query, sm_delimiter, sm_header, SM_Attachments)
--select @To, @Subject, @Msg, @Q, @Delimiter, @H, @Attachments
	declare @H varchar(5), @LogoPath varchar(900), @SignatureTemplate varchar(255)


	--select @LogoPath = cast([value] as varchar(900)) from dbo.settings where skey='MailLogo'
	--select @SignatureTemplate = cast([value] as varchar(900)) from dbo.settings where skey='MailSignature'


	insert into BodoWebMailer.dbo.tMail(M_From, M_To, M_Subject, M_Body, M_LogoPath, M_SignatureTemplate, M_Attachments, M_Archive)
	select 'NoReply@bodoconsult.de', @To, @Subject, @Msg, null, null, null, 0



GO

GRANT EXECUTE ON [dbo].[spMAIL_New] TO [WebMaster] AS [dbo]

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

GRANT EXECUTE ON [dbo].[spMenu_Ribbons] TO [WebMaster] AS [dbo]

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

GRANT EXECUTE ON [dbo].[spMenu_UserRibbon] TO [WebMaster] AS [dbo]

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

GRANT EXECUTE ON [dbo].[spMenuColors] TO [WebMaster] AS [dbo]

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
@C1 int, @C2 int, @C3 int, @C4 int, @C5 int, @C6 int
as

declare @U varchar(255)

set @U = user_name()

update t_menuuser set mu_color10=@C1,
			mu_color11=@C2,
			mu_color20=@C3,
			mu_color21=@C4,
			mu_color30=@C5,
			mu_color31=@C6
where mu_user=@U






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

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spMenuUpdateUser]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spMenuUpdateUser] AS' 
END

GO



ALTER   procedure [dbo].[spMenuUpdateUser]
as

set nocount on

-- Für jeden Benutzer ausführen:  ermöglicht Einstellung benutzerspezifischer Werte
declare @SQL nvarchar(2000)
declare @U varchar(255), @MS_ID int, @ms_buttontext varchar(255), @Ende varchar(255),
	 @MS_Title varchar(255), @MS_Description varchar(2000), @Ebene int, @S varchar(255)
declare @Max int, @I int, @XML varchar(255), @T varchar(max), @ID int, @ET varchar(255)

select @SQL=cast([value] as nvarchar(2000)) from settings with (noLock) where skey='StartSQL'
if @SQL is not null exec sp_ExecuteSQL @SQL

set @U = user_name()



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

if exists (select * from t_menuuser where mu_user=@U and mu_ribbonxml is null)
begin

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
		[ID] [int] identity(1,1) NOT NULL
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
	select '99991', 'TNR', 'TNR', 'Zu einer TNR springen',  2
	union
	select '99992', 'Favoriten hinzufügen', 'Favoriten hinzufügen', 'TNR als Favoriten hinzufügen',  2
	union
	select '99993', 'Favoriten löschen', 'Favoriten löschen', 'TNR als Favoriten löschen',  2
	union
	select '99994', 'Favoriten', 'Favoriten', 'Eigene Favoriten',  2


	insert into #x(ms_id, ms_buttontext, ms_title, ms_description, ebene)
	select ms_id, ms_buttontext, isnull(ms_title, ms_buttontext) as MS_Title, isnull(ms_description, ms_buttontext) as MS_Description
		, len(m_sort)/3 as Ebene
	from t_menustructure ms with (nolock) inner join t_menu m with (nolock)
		on ms.ms_id=m.M_id
	where M_user=@U 
		--and ms_active=1
	--where M_user='master'
	order by M_sort 

	

	insert into #x(ms_id, ms_buttontext, ms_title, ms_description, ebene)
	select '99995', 'Extras', 'Extras', null, 1
	union
	select '99996', 'Farbeinstellungen', 'Farbeinstellungen', 'Farben für Programm vorgeben',  2
	union
	select '99997', 'Datenbankverbindung aktualisieren', 'Datenbankverbindung aktualisieren', 'Nur für Entwickler wichtig',  2
	union
	select '99998', 'Über diese Software', 'Über diese Software', null,  2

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
			SET @T = @T + '<editBox id="TNR'+cast(@MS_ID as varchar(20))+'" label="'+@MS_Buttontext+'" getVisible ="GetVisible" onChange="CallTNR" maxLength="15" sizeString="                   "/>'			
		end
		else
		begin
			if @MS_ID = '99994'
			begin
				SET @T = @T + '<gallery id="TNR'+cast(@MS_ID as varchar(20))+'" label="'+@MS_Buttontext+'" getVisible ="GetVisible" getItemCount="FavoritenCount" getItemID="FavoritenID" getItemLabel="FavoritenLabel" onAction="Favoriten"></gallery>'			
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

	set @T = replace(replace(replace(replace(replace(replace(replace(@T, 'ä', '&#228;'), 'Ä', '&#196;'), 'ö', '&#246;'), 'Ö','&#214;'), 'ü', '&#252;'), 'Ü', '&#220;'), 'ß', '&#223;')


	update t_menuuser 
	set MU_RibbonXML=@T
	where mu_user=@U

	print @T


end

--GO
--update t_menuuser set mu_ribbonxml=null where mu_user=user_name()
--EXEC [dbo].[spMenuUpdateUser]




GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER OFF

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spPages_Exist]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spPages_Exist] AS' 
END

GO


ALTER proc [dbo].[spPages_Exist]
@ID int
/*
Gibt es Seite mit @ID noch?

© 2009 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

if exists (select * from tpages where p_id=@ID)
	select '1' as Erg
else
	select '0' as Erg

-- exec dbo.spPages_Exist 300



GO

GRANT EXECUTE ON [dbo].[spPages_Exist] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER OFF

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spPages_MaxID]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spPages_MaxID] AS' 
END

GO


ALTER proc [dbo].[spPages_MaxID]
/*
Ermittle höchste Seitenzahl

© 2009 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

select max(P_ID)
from tpages



GO

GRANT EXECUTE ON [dbo].[spPages_MaxID] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spPages_UpdateFromExternalSource]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spPages_UpdateFromExternalSource] AS' 
END

GO


ALTER proc [dbo].[spPages_UpdateFromExternalSource]
@PageId int, @Content nvarchar(max)
/*
Update page content from an external source

© 2019 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

update tPages
set P_Content=@Content
where P_ID=@PageId



GO

GRANT EXECUTE ON [dbo].[spPages_UpdateFromExternalSource] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spPagesDelete]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spPagesDelete] AS' 
END

GO

ALTER proc [dbo].[spPagesDelete]
@PID int
as

if @PID in (1, 2, 3) return

delete from tpages where p_id=@PID



GO

GRANT EXECUTE ON [dbo].[spPagesDelete] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spPagesDownLinks]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spPagesDownLinks] AS' 
END

GO




ALTER proc [dbo].[spPagesDownLinks]
as


select p_id, isnull(p_nameurl, p_name) as P_Name, P_URL, P_TitleURL
from tpages
where p_p_id=0 and p_id IN (4, 5)
order by p_sortid





GO

GRANT EXECUTE ON [dbo].[spPagesDownLinks] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spPagesFetch]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spPagesFetch] AS' 
END

GO




ALTER proc [dbo].[spPagesFetch]
@PID int
as


select t.* 
from tpages t
where p_id=@PID




GO

GRANT EXECUTE ON [dbo].[spPagesFetch] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spPagesFieldsFormat]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spPagesFieldsFormat] AS' 
END

GO




ALTER proc [dbo].[spPagesFieldsFormat]
@PID int, @T nvarchar(4000) out
as

declare @H nvarchar(2000), @R nvarchar(2000), @F nvarchar(2000)
declare @MP int, @DS int, @S nvarchar(2000), @FID int
declare @Z nvarchar(2000), @DTID int, @URL as nvarchar(2000)

select @MP=P_MP_ID from tPages where p_id=@PID

select @H=MP_header, @R=MP_Rows, @F=MP_Footer 
from tMasterPages
where MP_ID=@MP

DECLARE UC CURSOR FOR
SELECT PF_DS_ID
FROM tPagesFields
where PF_P_ID=@PID
group by PF_DS_ID
order by pf_ds_id


OPEN UC

FETCH NEXT FROM UC
INTO @DS

SET @T = isnull(@H,'')


WHILE (@@FETCH_STATUS = 0)
BEGIN

	DECLARE UC1 CURSOR FOR
	SELECT PF_ContentFinale, PF_F_ID, F_DT_ID
	FROM tPagesFields pf inner join tMasterPagesFields mpf
		on pf.pf_f_id=mpf.f_id
	WHERE PF_P_ID=@PID AND PF_DS_ID=@DS

	OPEN UC1

	FETCH NEXT FROM UC1
	INTO @S, @FID, @DTID

	
	set @Z = @R

	WHILE (@@FETCH_STATUS = 0)
	BEGIN
		if @S is not null
		begin
			if @DTID IN (1, 5) set @Z = replace(@Z, '??F'+cast(@FID as varchar(20))+'??', isnull(@S,''))
			if @DTID=4 
			begin
				set @URL = @S
				if lower(left(@URL, 7))<>'http://' set @URL = 'http://'+@S
				set @Z = replace(@Z, '??F'+cast(@FID as varchar(20))+'??', '<a href="'+@URL+'" target="neu">'+@S+'</a>')
			end
	
			set @Z = replace(@Z, '??F'+cast(@FID as varchar(20))+'??','')
		end
		else
		begin
			set @Z = replace(@Z, '??F'+cast(@FID as varchar(20))+'??','')
	
		end


		FETCH NEXT FROM UC1
		INTO @S, @FID, @DTID
	END

	SET @T = @T + @Z 

	CLOSE UC1

	DEALLOCATE UC1

    FETCH NEXT FROM UC
    INTO @DS
END

set @T = @T  + isnull(@F,'')

CLOSE UC

DEALLOCATE UC






GO

GRANT EXECUTE ON [dbo].[spPagesFieldsFormat] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spPagesFieldsNew]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spPagesFieldsNew] AS' 
END

GO



ALTER proc [dbo].[spPagesFieldsNew]
@PID int
as

declare @DS int

select @DS=max(PF_DS_ID)+1 
from tPagesFields
where PF_P_ID=@PID

if @DS is null set @DS = 1

insert into tPagesFields(pf_p_id, pf_f_id, pf_ds_id)
select p_id, mpf.f_id, @DS
from tpages p inner join tmasterpagesfields mpf
	on p.p_mp_id=mpf.f_mp_id
where p_id=@PID




GO

GRANT EXECUTE ON [dbo].[spPagesFieldsNew] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spPagesList]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spPagesList] AS' 
END

GO


ALTER proc [dbo].[spPagesList]
as

set nocount on

SELECT [P_ID]
      ,[P_GUID]
      ,[P_P_ID]
      ,[P_Name]
      ,[P_Author]
      ,[P_Description]
      ,[P_Keywords]
      ,[P_SortID]
      ,[P_NameURL]
      ,[P_Type]
      ,[P_URL]
      ,[P_MP_ID]
      ,[P_Sitemap]
      ,[P_SitemapKey]
      ,[p_content]
      ,[P_TitleURL]
      ,[P_Header_Image]
      ,[P_Sitemap_PRIO]
      ,[P_Sitemap_FREQ]
      ,[P_SourceID]
      ,[P_SubLinks]
      ,[o_date]
	,  pp.PP_ContentFinale as P_ContentFinale
	, isnull(p_nameurl, p_name) as P_link
	, isnull(P_AdSet_ID, 0) as P_AdSetID
from tpages t inner join tPagesPrepare pp
	on t.p_id=pp.pp_p_id left join tLastChanges c
	on t.p_guid=c.o_o_id
where p_type='P'
order by p_id



GO

GRANT EXECUTE ON [dbo].[spPagesList] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spPagesMainLinks]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spPagesMainLinks] AS' 
END

GO



ALTER proc [dbo].[spPagesMainLinks]
as


select 'F' as P_Typ, 0 as P_ID, ISNULL(FO_mainLinkName, FO_Name1) as P_Name, 
	FO_Name as P_Url, ISNULL(FO_mainLinkName, FO_Name1) as P_TitleURL, FO_MainLinkSortId as P_SortId
from tFolder
where FO_MainLink=1

UNION

--select 'P' as P_Typ, P_ID, isnull(p_nameurl, p_name) as P_Name, P_URL, P_TitleURL, P_SortID
--from tpages
--where p_id=1

--UNION

select 'P' as P_Typ, P_ID, isnull(p_nameurl, p_name) as P_Name, P_URL, P_TitleURL, P_SortID
from tpages
where p_p_id=1 and P_ID NOT In (2, 3)


UNION

select 'D' as P_Typ, d_id, d_name as P_name, null, isnull(d_nameurl, d_name) as P_TitleURL, D_SortID
from tdirectories 
where d_freigabe=1 and d_showmainmenu=1
order by p_sortid





GO

GRANT EXECUTE ON [dbo].[spPagesMainLinks] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spPagesMasterPageFormat]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spPagesMasterPageFormat] AS' 
END

GO


ALTER proc [dbo].[spPagesMasterPageFormat]
as

declare @T nvarchar(max), @PID int

DECLARE UCX CURSOR FOR
SELECT p_ID
FROM tPages
WHERE P_MP_ID is not null


OPEN UCX

FETCH NEXT FROM UCX
INTO @PID

WHILE (@@FETCH_STATUS = 0)
BEGIN

	EXEC dbo.spPagesFieldsFormat @PID, @T out
	
	select @PID, @T

	--EXEC dbo.spPagesReplaceContent @PID, '??Content??', @T 

	update tPagesPrepare 
	set PP_ContentFinale=REPLACE(PP_ContentFinale, '??Content??', @T)
	where PP_P_ID=@PID

    FETCH NEXT FROM UCX
    INTO @PID
END

CLOSE UCX

DEALLOCATE UCX






GO

GRANT EXECUTE ON [dbo].[spPagesMasterPageFormat] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spPagesPrepareContent]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spPagesPrepareContent] AS' 
END

GO




ALTER proc [dbo].[spPagesPrepareContent]
as

-- Ergänze fehlende Prepare-Datesätze
insert into tPagesPrepare(PP_P_ID)
select p_id
from tPages p left join tPagesPrepare pp
	on p.p_id=pp.pp_p_id
where pp.pp_p_id is null

update tPages
set p_content=null
where RTRIM(p_content)=''

-- Seiten ohne Masterpage
update tpagesPrepare set pp_contentfinale=p.p_content
from tPagesPrepare pp, tPages p
where pp.pp_p_id=p.p_id and p_mp_id is null

-- Seiten mit Masterpage, aber ohne Zusatzcontent
update tpagesprepare 
set pp_contentfinale='??Content??'
from tPagesPrepare pp, tPages p
where pp.pp_p_id=p.p_id and  p.p_mp_id is not null and isnull(p.p_content,'')=''

-- Seiten mit Masterpage und Zusatzcontent, aber ohne ??Content??-Tag
--update tpages 
--set p_contentfinale=p_content+'??Content??'
--where p_mp_id is not null and patindex('??Content??', p_content)=0

-- Seiten mit Masterpage, Zusatzcontent und ??Content??-Tag
update tpagesprepare 
set pp_contentfinale=p.p_content
from tPagesPrepare pp, tPages p
where pp.pp_p_id=p.p_id and  p.p_mp_id is not null and charindex('??Content??', p.p_content)<>0

-- Felder updaten
update tPagesFields
set pf_contentfinale=pf_string
from tPagesFields pf, tMasterPagesFields mpf
where pf.pf_f_id=mpf.f_id
	and mpf.f_dt_id IN (1, 4, 5)






GO

GRANT EXECUTE ON [dbo].[spPagesPrepareContent] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spPagesReplaceContent]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spPagesReplaceContent] AS' 
END

GO


ALTER proc [dbo].[spPagesReplaceContent]
@PID int, @Was varchar(255), @Text ntext
as



--DECLARE @PtrVar BINARY(16)
--DECLARE @InsertPos INT
--DECLARE @DeleteLen INT

--while exists (select * FROM tPagesPrepare
--	WHERE PP_P_ID = @PID and PATINDEX('%'+@Was+'%', PP_ContentFinale)>0)
--begin

--	SELECT @PtrVar = TEXTPTR(PP_ContentFinale),
--		   @InsertPos = (PATINDEX('%'+@Was+'%', PP_ContentFinale)-1),
--		   @DeleteLen = ( len(@Was) )
	                    
--	FROM tPagesPrepare
--	WHERE PP_P_ID = @PID

--	UPDATETEXT tPagesPrepare.PP_ContentFinale
--			   @PtrVar
--			   @InsertPos
--			   @DeleteLen
--				@Text

--end





GO

GRANT EXECUTE ON [dbo].[spPagesReplaceContent] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spPagesReplaceContentAll]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spPagesReplaceContentAll] AS' 
END

GO


ALTER proc [dbo].[spPagesReplaceContentAll]
@Was varchar(255), @Text nvarchar(max)
as


	update tPagesPrepare 
	set PP_ContentFinale=REPLACE(PP_ContentFinale, @Was, @Text)
	where PP_ContentFinale like '%'+@Was+'%'
	


	update tPagesFields 
	set pf_contentfinale=replace(pf_contentfinale, @Was, @Text)
	where PF_ContentFinale like '%'+@Was+'%'


--declare @ID int, @Z nvarchar(max)

--DECLARE UC CURSOR READ_ONLY FOR
--SELECT P_ID 
--from tpages
--where p_type='P'

--OPEN UC

--FETCH NEXT FROM UC
--INTO @ID

--WHILE (@@FETCH_STATUS = 0)
--BEGIN
--	update tPagesPrepare 
--	set PP_ContentFinale=REPLACE(PP_ContentFinale, @Was, @Text)
--	where PP_ContentFinale like '%'+@Was+'%'
	
--	--exec dbo.spPagesReplaceContent @ID, @Was, @Text

--	update tPagesFields 
--	set pf_contentfinale=replace(pf_contentfinale, @Was, @Text)
--	where PF_ContentFinale like '%'+@Was+'%'

--    FETCH NEXT FROM UC
--    INTO @ID
--END

--CLOSE UC

--DEALLOCATE UC




GO

GRANT EXECUTE ON [dbo].[spPagesReplaceContentAll] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER OFF

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spPagesSubLinks]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spPagesSubLinks] AS' 
END

GO


ALTER proc [dbo].[spPagesSubLinks]
@PID int
as

declare @ID int

select @ID=p_p_id 
from tpages
where p_id=@PID 

select p_id, isnull(p_nameurl, p_name) as P_Name, P_URL, cast(0 as int) as P_SortID, P_TitleURL, cast('Up' as varchar(10)) as Css
from tpages
where p_id=@ID
	and P_SubLinks=1

union

select p_id, isnull(p_nameurl, p_name) as P_Name, P_URL, P_SortID, P_TitleURL, 'Down'
from tpages
where p_p_id=@PID 
	and @PID<>1
	and P_SubLinks=1


union

select p_id, isnull(p_nameurl, p_name) as P_Name, P_URL, PL_sortid as P_SortID, P_TitleURL, 'Same'
from tpages p inner join tPagesLinks pl
	on p.p_id=pl.pl_to_id
where pl.pl_from_id=@PID 
	and @PID<>1
	and P_SubLinks=1
order by P_sortid


--exec [dbo].[spPagesSubLinks] 1



GO

GRANT EXECUTE ON [dbo].[spPagesSubLinks] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spSitemap]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spSitemap] AS' 
END

GO




ALTER proc [dbo].[spSitemap]
as

-- Unterordner ermitteln
declare @baseDir varchar(max)

select @baseDir=cast([value] as varchar(max))+'\' from dbo.Settings where sKey='Web_TargetPath'
--print @baseDir

-- Alle relevanten Seiten und Unterordner ermitteln
select p_id, isnull(p_sitemapkey, isnull(p_nameurl, p_name)) as P_Name, 
	P_URL , P_TitleURL, P_Sitemap_PRIO, P_Sitemap_FREQ
into #sitemap
from tPages
where p_sitemap=1

UNION		-- Seiten aus Filesystem-Ordnern

select 0, isnull(D_NameURL, D_Name) as P_Name, D_Name+'/index.htm' as P_URL
	, isnull(D_NameURL, D_Name) as P_TitleURL, 0.2, 'weekly'
from tDirectories
where d_freigabe=1
	AND D_Sitemap=1


UNION -- Seiten aus Unterordnern von Filesystem-Ordnern


select 0, 
	f.FO_Name1, 
	D_Name+replace(RIGHT(f.FO_Name, LEN(f.FO_Name)-LEN(@baseDir+D_Name)),'\', '/')+'/'+'index.htm',
	f.FO_Name1,
	0.2, 
	'weekly'
from tFolder f inner join tDirectories d
	on f.FO_Name like @baseDir+D_Name+'%'
		and f.FO_Name<>@baseDir+D_Name
where d_freigabe=1
	AND D_Sitemap=1

select * 
from #sitemap
order by P_name



GO

GRANT EXECUTE ON [dbo].[spSitemap] TO [WebMaster] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spTransferLastDate]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spTransferLastDate] AS' 
END

GO

ALTER proc [dbo].[spTransferLastDate]
as

select convert(datetime, cast([value] as varchar(20)), 104)
from settings
where skey='Web_LastTransfer'

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spWebsiteMenu]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spWebsiteMenu] AS' 
END

GO

ALTER proc [dbo].[spWebsiteMenu]
@MenuId int
as

select p_id, isnull(p_Titleurl, isnull(p_nameurl, p_name)) as P_Name, P_URL, isnull(P_TitleURL, p_name) as P_TitleURL 
from tpages where p_id IN (1, 2, 3, 4, 5) 
order by p_sortid



GO

GRANT EXECUTE ON [dbo].[spWebsiteMenu] TO [WebMaster] AS [dbo]

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('b8a42946-5963-41a4-8bd8-b5215cb97f1a', 'Web_TargetPath', '\\BCGS03DS\data$\Websites\Bodoconsult', NULL)

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('69f638e2-0f33-4eb1-9dcf-0456dd1e79e6', 'Web_MasterPath', '\\BCGS03DS\data$\Websites\Bodoconsult_Master', NULL)

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('3f27dd9f-2b94-46df-8ea0-f27ad7586ce2', 'Web_CssFile', 'internet.css', NULL)

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('e90bcf92-fead-4b7d-ab9c-11cd2c55287c', 'Web_JsFile', 'basis.js', NULL)

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('f0004ffd-718b-422b-abc5-33b5556ff8ce', 'Web_StartPage', 'index.htm', NULL)

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('2ab808ea-c1e7-4c10-96f3-ad1d30bf3412', 'GEN_Company', 'Bodoconsult EDV-Dienstleistungen GmbH', NULL)

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('6d2dc7ea-2c9e-46a0-9c15-a5b76ca24590', 'WEB_LinkSimpleButton', '<P style="margin-top:5px;text-align:center;width=150px;background-color:#FF7070"><A HREF="??URL??" onMouseOver="window.status=''??Name??''; return true" onMouseOut="window.status=''''; return true" style="color:#0000FF;font-size=12;font-family:Arial,Helvetica" title="??Title??">??Name??</A></P>', NULL)

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('962d53d8-a187-4e35-8292-a0d9829a94d6', 'WEB_LinkSimpleButton1', '<A HREF="??URL??" style="background-color:#0000FF;margin-top:0cm;color:#FF7070;font-size=12;font-size:Arial,Helvetica" onMouseOver="window.status=''??Name??''; return true" onMouseOut="window.status=''''; return true" title="??Title??">&nbsp;??Name??&nbsp;</A>&nbsp;&nbsp;', NULL)

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('05818901-545e-4e0f-87d4-84ec38c06534', 'WEB_Author', 'Robert Leisner', NULL)

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('3b2c60b8-859f-45da-8be9-c9922a8070ac', 'Backup', 'C:\Daten\projekte\bodocms\BodoCMS_GmbH.bak', NULL)

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('f349d9f1-a4ef-4e9c-95ea-7db54b6037dd', 'WEB_Sitemap', 'sitemap.htm', NULL)

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('3ebcb345-63ac-4b0f-848c-e6a7c65fd2d9', 'WEB_SitemapName', 'Sitemap', NULL)

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('d41e4922-9a52-4472-b683-5a3522901430', 'WEB_Bildarchiv', '1', NULL)

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('3ae0be9f-8413-4adc-9c7f-b5f4e70ed62e', 'WEB_LastTransfer', '20.04.2007 12:46:58', NULL)

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('6f459a69-a002-4901-9333-93fcc4012e3f', 'WEB_OpenGraphImage', '\\BCGS03DS\data$\Websites\bodoconsult_master\images\OpenGraphBasis.png', 'basis-Bilddatei genutzt für OpenGraph-Optimierung: min 1200x630 Pixel, 1.191:1-Bildformat')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('ad27d548-3b9f-479a-9d80-dd4cbce2298d', 'GoogleAnalyticsId', 'UA-106418097-3', 'Speichert ggfs. die ID für GoogleAnalytics')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('8245a1c5-c20d-426a-8994-25ba41849aa9', 'WEB_Keywords', 'Softwareentwicklung; Bodoconsult; EDV-Dienstleistungen', NULL)

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('28a3240b-5d71-4586-bd9d-cb14176ba111', 'WEB_URL', 'http://www.bodoconsult.de', NULL)

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('41cb5834-68c2-4c40-92a8-3a9d10cd5e36', 'WEB_LinkAnimatedButton', '<A HREF="??URL??" class="mainlinks" onMouseOver="window.status=''??Name??''; return true" onMouseOut="window.status=''''; return true" title="??Title??">??Name??</A><BR>', NULL)

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('8aced783-907d-48cd-9957-1a50daa56cc8', 'WEB_LinkAnimatedButton1', '<A HREF="??URL??" class="mainlinks" onMouseOver="window.status=''??Name??''; return true" onMouseOut="window.status=''''; return true" title="??Title??">??Name??</A>&nbsp;&nbsp;', NULL)

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('07439319-3923-489a-9e4c-3bb809a6c615', 'WEB_Extension', 'htm', NULL)

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('edff520e-ff2b-4acd-8dc3-ad83fc0d2678', 'WEB_FeedbackLink', '', 'Link zur Feedback-Seite')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('1da6af23-fb8f-40a9-a2ca-b018dec97bf2', 'DefaultAdSet', '1', 'Id des Standard-Werbsets')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('d2ee1482-6e0b-48bf-b12a-7dba5ace663c', 'WEB_UrlRelZusatz', '', 'Zusatz für relative Links, falls Webseite nicht auf Top-level angeordnet ist.')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('fe60b549-af12-42cc-92cd-b62dc610c4c3', 'GEN_CompanyShort', 'Bodoconsult', 'Kurzversion Firmenname für <Title>-HTML-Tag')

GO

INSERT INTO [dbo].[Settings]([S_ID],[sKey],[Value],[Description])
VALUES ('0b050ed6-1196-4d3b-9001-a977826413be', 'WEB_DefaultDescription', 'Bodoconsult,Softwareentwicklung,Datenbanken,.NET,C#,SqlServer', 'Standardbeschreibung für jede Webseite, die zusätzlich zur Seitenbeschreibung angehängt wird')

GO

