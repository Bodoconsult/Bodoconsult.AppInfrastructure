
--
-- Database general
--
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = N'BodoWebReporting')
BEGIN
CREATE DATABASE [BodoWebReporting]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'BodoReporting', FILENAME = N'D:\SQLData\BodoReporting.mdf' , SIZE = 7360KB , MAXSIZE = UNLIMITED, FILEGROWTH = 1024KB )
 LOG ON 
( NAME = N'BodoReporting_log', FILENAME = N'D:\SQLData\BodoReporting_log.ldf' , SIZE = 62464KB , MAXSIZE = 2048GB , FILEGROWTH = 10%)
 COLLATE Latin1_General_CI_AS
 WITH CATALOG_COLLATION = DATABASE_DEFAULT, LEDGER = OFF
END


GO

IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [BodoWebReporting].[dbo].[sp_fulltext_database] @action = 'enable'
end

GO

ALTER DATABASE [BodoWebReporting] SET ANSI_NULL_DEFAULT OFF 

GO

ALTER DATABASE [BodoWebReporting] SET ANSI_NULLS OFF 

GO

ALTER DATABASE [BodoWebReporting] SET ANSI_PADDING OFF 

GO

ALTER DATABASE [BodoWebReporting] SET ANSI_WARNINGS OFF 

GO

ALTER DATABASE [BodoWebReporting] SET ARITHABORT OFF 

GO

ALTER DATABASE [BodoWebReporting] SET AUTO_CLOSE OFF 

GO

ALTER DATABASE [BodoWebReporting] SET AUTO_SHRINK OFF 

GO

ALTER DATABASE [BodoWebReporting] SET AUTO_UPDATE_STATISTICS ON 

GO

ALTER DATABASE [BodoWebReporting] SET CURSOR_CLOSE_ON_COMMIT OFF 

GO

ALTER DATABASE [BodoWebReporting] SET CURSOR_DEFAULT  GLOBAL 

GO

ALTER DATABASE [BodoWebReporting] SET CONCAT_NULL_YIELDS_NULL OFF 

GO

ALTER DATABASE [BodoWebReporting] SET NUMERIC_ROUNDABORT OFF 

GO

ALTER DATABASE [BodoWebReporting] SET QUOTED_IDENTIFIER OFF 

GO

ALTER DATABASE [BodoWebReporting] SET RECURSIVE_TRIGGERS OFF 

GO

ALTER DATABASE [BodoWebReporting] SET  DISABLE_BROKER 

GO

ALTER DATABASE [BodoWebReporting] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 

GO

ALTER DATABASE [BodoWebReporting] SET DATE_CORRELATION_OPTIMIZATION OFF 

GO

ALTER DATABASE [BodoWebReporting] SET TRUSTWORTHY OFF 

GO

ALTER DATABASE [BodoWebReporting] SET ALLOW_SNAPSHOT_ISOLATION OFF 

GO

ALTER DATABASE [BodoWebReporting] SET PARAMETERIZATION SIMPLE 

GO

ALTER DATABASE [BodoWebReporting] SET READ_COMMITTED_SNAPSHOT OFF 

GO

ALTER DATABASE [BodoWebReporting] SET HONOR_BROKER_PRIORITY OFF 

GO

ALTER DATABASE [BodoWebReporting] SET RECOVERY SIMPLE 

GO

ALTER DATABASE [BodoWebReporting] SET  MULTI_USER 

GO

ALTER DATABASE [BodoWebReporting] SET PAGE_VERIFY CHECKSUM  

GO

ALTER DATABASE [BodoWebReporting] SET DB_CHAINING OFF 

GO

ALTER DATABASE [BodoWebReporting] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 

GO

ALTER DATABASE [BodoWebReporting] SET TARGET_RECOVERY_TIME = 0 SECONDS 

GO

ALTER DATABASE [BodoWebReporting] SET DELAYED_DURABILITY = DISABLED 

GO

ALTER DATABASE [BodoWebReporting] SET ACCELERATED_DATABASE_RECOVERY = OFF  

GO

ALTER DATABASE [BodoWebReporting] SET QUERY_STORE = OFF

GO

ALTER DATABASE [BodoWebReporting] SET  READ_WRITE 

GO


--
-- Use database
--
USE [BodoWebReporting];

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

IF NOT EXISTS (SELECT * FROM sys.database_principals WHERE name = N'ReportingAdmin' AND type = 'R')
CREATE ROLE [ReportingAdmin]

GO

IF NOT EXISTS (SELECT * FROM sys.database_principals WHERE name = N'ReportingDataUpdater' AND type = 'R')
CREATE ROLE [ReportingDataUpdater]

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

GRANT DELETE ON [dbo].[Settings] TO [ReportingAdmin] AS [dbo]

GO

GRANT INSERT ON [dbo].[Settings] TO [ReportingAdmin] AS [dbo]

GO

GRANT SELECT ON [dbo].[Settings] TO [ReportingAdmin] AS [dbo]

GO

GRANT UPDATE ON [dbo].[Settings] TO [ReportingAdmin] AS [dbo]

GO

GRANT SELECT ON [dbo].[Settings] TO [ReportingDataUpdater] AS [dbo]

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

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[t_Aggregate]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[t_Aggregate](
	[AG_ID] [int] IDENTITY(1,1) NOT NULL,
	[AG_GUID] [uniqueidentifier] NOT NULL,
	[AG_Name] [varchar](255) COLLATE Latin1_General_CI_AS NOT NULL,
	[AG_O_ID] [int] NULL,
	[AG_ReportName] [varchar](255) COLLATE Latin1_General_CI_AS NULL,
	[AG_Einheit1] [varchar](10) COLLATE Latin1_General_CI_AS NULL,
	[AG_Einheit2] [varchar](10) COLLATE Latin1_General_CI_AS NULL,
	[AG_Groesse1] [varchar](50) COLLATE Latin1_General_CI_AS NULL,
	[AG_Groesse2] [varchar](50) COLLATE Latin1_General_CI_AS NULL,
	[AG_Kumuliert] [bit] NULL,
	[AG_BackgroundImagePath] [varchar](900) COLLATE Latin1_General_CI_AS NULL,
 CONSTRAINT [PK_t_Aggregate] PRIMARY KEY CLUSTERED 
(
	[AG_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[t_Aggregate] TO [ReportingAdmin] AS [dbo]

GO

GRANT INSERT ON [dbo].[t_Aggregate] TO [ReportingAdmin] AS [dbo]

GO

GRANT SELECT ON [dbo].[t_Aggregate] TO [ReportingAdmin] AS [dbo]

GO

GRANT UPDATE ON [dbo].[t_Aggregate] TO [ReportingAdmin] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_t_Aggregate_AG_GUID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_Aggregate] ADD  CONSTRAINT [DF_t_Aggregate_AG_GUID]  DEFAULT (newid()) FOR [AG_GUID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_t_Aggregate_AG_Kumuliert]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_Aggregate] ADD  CONSTRAINT [DF_t_Aggregate_AG_Kumuliert]  DEFAULT ((1)) FOR [AG_Kumuliert]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[t_AggregateItem]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[t_AggregateItem](
	[AI_GUID] [uniqueidentifier] NOT NULL,
	[AI_AG_ID] [int] NOT NULL,
	[AI_I_ID] [int] NULL,
 CONSTRAINT [PK_t_AggregateItem] PRIMARY KEY CLUSTERED 
(
	[AI_GUID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[t_AggregateItem] TO [ReportingAdmin] AS [dbo]

GO

GRANT INSERT ON [dbo].[t_AggregateItem] TO [ReportingAdmin] AS [dbo]

GO

GRANT SELECT ON [dbo].[t_AggregateItem] TO [ReportingAdmin] AS [dbo]

GO

GRANT UPDATE ON [dbo].[t_AggregateItem] TO [ReportingAdmin] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_t_AggregateItem_AI_GUID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_AggregateItem] ADD  CONSTRAINT [DF_t_AggregateItem_AI_GUID]  DEFAULT (newid()) FOR [AI_GUID]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[t_Domain]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[t_Domain](
	[DO_ID] [int] IDENTITY(1,1) NOT NULL,
	[DO_GUID] [uniqueidentifier] NOT NULL,
	[DO_Name] [varchar](255) COLLATE Latin1_General_CI_AS NOT NULL,
	[DO_BackgroundImage] [varchar](900) COLLATE Latin1_General_CI_AS NULL,
 CONSTRAINT [PK_t_Domain] PRIMARY KEY CLUSTERED 
(
	[DO_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[t_Domain] TO [ReportingAdmin] AS [dbo]

GO

GRANT INSERT ON [dbo].[t_Domain] TO [ReportingAdmin] AS [dbo]

GO

GRANT SELECT ON [dbo].[t_Domain] TO [ReportingAdmin] AS [dbo]

GO

GRANT UPDATE ON [dbo].[t_Domain] TO [ReportingAdmin] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_t_Domain_DO_GUID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_Domain] ADD  CONSTRAINT [DF_t_Domain_DO_GUID]  DEFAULT (newid()) FOR [DO_GUID]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[t_DomainItemValues]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[t_DomainItemValues](
	[DOI_ID] [uniqueidentifier] NOT NULL,
	[DOI_DO_ID] [int] NOT NULL,
	[DOI_I_ID] [int] NOT NULL,
	[DOI_Value] [varchar](255) COLLATE Latin1_General_CI_AS NOT NULL,
 CONSTRAINT [PK_t_DomainItemValues] PRIMARY KEY CLUSTERED 
(
	[DOI_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[t_DomainItemValues] TO [ReportingAdmin] AS [dbo]

GO

GRANT INSERT ON [dbo].[t_DomainItemValues] TO [ReportingAdmin] AS [dbo]

GO

GRANT SELECT ON [dbo].[t_DomainItemValues] TO [ReportingAdmin] AS [dbo]

GO

GRANT UPDATE ON [dbo].[t_DomainItemValues] TO [ReportingAdmin] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_t_DomainItemValues_DOI_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_DomainItemValues] ADD  CONSTRAINT [DF_t_DomainItemValues_DOI_ID]  DEFAULT (newid()) FOR [DOI_ID]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[t_Factor]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[t_Factor](
	[F_ID] [int] IDENTITY(1,1) NOT NULL,
	[F_GUID] [uniqueidentifier] NOT NULL,
	[F_Name] [varchar](50) COLLATE Latin1_General_CI_AS NOT NULL,
 CONSTRAINT [PK_t_Factor] PRIMARY KEY CLUSTERED 
(
	[F_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[t_Factor] TO [ReportingAdmin] AS [dbo]

GO

GRANT INSERT ON [dbo].[t_Factor] TO [ReportingAdmin] AS [dbo]

GO

GRANT SELECT ON [dbo].[t_Factor] TO [ReportingAdmin] AS [dbo]

GO

GRANT UPDATE ON [dbo].[t_Factor] TO [ReportingAdmin] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_t_Factor_F_GUID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_Factor] ADD  CONSTRAINT [DF_t_Factor_F_GUID]  DEFAULT (newid()) FOR [F_GUID]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[t_FactorHistory]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[t_FactorHistory](
	[FH_ID] [int] IDENTITY(1,1) NOT NULL,
	[FH_GUID] [uniqueidentifier] NOT NULL,
	[FH_F_ID] [int] NOT NULL,
	[FH_StartDatum] [smalldatetime] NOT NULL,
	[FH_EndDatum] [smalldatetime] NULL,
	[FH_Value] [real] NOT NULL,
 CONSTRAINT [PK_t_FactorHistory] PRIMARY KEY CLUSTERED 
(
	[FH_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[t_FactorHistory] TO [ReportingAdmin] AS [dbo]

GO

GRANT INSERT ON [dbo].[t_FactorHistory] TO [ReportingAdmin] AS [dbo]

GO

GRANT SELECT ON [dbo].[t_FactorHistory] TO [ReportingAdmin] AS [dbo]

GO

GRANT UPDATE ON [dbo].[t_FactorHistory] TO [ReportingAdmin] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_t_FactorHistory_FH_GUID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_FactorHistory] ADD  CONSTRAINT [DF_t_FactorHistory_FH_GUID]  DEFAULT (newid()) FOR [FH_GUID]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[t_FreeReporting]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[t_FreeReporting](
	[R_ID] [int] IDENTITY(1,1) NOT NULL,
	[R_GUID] [uniqueidentifier] NOT NULL,
	[R_Name] [varchar](255) COLLATE Latin1_General_CI_AS NOT NULL,
	[R_FileName] [varchar](255) COLLATE Latin1_General_CI_AS NOT NULL,
	[R_Author] [varchar](255) COLLATE Latin1_General_CI_AS NULL,
	[R_AddInfos] [varchar](max) COLLATE Latin1_General_CI_AS NULL,
	[R_ShortName] [varchar](50) COLLATE Latin1_General_CI_AS NULL,
	[R_BackgroundImagePath] [varchar](900) COLLATE Latin1_General_CI_AS NULL,
	[R_LogoPath] [varchar](900) COLLATE Latin1_General_CI_AS NULL,
	[R_Landscape] [bit] NOT NULL,
 CONSTRAINT [PK_t_FreeReporting] PRIMARY KEY CLUSTERED 
(
	[R_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[t_FreeReporting] TO [ReportingAdmin] AS [dbo]

GO

GRANT INSERT ON [dbo].[t_FreeReporting] TO [ReportingAdmin] AS [dbo]

GO

GRANT SELECT ON [dbo].[t_FreeReporting] TO [ReportingAdmin] AS [dbo]

GO

GRANT UPDATE ON [dbo].[t_FreeReporting] TO [ReportingAdmin] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_t_FreeReporting_R_GUID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_FreeReporting] ADD  CONSTRAINT [DF_t_FreeReporting_R_GUID]  DEFAULT (newid()) FOR [R_GUID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_t_FreeReporting_R_Landscape]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_FreeReporting] ADD  CONSTRAINT [DF_t_FreeReporting_R_Landscape]  DEFAULT ((1)) FOR [R_Landscape]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[t_FreeReportingItems]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[t_FreeReportingItems](
	[RI_ID] [int] IDENTITY(1,1) NOT NULL,
	[RI_GUID] [uniqueidentifier] NOT NULL,
	[RI_R_ID] [int] NOT NULL,
	[RI_ObjectType] [varchar](25) COLLATE Latin1_General_CI_AS NOT NULL,
	[RI_ObjectID] [int] NOT NULL,
	[RI_SortID] [varchar](25) COLLATE Latin1_General_CI_AS NOT NULL,
	[RI_Text] [varchar](255) COLLATE Latin1_General_CI_AS NULL,
	[RI_ShowInToc] [bit] NOT NULL,
 CONSTRAINT [PK_t_FreeReportingItems] PRIMARY KEY CLUSTERED 
(
	[RI_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[t_FreeReportingItems] TO [ReportingAdmin] AS [dbo]

GO

GRANT INSERT ON [dbo].[t_FreeReportingItems] TO [ReportingAdmin] AS [dbo]

GO

GRANT SELECT ON [dbo].[t_FreeReportingItems] TO [ReportingAdmin] AS [dbo]

GO

GRANT UPDATE ON [dbo].[t_FreeReportingItems] TO [ReportingAdmin] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_t_FreeReportingItems_R_GUID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_FreeReportingItems] ADD  CONSTRAINT [DF_t_FreeReportingItems_R_GUID]  DEFAULT (newid()) FOR [RI_GUID]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[t_IRR]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[t_IRR](
	[amt] [float] NULL,
	[d] [datetime] NULL
) ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[t_IRR] TO [ReportingAdmin] AS [dbo]

GO

GRANT INSERT ON [dbo].[t_IRR] TO [ReportingAdmin] AS [dbo]

GO

GRANT SELECT ON [dbo].[t_IRR] TO [ReportingAdmin] AS [dbo]

GO

GRANT UPDATE ON [dbo].[t_IRR] TO [ReportingAdmin] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[t_Item]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[t_Item](
	[I_ID] [int] IDENTITY(1,1) NOT NULL,
	[I_GUID] [uniqueidentifier] NOT NULL,
	[I_Name] [varchar](255) COLLATE Latin1_General_CI_AS NOT NULL,
	[I_Einheit1] [varchar](10) COLLATE Latin1_General_CI_AS NULL,
	[I_Einheit2] [varchar](10) COLLATE Latin1_General_CI_AS NOT NULL,
	[I_Umrechnungsfaktor] [real] NOT NULL,
	[I_Start] [varchar](25) COLLATE Latin1_General_CI_AS NULL,
	[I_Ende] [varchar](25) COLLATE Latin1_General_CI_AS NULL,
	[I_O_ID] [int] NULL,
	[I_ReportName] [varchar](50) COLLATE Latin1_General_CI_AS NULL,
	[I_Groesse1] [varchar](50) COLLATE Latin1_General_CI_AS NULL,
	[I_Groesse2] [varchar](50) COLLATE Latin1_General_CI_AS NULL,
	[I_Kumuliert] [bit] NOT NULL,
	[I_KaufDatum] [smalldatetime] NULL,
	[I_Kaufbetrag] [money] NULL,
	[I_IRR_Soll] [money] NULL,
	[I_IRR_Ist] [money] NULL,
	[I_LaufendeKosten] [money] NULL,
	[I_Anteil] [money] NULL,
	[I_BackgroundImagePath] [varchar](900) COLLATE Latin1_General_CI_AS NULL,
 CONSTRAINT [PK_t_Item] PRIMARY KEY CLUSTERED 
(
	[I_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[t_Item] TO [ReportingAdmin] AS [dbo]

GO

GRANT INSERT ON [dbo].[t_Item] TO [ReportingAdmin] AS [dbo]

GO

GRANT SELECT ON [dbo].[t_Item] TO [ReportingAdmin] AS [dbo]

GO

GRANT UPDATE ON [dbo].[t_Item] TO [ReportingAdmin] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_t_Item_I_GUID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_Item] ADD  CONSTRAINT [DF_t_Item_I_GUID]  DEFAULT (newid()) FOR [I_GUID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__t_Item__I_Kumuli__41EDCAC5]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_Item] ADD  DEFAULT ((1)) FOR [I_Kumuliert]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_t_Item_I_Anteil]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_Item] ADD  CONSTRAINT [DF_t_Item_I_Anteil]  DEFAULT ((1)) FOR [I_Anteil]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[t_ItemData]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[t_ItemData](
	[ID_GUID] [uniqueidentifier] NOT NULL,
	[ID_I_ID] [int] NOT NULL,
	[ID_Datum] [varchar](25) COLLATE Latin1_General_CI_AS NULL,
	[ID_Wert1] [money] NULL,
	[ID_Wert2] [money] NULL,
	[ID_Jahr] [int] NULL,
	[ID_Monat] [tinyint] NULL,
	[ID_Soll1] [money] NULL,
	[ID_Soll2] [money] NULL,
	[ID_P_ID] [int] NULL,
	[ID_Tag] [tinyint] NULL,
	[ID_Datum1] [smalldatetime] NULL,
 CONSTRAINT [PK_t_ItemData] PRIMARY KEY CLUSTERED 
(
	[ID_GUID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[t_ItemData] TO [ReportingAdmin] AS [dbo]

GO

GRANT INSERT ON [dbo].[t_ItemData] TO [ReportingAdmin] AS [dbo]

GO

GRANT SELECT ON [dbo].[t_ItemData] TO [ReportingAdmin] AS [dbo]

GO

GRANT UPDATE ON [dbo].[t_ItemData] TO [ReportingAdmin] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_Table_1_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_ItemData] ADD  CONSTRAINT [DF_Table_1_ID]  DEFAULT (newid()) FOR [ID_GUID]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[t_ItemMaster]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[t_ItemMaster](
	[IM_GUID] [uniqueidentifier] NOT NULL,
	[IM_I_ID] [int] NOT NULL,
	[IM_Monat] [int] NOT NULL,
	[IM_Soll1] [money] NULL,
	[IM_Soll2] [money] NULL,
 CONSTRAINT [PK_t_ItemMaster] PRIMARY KEY CLUSTERED 
(
	[IM_GUID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[t_ItemMaster] TO [ReportingAdmin] AS [dbo]

GO

GRANT INSERT ON [dbo].[t_ItemMaster] TO [ReportingAdmin] AS [dbo]

GO

GRANT SELECT ON [dbo].[t_ItemMaster] TO [ReportingAdmin] AS [dbo]

GO

GRANT UPDATE ON [dbo].[t_ItemMaster] TO [ReportingAdmin] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_t_ItemMaster_IM_GUID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_ItemMaster] ADD  CONSTRAINT [DF_t_ItemMaster_IM_GUID]  DEFAULT (newid()) FOR [IM_GUID]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[t_ItemParameter]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[t_ItemParameter](
	[IP_ID] [int] IDENTITY(1,1) NOT NULL,
	[IP_GUID] [uniqueidentifier] NOT NULL,
	[IP_I_ID] [int] NOT NULL,
	[IP_P_ID] [int] NOT NULL,
	[IP_DataTable] [bit] NOT NULL,
	[IP_Chart] [bit] NOT NULL,
 CONSTRAINT [PK_t_ItemParameter] PRIMARY KEY CLUSTERED 
(
	[IP_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[t_ItemParameter] TO [ReportingAdmin] AS [dbo]

GO

GRANT INSERT ON [dbo].[t_ItemParameter] TO [ReportingAdmin] AS [dbo]

GO

GRANT SELECT ON [dbo].[t_ItemParameter] TO [ReportingAdmin] AS [dbo]

GO

GRANT UPDATE ON [dbo].[t_ItemParameter] TO [ReportingAdmin] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_t_ItemParameter_IP_GUID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_ItemParameter] ADD  CONSTRAINT [DF_t_ItemParameter_IP_GUID]  DEFAULT (newid()) FOR [IP_GUID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_t_ItemParameter_IP_DataTable]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_ItemParameter] ADD  CONSTRAINT [DF_t_ItemParameter_IP_DataTable]  DEFAULT ((1)) FOR [IP_DataTable]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_t_ItemParameter_IP_Chart]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_ItemParameter] ADD  CONSTRAINT [DF_t_ItemParameter_IP_Chart]  DEFAULT ((1)) FOR [IP_Chart]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[t_ItemParameterCalculation]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[t_ItemParameterCalculation](
	[IPC_ID] [int] IDENTITY(1,1) NOT NULL,
	[IPC_GUID] [uniqueidentifier] NOT NULL,
	[IPC_IP_ID] [int] NOT NULL,
	[IPC_Formula] [varchar](max) COLLATE Latin1_General_CI_AS NOT NULL,
 CONSTRAINT [PK_ItemParameterCalculation] PRIMARY KEY CLUSTERED 
(
	[IPC_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[t_ItemParameterCalculation] TO [ReportingAdmin] AS [dbo]

GO

GRANT INSERT ON [dbo].[t_ItemParameterCalculation] TO [ReportingAdmin] AS [dbo]

GO

GRANT SELECT ON [dbo].[t_ItemParameterCalculation] TO [ReportingAdmin] AS [dbo]

GO

GRANT UPDATE ON [dbo].[t_ItemParameterCalculation] TO [ReportingAdmin] AS [dbo]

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

GRANT DELETE ON [dbo].[t_Menu] TO [ReportingAdmin] AS [dbo]

GO

GRANT INSERT ON [dbo].[t_Menu] TO [ReportingAdmin] AS [dbo]

GO

GRANT SELECT ON [dbo].[t_Menu] TO [ReportingAdmin] AS [dbo]

GO

GRANT UPDATE ON [dbo].[t_Menu] TO [ReportingAdmin] AS [dbo]

GO

GRANT SELECT ON [dbo].[t_Menu] TO [ReportingDataUpdater] AS [dbo]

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

GRANT DELETE ON [dbo].[t_MenuFavorites] TO [ReportingAdmin] AS [dbo]

GO

GRANT INSERT ON [dbo].[t_MenuFavorites] TO [ReportingAdmin] AS [dbo]

GO

GRANT SELECT ON [dbo].[t_MenuFavorites] TO [ReportingAdmin] AS [dbo]

GO

GRANT UPDATE ON [dbo].[t_MenuFavorites] TO [ReportingAdmin] AS [dbo]

GO

GRANT SELECT ON [dbo].[t_MenuFavorites] TO [ReportingDataUpdater] AS [dbo]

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

GRANT DELETE ON [dbo].[t_MenuRibbons] TO [ReportingAdmin] AS [dbo]

GO

GRANT INSERT ON [dbo].[t_MenuRibbons] TO [ReportingAdmin] AS [dbo]

GO

GRANT SELECT ON [dbo].[t_MenuRibbons] TO [ReportingAdmin] AS [dbo]

GO

GRANT UPDATE ON [dbo].[t_MenuRibbons] TO [ReportingAdmin] AS [dbo]

GO

GRANT SELECT ON [dbo].[t_MenuRibbons] TO [ReportingDataUpdater] AS [dbo]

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

GRANT DELETE ON [dbo].[t_MenuStructure] TO [ReportingAdmin] AS [dbo]

GO

GRANT INSERT ON [dbo].[t_MenuStructure] TO [ReportingAdmin] AS [dbo]

GO

GRANT SELECT ON [dbo].[t_MenuStructure] TO [ReportingAdmin] AS [dbo]

GO

GRANT UPDATE ON [dbo].[t_MenuStructure] TO [ReportingAdmin] AS [dbo]

GO

GRANT SELECT ON [dbo].[t_MenuStructure] TO [ReportingDataUpdater] AS [dbo]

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

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__t_MenuStr__MS_Fa__370627FE]') AND type = 'D')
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

GRANT DELETE ON [dbo].[t_MenuUser] TO [ReportingAdmin] AS [dbo]

GO

GRANT INSERT ON [dbo].[t_MenuUser] TO [ReportingAdmin] AS [dbo]

GO

GRANT SELECT ON [dbo].[t_MenuUser] TO [ReportingAdmin] AS [dbo]

GO

GRANT UPDATE ON [dbo].[t_MenuUser] TO [ReportingAdmin] AS [dbo]

GO

GRANT SELECT ON [dbo].[t_MenuUser] TO [ReportingDataUpdater] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_t_MenuUser_MU_Prozent]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_MenuUser] ADD  CONSTRAINT [DF_t_MenuUser_MU_Prozent]  DEFAULT ((0.37)) FOR [MU_Prozent]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__t_MenuUse__MU_Co__38EE7070]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_MenuUser] ADD  DEFAULT ((12632256)) FOR [MU_Color10]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__t_MenuUse__MU_Co__39E294A9]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_MenuUser] ADD  DEFAULT ((0)) FOR [MU_Color11]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__t_MenuUse__MU_Co__3AD6B8E2]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_MenuUser] ADD  DEFAULT ((12632256)) FOR [MU_Color20]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__t_MenuUse__MU_Co__3BCADD1B]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_MenuUser] ADD  DEFAULT ((0)) FOR [MU_Color21]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__t_MenuUse__MU_Co__3CBF0154]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_MenuUser] ADD  DEFAULT ((12632256)) FOR [MU_Color30]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__t_MenuUse__MU_Co__3DB3258D]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_MenuUser] ADD  DEFAULT ((0)) FOR [MU_Color31]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[t_Monate]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[t_Monate](
	[Monat] [int] NOT NULL,
	[MonatName] [varchar](50) COLLATE Latin1_General_CI_AS NOT NULL,
 CONSTRAINT [PK_t_Monate] PRIMARY KEY CLUSTERED 
(
	[Monat] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[t_Monate] TO [ReportingAdmin] AS [dbo]

GO

GRANT INSERT ON [dbo].[t_Monate] TO [ReportingAdmin] AS [dbo]

GO

GRANT SELECT ON [dbo].[t_Monate] TO [ReportingAdmin] AS [dbo]

GO

GRANT UPDATE ON [dbo].[t_Monate] TO [ReportingAdmin] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[t_Owner]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[t_Owner](
	[O_ID] [int] IDENTITY(1,1) NOT NULL,
	[O_GUID] [uniqueidentifier] NOT NULL,
	[O_Name] [varchar](255) COLLATE Latin1_General_CI_AS NOT NULL,
	[O_ShortName] [varchar](50) COLLATE Latin1_General_CI_AS NULL,
	[O_LogoPath] [varchar](900) COLLATE Latin1_General_CI_AS NULL,
 CONSTRAINT [PK_t_Owner] PRIMARY KEY CLUSTERED 
(
	[O_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[t_Owner] TO [ReportingAdmin] AS [dbo]

GO

GRANT INSERT ON [dbo].[t_Owner] TO [ReportingAdmin] AS [dbo]

GO

GRANT SELECT ON [dbo].[t_Owner] TO [ReportingAdmin] AS [dbo]

GO

GRANT UPDATE ON [dbo].[t_Owner] TO [ReportingAdmin] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_t_Owner_O_GUID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_Owner] ADD  CONSTRAINT [DF_t_Owner_O_GUID]  DEFAULT (newid()) FOR [O_GUID]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[t_Parameter]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[t_Parameter](
	[P_ID] [int] IDENTITY(1,1) NOT NULL,
	[P_Name] [varchar](50) COLLATE Latin1_General_CI_AS NOT NULL,
	[P_GUID] [uniqueidentifier] NOT NULL,
	[P_FullName] [varchar](255) COLLATE Latin1_General_CI_AS NULL,
	[P_Unit] [varchar](50) COLLATE Latin1_General_CI_AS NULL,
 CONSTRAINT [PK_t_Parameter] PRIMARY KEY CLUSTERED 
(
	[P_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[t_Parameter] TO [ReportingAdmin] AS [dbo]

GO

GRANT INSERT ON [dbo].[t_Parameter] TO [ReportingAdmin] AS [dbo]

GO

GRANT SELECT ON [dbo].[t_Parameter] TO [ReportingAdmin] AS [dbo]

GO

GRANT UPDATE ON [dbo].[t_Parameter] TO [ReportingAdmin] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_t_Parameter_P_GUID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_Parameter] ADD  CONSTRAINT [DF_t_Parameter_P_GUID]  DEFAULT (newid()) FOR [P_GUID]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[t_Reporting]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[t_Reporting](
	[R_ID] [int] IDENTITY(1,1) NOT NULL,
	[R_GUID] [uniqueidentifier] NOT NULL,
	[R_Name] [varchar](50) COLLATE Latin1_General_CI_AS NOT NULL,
	[R_FileName] [varchar](255) COLLATE Latin1_General_CI_AS NOT NULL,
 CONSTRAINT [PK_t_Reporting] PRIMARY KEY CLUSTERED 
(
	[R_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[t_Reporting] TO [ReportingAdmin] AS [dbo]

GO

GRANT INSERT ON [dbo].[t_Reporting] TO [ReportingAdmin] AS [dbo]

GO

GRANT SELECT ON [dbo].[t_Reporting] TO [ReportingAdmin] AS [dbo]

GO

GRANT UPDATE ON [dbo].[t_Reporting] TO [ReportingAdmin] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_t_Reporting_R_GUID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_Reporting] ADD  CONSTRAINT [DF_t_Reporting_R_GUID]  DEFAULT (newid()) FOR [R_GUID]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[t_ReportingItems]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[t_ReportingItems](
	[RI_GUID] [uniqueidentifier] NOT NULL,
	[RI_R_ID] [int] NOT NULL,
	[RI_I_Type] [char](1) COLLATE Latin1_General_CI_AS NOT NULL,
	[RI_I_ID] [int] NOT NULL,
	[RI_SortID] [varchar](255) COLLATE Latin1_General_CI_AS NULL,
	[RI_OwnerId] [int] NULL,
 CONSTRAINT [PK_t_ReportingItems] PRIMARY KEY CLUSTERED 
(
	[RI_GUID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[t_ReportingItems] TO [ReportingAdmin] AS [dbo]

GO

GRANT INSERT ON [dbo].[t_ReportingItems] TO [ReportingAdmin] AS [dbo]

GO

GRANT SELECT ON [dbo].[t_ReportingItems] TO [ReportingAdmin] AS [dbo]

GO

GRANT UPDATE ON [dbo].[t_ReportingItems] TO [ReportingAdmin] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_t_ReportingItems_RI_GUID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[t_ReportingItems] ADD  CONSTRAINT [DF_t_ReportingItems_RI_GUID]  DEFAULT (newid()) FOR [RI_GUID]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Web_Charts]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[Web_Charts](
	[WC_ID] [int] IDENTITY(1,1) NOT NULL,
	[WC_GUID] [uniqueidentifier] NOT NULL,
	[WC_Title] [varchar](255) COLLATE Latin1_General_CI_AS NOT NULL,
	[WC_Sql] [varchar](1000) COLLATE Latin1_General_CI_AS NOT NULL,
	[WC_YUnit] [varchar](50) COLLATE Latin1_General_CI_AS NULL,
	[WC_ChartType] [varchar](25) COLLATE Latin1_General_CI_AS NOT NULL,
	[WC_Columns] [varchar](255) COLLATE Latin1_General_CI_AS NULL,
	[WC_Copyright] [varchar](255) COLLATE Latin1_General_CI_AS NULL,
	[WC_ExportDataTable] [bit] NOT NULL,
	[WC_ColumnsDataTable] [varchar](50) COLLATE Latin1_General_CI_AS NULL,
	[WC_Width] [int] NULL,
	[WC_Height] [int] NULL,
 CONSTRAINT [PK_Web_Charts] PRIMARY KEY CLUSTERED 
(
	[WC_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[Web_Charts] TO [ReportingAdmin] AS [dbo]

GO

GRANT INSERT ON [dbo].[Web_Charts] TO [ReportingAdmin] AS [dbo]

GO

GRANT SELECT ON [dbo].[Web_Charts] TO [ReportingAdmin] AS [dbo]

GO

GRANT UPDATE ON [dbo].[Web_Charts] TO [ReportingAdmin] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_Table_1_WC_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[Web_Charts] ADD  CONSTRAINT [DF_Table_1_WC_ID]  DEFAULT (newid()) FOR [WC_GUID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_Web_Charts_WC_ExportDataTable]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[Web_Charts] ADD  CONSTRAINT [DF_Web_Charts_WC_ExportDataTable]  DEFAULT ((0)) FOR [WC_ExportDataTable]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_Web_Charts_WC_Width]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[Web_Charts] ADD  CONSTRAINT [DF_Web_Charts_WC_Width]  DEFAULT ((700)) FOR [WC_Width]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_Web_Charts_WC_Height]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[Web_Charts] ADD  CONSTRAINT [DF_Web_Charts_WC_Height]  DEFAULT ((500)) FOR [WC_Height]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Web_Charts_Target]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[Web_Charts_Target](
	[WCT_ID] [uniqueidentifier] NOT NULL,
	[WCT_WC_ID] [int] NOT NULL,
	[WCT_TargetPath] [varchar](255) COLLATE Latin1_General_CI_AS NOT NULL,
 CONSTRAINT [PK_Web_Charts_Target] PRIMARY KEY CLUSTERED 
(
	[WCT_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[Web_Charts_Target] TO [ReportingAdmin] AS [dbo]

GO

GRANT INSERT ON [dbo].[Web_Charts_Target] TO [ReportingAdmin] AS [dbo]

GO

GRANT SELECT ON [dbo].[Web_Charts_Target] TO [ReportingAdmin] AS [dbo]

GO

GRANT UPDATE ON [dbo].[Web_Charts_Target] TO [ReportingAdmin] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_Web_Charts_Target_WCT_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[Web_Charts_Target] ADD  CONSTRAINT [DF_Web_Charts_Target_WCT_ID]  DEFAULT (newid()) FOR [WCT_ID]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[WEB_Reporting]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[WEB_Reporting](
	[WR_ID] [int] IDENTITY(1,1) NOT NULL,
	[WR_Name] [varchar](255) COLLATE Latin1_General_CI_AS NOT NULL,
	[WR_FileName] [varchar](255) COLLATE Latin1_General_CI_AS NOT NULL,
	[WR_SQL] [varchar](max) COLLATE Latin1_General_CI_AS NOT NULL,
	[WR_GUID] [uniqueidentifier] NOT NULL,
	[WR_SortID] [varchar](50) COLLATE Latin1_General_CI_AS NULL,
	[WR_SourceID] [varchar](50) COLLATE Latin1_General_CI_AS NULL,
	[WR_Author] [varchar](255) COLLATE Latin1_General_CI_AS NULL,
	[WR_AddInfos] [varchar](max) COLLATE Latin1_General_CI_AS NULL,
	[WR_ShortName] [varchar](50) COLLATE Latin1_General_CI_AS NULL,
	[WR_BackgroundImagePath] [varchar](900) COLLATE Latin1_General_CI_AS NULL,
	[WR_LogoPath] [varchar](900) COLLATE Latin1_General_CI_AS NULL,
	[WR_TYPE] [varchar](15) COLLATE Latin1_General_CI_AS NULL,
	[WR_C_ChartType] [varchar](25) COLLATE Latin1_General_CI_AS NULL,
	[WR_C_Y_Unit] [varchar](255) COLLATE Latin1_General_CI_AS NULL,
	[WR_C_Source_ID] [varchar](255) COLLATE Latin1_General_CI_AS NULL,
	[WR_C_SortID] [varchar](25) COLLATE Latin1_General_CI_AS NULL,
	[WR_C_LegendLength] [int] NULL,
	[WR_C_Columns] [varchar](255) COLLATE Latin1_General_CI_AS NULL,
	[WR_C_ColumnsDataTable] [varchar](255) COLLATE Latin1_General_CI_AS NULL,
	[WR_ShowInToc] [bit] NOT NULL,
	[WR_Title] [varchar](255) COLLATE Latin1_General_CI_AS NULL,
	[WR_Landscape] [bit] NOT NULL,
 CONSTRAINT [PK_WEB_Reporting] PRIMARY KEY CLUSTERED 
(
	[WR_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[WEB_Reporting] TO [ReportingAdmin] AS [dbo]

GO

GRANT INSERT ON [dbo].[WEB_Reporting] TO [ReportingAdmin] AS [dbo]

GO

GRANT SELECT ON [dbo].[WEB_Reporting] TO [ReportingAdmin] AS [dbo]

GO

GRANT UPDATE ON [dbo].[WEB_Reporting] TO [ReportingAdmin] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_WEB_Reporting_WR_GUID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[WEB_Reporting] ADD  CONSTRAINT [DF_WEB_Reporting_WR_GUID]  DEFAULT (newid()) FOR [WR_GUID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__WEB_Repor__WR_TY__4D2A7347]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[WEB_Reporting] ADD  CONSTRAINT [DF__WEB_Repor__WR_TY__4D2A7347]  DEFAULT ('TABLE') FOR [WR_TYPE]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_WEB_Reporting_WR_ShowInToc]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[WEB_Reporting] ADD  CONSTRAINT [DF_WEB_Reporting_WR_ShowInToc]  DEFAULT ((1)) FOR [WR_ShowInToc]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_WEB_Reporting_WR_Landscape]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[WEB_Reporting] ADD  CONSTRAINT [DF_WEB_Reporting_WR_Landscape]  DEFAULT ((1)) FOR [WR_Landscape]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[WEB_ReportingChart]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[WEB_ReportingChart](
	[C_ID] [int] IDENTITY(1,1) NOT NULL,
	[C_Name] [varchar](255) COLLATE Latin1_General_CI_AS NULL,
	[C_WR_ID] [int] NULL,
	[C_ChartType] [varchar](25) COLLATE Latin1_General_CI_AS NULL,
	[C_Y_Unit] [varchar](255) COLLATE Latin1_General_CI_AS NULL,
	[C_Source_ID] [varchar](255) COLLATE Latin1_General_CI_AS NULL,
	[C_SortID] [varchar](25) COLLATE Latin1_General_CI_AS NULL,
	[C_LegendLength] [int] NULL,
	[C_Columns] [varchar](255) COLLATE Latin1_General_CI_AS NULL,
	[C_ColumnsDataTable] [varchar](255) COLLATE Latin1_General_CI_AS NULL,
	[C_Title] [varchar](255) COLLATE Latin1_General_CI_AS NULL
) ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[WEB_ReportingChart] TO [ReportingAdmin] AS [dbo]

GO

GRANT INSERT ON [dbo].[WEB_ReportingChart] TO [ReportingAdmin] AS [dbo]

GO

GRANT SELECT ON [dbo].[WEB_ReportingChart] TO [ReportingAdmin] AS [dbo]

GO

GRANT UPDATE ON [dbo].[WEB_ReportingChart] TO [ReportingAdmin] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[WEB_ReportingTarget]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[WEB_ReportingTarget](
	[RT_GUID] [uniqueidentifier] NOT NULL,
	[RT_FileName] [varchar](255) COLLATE Latin1_General_CI_AS NOT NULL,
	[RT_Target] [varchar](900) COLLATE Latin1_General_CI_AS NOT NULL,
 CONSTRAINT [PK_WEB_ReportingTarget] PRIMARY KEY CLUSTERED 
(
	[RT_GUID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[WEB_ReportingTarget] TO [ReportingAdmin] AS [dbo]

GO

GRANT INSERT ON [dbo].[WEB_ReportingTarget] TO [ReportingAdmin] AS [dbo]

GO

GRANT SELECT ON [dbo].[WEB_ReportingTarget] TO [ReportingAdmin] AS [dbo]

GO

GRANT UPDATE ON [dbo].[WEB_ReportingTarget] TO [ReportingAdmin] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_WEB_ReportingTarget_RT_GUID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[WEB_ReportingTarget] ADD  CONSTRAINT [DF_WEB_ReportingTarget_RT_GUID]  DEFAULT (newid()) FOR [RT_GUID]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Web_Tables]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[Web_Tables](
	[WT_ID] [int] IDENTITY(1,1) NOT NULL,
	[WT_GUID] [uniqueidentifier] NOT NULL,
	[WT_Name] [varchar](255) COLLATE Latin1_General_CI_AS NOT NULL,
	[WT_SQL] [varchar](900) COLLATE Latin1_General_CI_AS NOT NULL,
	[WT_type] [varchar](20) COLLATE Latin1_General_CI_AS NULL,
 CONSTRAINT [PK_Web_Tables] PRIMARY KEY CLUSTERED 
(
	[WT_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[Web_Tables] TO [ReportingAdmin] AS [dbo]

GO

GRANT INSERT ON [dbo].[Web_Tables] TO [ReportingAdmin] AS [dbo]

GO

GRANT SELECT ON [dbo].[Web_Tables] TO [ReportingAdmin] AS [dbo]

GO

GRANT UPDATE ON [dbo].[Web_Tables] TO [ReportingAdmin] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_Web_Tables_WT_GUID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[Web_Tables] ADD  CONSTRAINT [DF_Web_Tables_WT_GUID]  DEFAULT (newid()) FOR [WT_GUID]
END


GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF__Web_Table__WT_ty__4B422AD5]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[Web_Tables] ADD  DEFAULT ('inc') FOR [WT_type]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Web_Tables_Targets]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[Web_Tables_Targets](
	[WTT_ID] [uniqueidentifier] NOT NULL,
	[WTT_WT_ID] [int] NOT NULL,
	[WTT_TargetPath] [varchar](900) COLLATE Latin1_General_CI_AS NOT NULL,
 CONSTRAINT [PK_Web_Tables_Targets] PRIMARY KEY CLUSTERED 
(
	[WTT_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
END

GO

GRANT DELETE ON [dbo].[Web_Tables_Targets] TO [ReportingAdmin] AS [dbo]

GO

GRANT INSERT ON [dbo].[Web_Tables_Targets] TO [ReportingAdmin] AS [dbo]

GO

GRANT SELECT ON [dbo].[Web_Tables_Targets] TO [ReportingAdmin] AS [dbo]

GO

GRANT UPDATE ON [dbo].[Web_Tables_Targets] TO [ReportingAdmin] AS [dbo]

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DF_Web_Tables_Targets_WTT_ID]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[Web_Tables_Targets] ADD  CONSTRAINT [DF_Web_Tables_Targets_WTT_ID]  DEFAULT (newid()) FOR [WTT_ID]
END


GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[ALT_spGEN_Prepare_Reports]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[ALT_spGEN_Prepare_Reports] AS' 
END

GO


ALTER proc [dbo].[ALT_spGEN_Prepare_Reports]

/*
Berichte vorbereiten

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try

declare @Jahr int, @VJahr int

set @Jahr = YEAR(getdate())
set @VJahr = YEAR(getdate())-1

create table #erg(R_Name varchar(255)
	, R_SQL varchar(max)
	, R_FileName varchar(255)
	, R_Title varchar(255)
	, R_SortID varchar(50)
	, R_Author varchar(255)
	)


insert into #erg(R_Name
	, R_SQL
	, R_FileName
	, R_Title
	, R_SortID
	, R_Author)
select 'Owner_'+cast(I_O_ID as varchar(25))+'_Item_'+cast(I_ID as varchar(25))+'_'+CAST(@jahr as varchar(25))
	, 'EXEC dbo.spREP_Item_Jahr '+CAST(I_ID as varchar(25))+', '+CAST(@Jahr as varchar(4))
	, 'Reporting_Owner_'+cast(I_O_ID as varchar(25))+'.pdf'
	, I_ReportName+' '+I_Name+' '+CAST(@Jahr as varchar(4))
	, '900'+dbo.formatnum(I_ID, 10,0)+'A'
	, O_name
from dbo.t_Item i inner join t_owner o
	on i.i_O_id=o.O_ID

union

select 'Owner_'+cast(I_O_ID as varchar(25))+'_Item_'+cast(I_ID as varchar(25))+'_'+CAST(@vjahr as varchar(25))
	, 'EXEC dbo.spREP_Item_Jahr '+CAST(I_ID as varchar(25))+', '+CAST(@vJahr as varchar(4))
	, 'Reporting_Owner_'+cast(I_O_ID as varchar(25))+'.pdf'
	, I_ReportName+' '+I_Name+' '+CAST(@vJahr as varchar(4))
	, '900'+dbo.formatnum(I_ID, 10,0)+'B'
	, O_name
from dbo.t_Item i inner join t_owner o
	on i.i_O_id=o.O_ID

union

select 'Owner_'+cast(AG_O_ID as varchar(25))+'_Agg_'+cast(AG_ID as varchar(25))+'_'+CAST(@jahr as varchar(25))
	, 'EXEC spREP_Aggregat_Jahr '+CAST(AG_ID as varchar(25))+', '+CAST(@Jahr as varchar(4))
	, 'Reporting_Owner_'+cast(AG_O_ID as varchar(25))+'.pdf'
	, AG_ReportName+' '+AG_Name+' '+CAST(@Jahr as varchar(4))
	, '100'+dbo.formatnum(AG_ID, 10,0)+'A'
	, O_name
from dbo.t_Aggregate a inner join t_owner o
	on a.AG_O_id=o.O_ID

union

select 'Owner_'+cast(AG_O_ID as varchar(25))+'_Agg_'+cast(AG_ID as varchar(25))+'_'+CAST(@Vjahr as varchar(25))
	, 'EXEC spREP_Aggregat_Jahr '+CAST(AG_ID as varchar(25))+', '+CAST(@VJahr as varchar(4))
	, 'Reporting_Owner_'+cast(AG_O_ID as varchar(25))+'.pdf'
	, AG_ReportName+' '+AG_Name+' '+CAST(@VJahr as varchar(4))
	, '100'+dbo.formatnum(AG_ID, 10,0)+'B'
	, O_name
from dbo.t_Aggregate a  inner join t_owner o
	on a.AG_O_id=o.O_ID

UNION

-- Einzelreports Item Total
select 'Owner_'+cast(I_O_ID as varchar(25))+'_Item_'+cast(I_ID as varchar(25))+'_T'
	, 'EXEC dbo.spREP_Item_Total '+CAST(I_ID as varchar(25))
	, 'Reporting_Owner_'+cast(I_O_ID as varchar(25))+'_Item_'+cast(I_ID as varchar(25))+'.pdf'
	, I_ReportName+' '+I_Name
	, '800'+dbo.formatnum(I_ID, 10,0)+'A'
	, O_name
from dbo.t_Item i inner join t_owner o
	on i.i_O_id=o.O_ID
	
UNION

-- Einzelreports Item Jahr
select 'Owner_'+cast(I_O_ID as varchar(25))+'_Item_E_'+cast(I_ID as varchar(25))+'_'+CAST(@jahr as varchar(25))
	, 'EXEC dbo.spREP_Item_Jahr '+CAST(I_ID as varchar(25))+', '+CAST(@Jahr as varchar(4))
	, 'Reporting_Owner_'+cast(I_O_ID as varchar(25))+'_Item_'+cast(I_ID as varchar(25))+'.pdf'
	, I_ReportName+' '+I_Name+' '+CAST(@Jahr as varchar(4))
	, '900'+dbo.formatnum(I_ID, 10,0)+'A'
	, O_name
from dbo.t_Item i inner join t_owner o
	on i.i_O_id=o.O_ID
	
UNION

-- Einzelreports Item Vorjahr
select 'Owner_'+cast(I_O_ID as varchar(25))+'_Item_E_'+cast(I_ID as varchar(25))+'_'+CAST(@vjahr as varchar(25))
	, 'EXEC dbo.spREP_Item_Jahr '+CAST(I_ID as varchar(25))+', '+CAST(@vJahr as varchar(4))
	, 'Reporting_Owner_'+cast(I_O_ID as varchar(25))+'_Item_'+cast(I_ID as varchar(25))+'.pdf'
	, I_ReportName+' '+I_Name+' '+CAST(@VJahr as varchar(4))
	, '900'+dbo.formatnum(I_ID, 10,0)+'B'
	, O_name
from dbo.t_Item i inner join t_owner o
	on i.i_O_id=o.O_ID


update dbo.web_reporting
set 	[WR_Name] = R_Title,
	[WR_FileName] = R_FileName,
	[WR_SQL] = R_SQL,
	[WR_SortID] = R_SortID,
	WR_Author=R_Author
from #erg inner join web_reporting w
	on #erg.R_Name=w.WR_SourceID


insert into dbo.web_reporting(	[WR_Name],
	[WR_FileName],
	[WR_SQL],
	[WR_SortID],
	[WR_SourceID],
	WR_Author)
select R_Title
	, R_FileName
	, R_SQL
	, R_SortID
	, R_Name
	, R_Author
from #erg left join web_reporting w
	on #erg.R_Name=w.WR_SourceID
where WR_ID is null
order by R_SortID



create table #chart(C_Name varchar(255)
	, C_WR_ID int
	, C_ChartType char(2)
	, C_X_Row int
	, C_Datarow_1 int
	, C_Datarow_2 int
	, C_Datarow_3 int
	, C_Label_1 varchar(50)
	, C_Label_2 varchar(50)
	, C_Label_3 varchar(50)
	, C_Y_Unit varchar(255)
	, C_Source_ID varchar(255)
	, C_ItemSource_ID varchar(255)
	, C_SortID varchar(25)
	, C_LegendLength int default 3
	)
	

insert into #chart(C_ItemSource_ID
	, C_Source_ID
	, C_Name
	, C_ChartType
	, C_Y_Unit
	, C_X_Row
	, C_Datarow_1
	, C_Datarow_2
	, C_Label_1
	, C_Label_2
	, C_LegendLength
)

select 'Owner_'+cast(I_O_ID as varchar(25))+'_Item_'+cast(I_ID as varchar(25))+'_'+CAST(@jahr as varchar(25))
	, 'Owner_'+cast(I_O_ID as varchar(25))+'_Item_'+cast(I_ID as varchar(25))+'_'+CAST(@jahr as varchar(25))+'_Balken_SollIst'
	, I_Groesse2+' '+I_Name+' '+CAST(@jahr as varchar(25))
	, 'B'
	, I_Einheit2
	, 1
	, 5
	, 6
	, 'Soll'
	, 'Ist'
	, 3
from dbo.t_Item i inner join t_owner o
	on i.i_O_id=o.O_ID	

UNION

select 'Owner_'+cast(I_O_ID as varchar(25))+'_Item_'+cast(I_ID as varchar(25))+'_'+CAST(@vjahr as varchar(25))
	, 'Owner_'+cast(I_O_ID as varchar(25))+'_Item_'+cast(I_ID as varchar(25))+'_'+CAST(@vjahr as varchar(25))+'_Balken_SollIst'
	, I_Groesse2+' '+I_Name+' '+CAST(@vjahr as varchar(25))
	, 'B'
	, I_Einheit2
	, 1
	, 5
	, 6
	, 'Soll'
	, 'Ist'
	, 3
from dbo.t_Item i inner join t_owner o
	on i.i_O_id=o.O_ID

UNION

select 'Owner_'+cast(I_O_ID as varchar(25))+'_Item_'+cast(I_ID as varchar(25))+'_'+CAST(@jahr as varchar(25))
	, 'Owner_'+cast(I_O_ID as varchar(25))+'_Item_'+cast(I_ID as varchar(25))+'_'+CAST(@jahr as varchar(25))+'_Linie_KumSollIst'
	, 'Kum. '+I_Groesse2+' '+I_Name+' '+CAST(@jahr as varchar(25))
	, 'L'
	, I_Einheit2
	, 1
	, 11
	, 12
	, 'Soll'
	, 'Ist'
	, 3
from dbo.t_Item i inner join t_owner o
	on i.i_O_id=o.O_ID	

UNION

select 'Owner_'+cast(I_O_ID as varchar(25))+'_Item_'+cast(I_ID as varchar(25))+'_'+CAST(@vjahr as varchar(25))
	, 'Owner_'+cast(I_O_ID as varchar(25))+'_Item_'+cast(I_ID as varchar(25))+'_'+CAST(@vjahr as varchar(25))+'_Linie_KumSollIst'
	, 'Kum. '+I_Groesse2+' '+I_Name+' '+CAST(@vjahr as varchar(25))
	, 'L'
	, I_Einheit2
	, 1
	, 11
	, 12
	, 'Soll'
	, 'Ist'
	, 3
from dbo.t_Item i inner join t_owner o
	on i.i_O_id=o.O_ID

UNION

select 'Owner_'+cast(AG_O_ID as varchar(25))+'_Agg_'+cast(AG_ID as varchar(25))+'_'+CAST(@jahr as varchar(25))
	, 'Owner_'+cast(AG_O_ID as varchar(25))+'_Agg_'+cast(AG_ID as varchar(25))+'_'+CAST(@jahr as varchar(25))+'_Balken_SollIst'
	, AG_Groesse2+' '+AG_Name+' '+CAST(@jahr as varchar(25))
	, 'B'
	, AG_Einheit2
	, 1
	, 5
	, 6
	, 'Soll'
	, 'Ist'
	, 3
from dbo.t_Aggregate i inner join t_owner o
	on i.ag_O_id=o.O_ID

UNION

select 'Owner_'+cast(AG_O_ID as varchar(25))+'_Agg_'+cast(AG_ID as varchar(25))+'_'+CAST(@vjahr as varchar(25))
	, 'Owner_'+cast(AG_O_ID as varchar(25))+'_Agg_'+cast(AG_ID as varchar(25))+'_'+CAST(@vjahr as varchar(25))+'_Balken_SollIst'
	, AG_Groesse2+' '+AG_Name+' '+CAST(@vjahr as varchar(25))
	, 'B'
	, AG_Einheit2
	, 1
	, 5
	, 6
	, 'Soll'
	, 'Ist'
	, 3
from dbo.t_Aggregate i inner join t_owner o
	on i.ag_O_id=o.O_ID

UNION

select 'Owner_'+cast(AG_O_ID as varchar(25))+'_Agg_'+cast(AG_ID as varchar(25))+'_'+CAST(@jahr as varchar(25))
	, 'Owner_'+cast(AG_O_ID as varchar(25))+'_Agg_'+cast(AG_ID as varchar(25))+'_'+CAST(@jahr as varchar(25))+'_Linie_KumSollIst'
	, 'Kum. '+AG_Groesse2+' '+AG_Name+' '+CAST(@jahr as varchar(25))
	, 'L'
	, AG_Einheit2
	, 1
	, 11
	, 12
	, 'Soll'
	, 'Ist'
	, 3
from dbo.t_Aggregate i inner join t_owner o
	on i.ag_O_id=o.O_ID	

UNION

select 'Owner_'+cast(AG_O_ID as varchar(25))+'_Agg_'+cast(AG_ID as varchar(25))+'_'+CAST(@vjahr as varchar(25))
	, 'Owner_'+cast(AG_O_ID as varchar(25))+'_Agg_'+cast(AG_ID as varchar(25))+'_'+CAST(@vjahr as varchar(25))+'_Linie_KumSollIst'
	, 'Kum. '+AG_Groesse2+' '+AG_Name+' '+CAST(@vjahr as varchar(25))
	, 'L'
	, AG_Einheit2
	, 1
	, 11
	, 12
	, 'Soll'
	, 'Ist'
	, 3
from dbo.t_Aggregate i inner join t_owner o
	on i.ag_O_id=o.O_ID


UNION

select 'Owner_'+cast(I_O_ID as varchar(25))+'_Item_E_'+cast(I_ID as varchar(25))+'_'+CAST(@jahr as varchar(25))
	, 'Owner_'+cast(I_O_ID as varchar(25))+'_Item_E_'+cast(I_ID as varchar(25))+'_'+CAST(@jahr as varchar(25))+'_Balken_SollIst'
	, I_Groesse2+' '+I_Name+' '+CAST(@jahr as varchar(25))
	, 'B'
	, I_Einheit2
	, 1
	, 5
	, 6
	, 'Soll'
	, 'Ist'
	, 3
from dbo.t_Item i inner join t_owner o
	on i.i_O_id=o.O_ID	

UNION

select 'Owner_'+cast(I_O_ID as varchar(25))+'_Item_E_'+cast(I_ID as varchar(25))+'_'+CAST(@vjahr as varchar(25))
	, 'Owner_'+cast(I_O_ID as varchar(25))+'_Item_E_'+cast(I_ID as varchar(25))+'_'+CAST(@vjahr as varchar(25))+'_Balken_SollIst'
	, I_Groesse2+' '+I_Name+' '+CAST(@vjahr as varchar(25))
	, 'B'
	, I_Einheit2
	, 1
	, 5
	, 6
	, 'Soll'
	, 'Ist'
	, 3
from dbo.t_Item i inner join t_owner o
	on i.i_O_id=o.O_ID

UNION

select 'Owner_'+cast(I_O_ID as varchar(25))+'_Item_E_'+cast(I_ID as varchar(25))+'_'+CAST(@jahr as varchar(25))
	, 'Owner_'+cast(I_O_ID as varchar(25))+'_Item_E_'+cast(I_ID as varchar(25))+'_'+CAST(@jahr as varchar(25))+'_Linie_KumSollIst'
	, 'Kum. '+I_Groesse2+' '+I_Name+' '+CAST(@jahr as varchar(25))
	, 'L'
	, I_Einheit2
	, 1
	, 11
	, 12
	, 'Soll'
	, 'Ist'
	, 3
from dbo.t_Item i inner join t_owner o
	on i.i_O_id=o.O_ID	

UNION

select 'Owner_'+cast(I_O_ID as varchar(25))+'_Item_E_'+cast(I_ID as varchar(25))+'_'+CAST(@vjahr as varchar(25))
	, 'Owner_'+cast(I_O_ID as varchar(25))+'_Item_E_'+cast(I_ID as varchar(25))+'_'+CAST(@vjahr as varchar(25))+'_Linie_KumSollIst'
	, 'Kum. '+I_Groesse2+' '+I_Name+' '+CAST(@vjahr as varchar(25))
	, 'L'
	, I_Einheit2
	, 1
	, 11
	, 12
	, 'Soll'
	, 'Ist'
	, 3
from dbo.t_Item i inner join t_owner o
	on i.i_O_id=o.O_ID


UNION

select 'Owner_'+cast(I_O_ID as varchar(25))+'_Item_'+cast(I_ID as varchar(25))+'_T'
	, 'Owner_'+cast(I_O_ID as varchar(25))+'_Item_'+cast(I_ID as varchar(25))+'_T_Balken_SollIst'
	, I_Groesse2+' '+I_Name
	, 'B'
	, I_Einheit2
	, 1
	, 5
	, 6
	, 'Soll'
	, 'Ist'
	, 4
from dbo.t_Item i inner join t_owner o
	on i.i_O_id=o.O_ID	
	
UNION

select 'Owner_'+cast(I_O_ID as varchar(25))+'_Item_'+cast(I_ID as varchar(25))+'_T'
	, 'Owner_'+cast(I_O_ID as varchar(25))+'_Item_'+cast(I_ID as varchar(25))+'_T_Linie_KumSollIst'
	, 'Kum. '+I_Groesse2+' '+I_Name
	, 'L'
	, I_Einheit2
	, 1
	, 11
	, 12
	, 'Soll'
	, 'Ist'
	, 4
from dbo.t_Item i inner join t_owner o
	on i.i_O_id=o.O_ID


update #chart
set C_WR_ID=WR_ID
from #chart inner join WEB_Reporting w
	on #chart.C_ItemSource_ID=w.WR_SourceID


update web_reportingchart
set 
	C_Name=c.C_Name
	, C_WR_ID=c.C_WR_ID
	, C_ChartType=c.C_ChartType
	, C_X_Row=c.C_X_Row
	, C_Datarow_1=c.C_Datarow_1
	, C_Datarow_2=c.C_Datarow_2
	, C_Datarow_3=c.C_Datarow_3
	, C_Label_1=c.C_Label_1
	, C_Label_2=c.C_Label_2
	, C_Label_3=c.C_Label_3
	, C_Y_Unit=c.C_Y_Unit
	, C_Source_ID=c.C_Source_ID
	, C_SortID=c.C_SortID
	, C_LegendLength=c.C_LegendLength
from #chart c inner join web_reportingchart wc
	on c.C_Source_ID=wc.c_source_id


insert into web_reportingchart
(
	C_Name
	, C_WR_ID
	, C_ChartType
	, C_X_Row
	, C_Datarow_1
	, C_Datarow_2
	, C_Datarow_3
	, C_Label_1
	, C_Label_2
	, C_Label_3
	, C_Y_Unit
	, C_Source_ID
	, C_SortID
	, C_LegendLength
	)
select c.C_Name
	, c.C_WR_ID
	, c.C_ChartType
	, c.C_X_Row
	, c.C_Datarow_1
	, c.C_Datarow_2
	, c.C_Datarow_3
	, c.C_Label_1
	, c.C_Label_2
	, c.C_Label_3
	, c.C_Y_Unit
	, c.C_Source_ID
	, c.C_SortID
	, c.C_LegendLength
from #chart c left join web_reportingchart wc
	on c.C_Source_ID=wc.c_source_id
where wc.c_id is null



--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
--end catch





GO

GRANT EXECUTE ON [dbo].[ALT_spGEN_Prepare_Reports] TO [ReportingAdmin] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spGEN_Prepare]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spGEN_Prepare] AS' 
END

GO


ALTER proc [dbo].[spGEN_Prepare]

/*
Daten aufbereiten

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try


-- Jahr ermitteln
update t_Itemdata
set ID_Jahr=CAST(left(ID_datum,4) as int)
where ISNULL(ID_Jahr,-1)<>CAST(left(ID_datum,4) as int)

-- Monat ermitteln
update t_Itemdata
set ID_Monat=CAST(substring(ID_datum, 5,2) as int)
where ISNULL(ID_Monat,99)<>CAST(substring(ID_datum, 5,2) as int)

-- Tag ermitteln oder setzen auf letzten Tag des Monats, falls nur Monatsangabe
update t_ItemData set ID_Tag = cast(RIGHT(ID_Datum, 2) as int) where LEN(ID_Datum)=8
	and isnull(ID_Tag, 255) <> cast(RIGHT(ID_Datum, 2) as int)

update t_ItemData set ID_Tag = 0 where LEN(ID_Datum)<8 and isnull(ID_Tag, 255)<>0

-- Datum ermitteln für Factor-Checks
update t_ItemData set ID_Datum1 = convert(smalldatetime, cast(ID_Jahr*10000+ID_Monat*100+ID_Tag as varchar(8)), 112)
where ID_Tag>0

update t_ItemData set ID_Datum1 = dateadd(dd, -1, dateadd(mm, 1, convert(smalldatetime, cast(ID_Jahr*10000+ID_Monat*100+1 as varchar(8)), 112)))
where ID_Tag=0 and ISNULL(ID_Datum1, 255) <> dateadd(dd, -1, dateadd(mm, 1, convert(smalldatetime, cast(ID_Jahr*10000+ID_Monat*100+1 as varchar(8)), 112)))



declare @Jahr table(jahr int)

insert into @Jahr(jahr)
select ID_Jahr as Jahr
from t_ItemData
group by id_jahr

insert into @Jahr(jahr)
select YEAR(getdate()) as Jahr
where not exists (select * from @Jahr j where j.jahr=YEAR(getdate()))


insert into t_Itemdata(ID_I_ID, ID_Jahr, ID_Monat, ID_Datum)
select I_ID, Jahr, Monat, Jahr*100+Monat
from t_item i, @Jahr as J, t_monate as m
where not exists (select * from t_ItemData it where it.id_i_id=i.i_id and it.ID_Jahr=j.Jahr and it.ID_Monat=m.Monat)
--where jahr=2013

--return

update t_Itemdata
set ID_Wert2=round(ID_Wert1*I_Umrechnungsfaktor,4)
from t_itemdata id inner join t_Item i
	on id.id_i_id=i.i_id
where I_Umrechnungsfaktor<>1 and I_Einheit1 is not null
	
update t_ItemMaster
set IM_Soll2=round(IM_Soll1*I_Umrechnungsfaktor,4)
from t_itemmaster id inner join t_Item i
	on id.im_i_id=i.i_id
where I_Umrechnungsfaktor<>1 and I_Einheit1 is not null

update t_Itemdata
set ID_Wert2=ID_Wert1
from t_itemdata id inner join t_Item i
	on id.id_i_id=i.i_id
where I_Umrechnungsfaktor=1
	and isnull(ID_Wert2,0)=0
	and ID_Wert1<>0


update t_Itemdata
set ID_Soll1=0
	, ID_Soll2=0
from t_ItemData id inner join t_Item i
		on id.ID_I_ID=i.I_ID
		where ID_Datum<ISNULL(I_Start, ID_Datum)

update t_Itemdata
set ID_Soll1=IM_Soll1
from t_itemdata id inner join t_itemmaster im
	on id.id_I_Id=im.IM_I_ID
		and id.ID_Monat=im.IM_Monat
		inner join t_Item i
		on id.ID_I_ID=i.I_ID
where IM_Soll1 is not null
	and isnull(ID_Soll1,-1.9999)<>IM_Soll1
	and I_Umrechnungsfaktor<>1 and I_Einheit1 is not null
	and ID_Datum between ISNULL(I_Start, ID_Datum) and ISNULL(I_Ende, ID_datum)
	
	
update t_Itemdata
set ID_Soll2=IM_Soll2
from t_itemdata id inner join t_itemmaster im
	on id.id_I_Id=im.IM_I_ID
		and id.ID_Monat=im.IM_Monat
		inner join t_Item i
		on id.ID_I_ID=i.I_ID
where IM_Soll2 is not null
	and isnull(ID_Soll2,-1.9999)<>IM_Soll2
	and ID_Datum between ISNULL(I_Start, ID_Datum) and ISNULL(I_Ende, ID_datum)

-- IRR berechnen
exec dbo.spGEN_Prepare_IRR

--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
--end catch








GO

GRANT EXECUTE ON [dbo].[spGEN_Prepare] TO [ReportingAdmin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spGEN_Prepare] TO [ReportingDataUpdater] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spGEN_Prepare_Calculations]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spGEN_Prepare_Calculations] AS' 
END

GO


ALTER proc [dbo].[spGEN_Prepare_Calculations]

/*


© 2016 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try

create table #calc(
ItemParaId int,
Formula varchar(max),
ParameterId int,
ItemID int)

insert into #calc(ItemparaId, Formula, ParameterId, ItemId)
select IPC_IP_ID, IPC_Formula, IP_P_ID, IP_I_ID
from t_ItemParameterCalculation c inner join t_ItemParameter ip
	on c.IPC_IP_ID=ip.IP_ID


declare @SQL varchar(max)

set @SQL = '(select ID_Wert1 from dbo.t_ItemData i where 
			i.ID_I_ID=dbo.t_itemData.ID_I_ID
			and i.ID_Datum=dbo.t_itemData.ID_datum
				and i.ID_P_ID={0})'

declare @P int

DECLARE UC CURSOR LOCAL READ_ONLY FOR
SELECT P_ID
FROm t_Parameter
ORDER BY P_ID

OPEN UC

FETCH NEXT FROM UC
INTO @P

WHILE (@@FETCH_STATUS = 0)
BEGIN

	print @P

	UPDATE #calc
	SET Formula=REPLACE(Formula, '[Parameter:' +CAST(@P as varchar(10))+']', replace(@SQL, '{0}',@P))
	where Formula like '%[Parameter:' +CAST(@P as varchar(10))+']%'


    FETCH NEXT FROM UC
    INTO @P
END

CLOSE UC

DEALLOCATE UC


set @SQL = 'UPDATE dbo.t_ItemData  
			SET ID_Wert1={2}
			WHERE ID_I_ID= {0}
				and ID_P_ID={1}'

update #calc
set Formula=REPLACE(REPLACE(REPLACE(@SQL, '{0}', [ItemId]), '{1}', ParameterId), '{2}', Formula)

declare @M nvarchar(max)

DECLARE UC CURSOR LOCAL READ_ONLY FOR
SELECT Formula
FROM #calc

OPEN UC

FETCH NEXT FROM UC
INTO @M

WHILE (@@FETCH_STATUS = 0)
BEGIN

	print @M

	exec dbo.sp_executesql @M

    FETCH NEXT FROM UC
    INTO @M
END

CLOSE UC

DEALLOCATE UC


select * from #calc




--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg
	
--end catch



GO

GRANT EXECUTE ON [dbo].[spGEN_Prepare_Calculations] TO [ReportingAdmin] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spGEN_Prepare_Calculations_SingleCalculation]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spGEN_Prepare_Calculations_SingleCalculation] AS' 
END

GO


ALTER proc [dbo].[spGEN_Prepare_Calculations_SingleCalculation]
@ItemParameterID int
/*


© 2016 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try



--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg
	
--end catch



GO

GRANT EXECUTE ON [dbo].[spGEN_Prepare_Calculations_SingleCalculation] TO [ReportingAdmin] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spGEN_Prepare_IRR]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spGEN_Prepare_IRR] AS' 
END

GO


ALTER proc [dbo].[spGEN_Prepare_IRR]

/*


© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try

declare @ItemId int

DECLARE UC CURSOR LOCAL READ_ONLY FOR
select I_ID
from t_Item
where I_Kaufdatum is not null
	and I_kaufbetrag is not null 

OPEN UC

FETCH NEXT FROM UC
INTO @ItemID

WHILE (@@FETCH_STATUS = 0)
BEGIN
	
	exec spGEN_Prepare_IRR_Item @ItemId

    FETCH NEXT FROM UC
    INTO @ItemId
END

CLOSE UC

DEALLOCATE UC


--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
--end catch



GO

GRANT EXECUTE ON [dbo].[spGEN_Prepare_IRR] TO [ReportingAdmin] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spGEN_Prepare_IRR_Item]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spGEN_Prepare_IRR_Item] AS' 
END

GO


ALTER proc [dbo].[spGEN_Prepare_IRR_Item]
@ItemID int
/*
IRR Soll und Ist für ein Item berechnen

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try


declare @D datetime, @IRR float, @max datetime

select @D=MIN(d) from t_IRR

delete from t_IRR

insert into t_IRR(amt, d)
select -I_Kaufbetrag, I_Kaufdatum
from t_Item
where I_ID=@ItemID

insert into t_IRR(amt, d)
select ID_Soll2-ISNULL(I_LaufendeKosten,0)/12, convert(datetime, cast(ID_Datum*100+1 as varchar(12)), 112)
from t_itemdata it inner join t_Item i
	on it.ID_I_ID=i.I_ID
where ID_I_ID=@ItemID
	and ID_Datum>=I_Start
	and ID_Soll2<>0
order by ID_Datum



select @IRR= dbo.irr(@d)

update t_Item
set I_IRR_Soll=@IRR
where I_ID=@ItemId 

/***********************
-- Ist-IRR
--  Werte in Zukunft werden auf Sollwerte gesetzt
***********************/
delete from t_IRR

insert into t_IRR(amt, d)
select -I_Kaufbetrag, I_Kaufdatum
from t_Item
where I_ID=@ItemID

insert into t_IRR(amt, d)
select ID_Wert2-ISNULL(I_LaufendeKosten,0)/12, convert(datetime, cast(ID_Datum*100+1 as varchar(12)), 112)
from t_itemdata it inner join t_Item i
	on it.ID_I_ID=i.I_ID
where ID_I_ID=@ItemID
	and ID_Datum>=I_Start
	and ID_Wert2<>0
order by ID_Datum

select @max=YEAR(max(d)) from t_IRR

insert into t_IRR(amt, d)
select ID_Soll2-ISNULL(I_LaufendeKosten,0)/12, convert(datetime, cast(ID_Datum*100+1 as varchar(12)), 112)
from t_itemdata it inner join t_Item i
	on it.ID_I_ID=i.I_ID
where ID_I_ID=@ItemID
	and ID_Jahr>@Max
	and ID_Soll2<>0
order by ID_Datum

select @IRR= dbo.irr(@d)

update t_Item
set I_IRR_Ist=@IRR
where I_ID=@ItemId 




--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
--end catch



GO

GRANT EXECUTE ON [dbo].[spGEN_Prepare_IRR_Item] TO [ReportingAdmin] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spGEN_Prepare_Reporting_Aggregat]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spGEN_Prepare_Reporting_Aggregat] AS' 
END

GO


ALTER proc [dbo].[spGEN_Prepare_Reporting_Aggregat]
@R_ID int, @AG_ID int, @SortID varchar(255), @FileName varchar(255), @R_Name varchar(255)
/*


© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try

declare @Jahr int, @VJahr int, @VVJahr int, @BasisID varchar(255), @EinWert bit, @Soll2 int, @Wert2 int, @KumSoll2 int, @KumWert2 int


set @EinWert=0
if exists (select * from dbo.t_aggregate 
	where AG_ID=@AG_ID 
		and isnull(AG_Einheit1,'')='')
		set @EinWert=1
		
if @EinWert=1
begin
	set @Soll2=2
	set @Wert2=3
	set @KumSoll2=5
	set @KumWert2=6
end
else
begin
	set @Soll2=5
	set @Wert2=6
	set @KumSoll2=11
	set @KumWert2=12
end

set @BasisID='R'+CAST(@R_ID as varchar(25))+'_A'+CAST(@AG_ID as varchar(25))

set @Jahr = YEAR(getdate())
set @VJahr = @Jahr-1
set @VVJahr = @VJahr-1

create table #erg(R_Name varchar(255)
	, R_SQL varchar(max)
	, R_FileName varchar(255)
	, R_Title varchar(255)
	, R_SortID varchar(50)
	, R_Author varchar(255)
	, R_ShortName varchar(50)
	, R_BackgroundImagePath varchar(900)
	, R_LogoPath varchar(900)
	, R_Title1 varchar(255)
	)


insert into #erg(R_Name
	, R_SQL
	, R_FileName
	, R_Title
	, R_SortID
	, R_Author
	, R_ShortName
	, R_BackgroundImagePath
	, R_LogoPath
	, R_Title1)

select @BasisID+'_T'
	, 'EXEC spREP_Aggregat_Total '+CAST(AG_ID as varchar(25))
	, @FileName
	, AG_ReportName+' '+AG_Name
	, @SortID+'A'
	, O_name
	, O_ShortName
	, AG_BackgroundImagePath
	, O_LogoPath
	, @R_Name
from dbo.t_Aggregate a inner join t_owner o
	on a.AG_O_id=o.O_ID
where a.AG_id=@AG_ID

union

select @BasisID+'_'+CAST(@jahr as varchar(25))
	, 'EXEC spREP_Aggregat_Jahr '+CAST(AG_ID as varchar(25))+', '+CAST(@Jahr as varchar(4))
	, @FileName
	, AG_ReportName+' '+AG_Name+' '+CAST(@Jahr as varchar(4))
	, @SortID+'B'
	, O_name
	, O_ShortName
	, AG_BackgroundImagePath
	, O_LogoPath
	, @R_Name
from dbo.t_Aggregate a inner join t_owner o
	on a.AG_O_id=o.O_ID
where a.AG_id=@AG_ID

union

select @BasisID+'_'+CAST(@Vjahr as varchar(25))
	, 'EXEC spREP_Aggregat_Jahr '+CAST(AG_ID as varchar(25))+', '+CAST(@VJahr as varchar(4))
	, @FileName
	, AG_ReportName+' '+AG_Name+' '+CAST(@VJahr as varchar(4))
	, @SortID+'C'
	, O_name
	, O_ShortName
	, AG_BackgroundImagePath
	, O_LogoPath
	, @R_Name
from dbo.t_Aggregate a  inner join t_owner o
	on a.AG_O_id=o.O_ID	
where a.AG_id=@AG_ID	

union

select @BasisID+'_'+CAST(@VVjahr as varchar(25))
	, 'EXEC spREP_Aggregat_Jahr '+CAST(AG_ID as varchar(25))+', '+CAST(@VVJahr as varchar(4))
	, @FileName
	, AG_ReportName+' '+AG_Name+' '+CAST(@VVJahr as varchar(4))
	, @SortID+'D'
	, O_name
	, O_ShortName
	, AG_BackgroundImagePath
	, O_LogoPath
	, @R_Name
from dbo.t_Aggregate a  inner join t_owner o
	on a.AG_O_id=o.O_ID	
where a.AG_id=@AG_ID

--select * from #erg

update dbo.web_reporting
set 	[WR_Name] = R_Title,
	[WR_FileName] = R_FileName,
	[WR_SQL] = R_SQL,
	[WR_SortID] = R_SortID,
	WR_Author=R_Author,
	WR_ShortName=R_ShortName,
	WR_BackgroundImagePath=R_BackgroundImagePath,
	WR_LogoPath=R_LogoPath,
	WR_Title=R_Title1
from #erg inner join web_reporting w
	on #erg.R_Name=w.WR_SourceID


insert into dbo.web_reporting(	[WR_Name],
	[WR_FileName],
	[WR_SQL],
	[WR_SortID],
	[WR_SourceID],
	WR_Author,
	WR_ShortName,
	WR_BackgroundImagePath,
	WR_LogoPath,
	WR_Title)
select R_Title
	, R_FileName
	, R_SQL
	, R_SortID
	, R_Name
	, R_Author
	, R_ShortName
	, R_BackgroundImagePath
	, R_LogoPath
	, R_Title1
from #erg left join web_reporting w
	on #erg.R_Name=w.WR_SourceID
where WR_ID is null
order by R_SortID

--select * from web_reporting

/*********************************

Charting geht hier los

*********************************/

create table #chart(C_Name varchar(255)
	, C_WR_ID int
	, C_ChartType varchar(255)
	, C_Y_Unit varchar(255)
	, C_Source_ID varchar(255)
	, C_ItemSource_ID varchar(255)
	, C_SortID varchar(25)
	, C_LegendLength int default 3
	, C_Columns varchar(255)
	, C_ColumnsDataTable varchar(255)
	)
	

insert into #chart(C_ItemSource_ID
	, C_Source_ID
	, C_Name
	, C_ChartType
	, C_Y_Unit
	, C_LegendLength
	, C_SortID
	, C_Columns 
	, C_ColumnsDataTable
)

select @BasisID+'_T'
	, @BasisID+'_T_Balken_SollIst'
	, AG_Groesse2+' '+AG_Name
	, 'Column'
	, AG_Einheit2
	, 4
	, 'A'
	, '1;'+CAST(@Soll2 as varchar(25))+';'+CAST(@Wert2 as varchar(25))
	, null
from dbo.t_Aggregate i inner join t_owner o
	on i.ag_O_id=o.O_ID
where i.AG_id=@AG_ID

UNION

select @BasisID+'_T'
	, @BasisID+'_T_Linie_KumSollIst'
	, 'Kum. '+AG_Groesse2+' '+AG_Name
	, 'Line'
	, AG_Einheit2
	, 4
	, 'B'
	, '1;'+CAST(@KumSoll2 as varchar(25))+';'+CAST(@KumWert2 as varchar(25))
	, null
from dbo.t_Aggregate i inner join t_owner o
	on i.ag_O_id=o.O_ID	
where i.AG_id=@AG_ID
	and AG_Kumuliert=1

UNION

select @BasisID+'_'+CAST(@jahr as varchar(25))
	, @BasisID+'_'+CAST(@jahr as varchar(25))+'_Balken_SollIst'
	, AG_Groesse2+' '+AG_Name+' '+CAST(@jahr as varchar(25))
	, 'Column'
	, AG_Einheit2
	, 3
	, 'A'
	, '1;'+CAST(@Soll2 as varchar(25))+';'+CAST(@Wert2 as varchar(25))
	, null
from dbo.t_Aggregate i inner join t_owner o
	on i.ag_O_id=o.O_ID
where i.AG_id=@AG_ID

UNION

select @BasisID+'_'+CAST(@vjahr as varchar(25))
	, @BasisID+'_'+CAST(@vjahr as varchar(25))+'_Balken_SollIst'
	, AG_Groesse2+' '+AG_Name+' '+CAST(@vjahr as varchar(25))
	, 'Column'
	, AG_Einheit2
	, 3
	, 'A'
	, '1;'+CAST(@Soll2 as varchar(25))+';'+CAST(@Wert2 as varchar(25))
	, null
from dbo.t_Aggregate i inner join t_owner o
	on i.ag_O_id=o.O_ID
where i.AG_id=@AG_ID

UNION

select @BasisID+'_'+CAST(@vvjahr as varchar(25))
	, @BasisID+'_'+CAST(@vvjahr as varchar(25))+'_Balken_SollIst'
	, AG_Groesse2+' '+AG_Name+' '+CAST(@vvjahr as varchar(25))
	, 'Column'
	, AG_Einheit2
	, 3
	, 'A'
	, '1;'+CAST(@Soll2 as varchar(25))+';'+CAST(@Wert2 as varchar(25))
	, null
from dbo.t_Aggregate i inner join t_owner o
	on i.ag_O_id=o.O_ID
where i.AG_id=@AG_ID

UNION

select @BasisID+'_'+CAST(@jahr as varchar(25))
	, @BasisID+'_'+CAST(@jahr as varchar(25))+'_Linie_KumSollIst'
	, 'Kum. '+AG_Groesse2+' '+AG_Name+' '+CAST(@jahr as varchar(25))
	, 'Line'
	, AG_Einheit2
	, 3
	, 'B'
	, '1;'+CAST(@KumSoll2 as varchar(25))+';'+CAST(@KumWert2 as varchar(25))
	, null
from dbo.t_Aggregate i inner join t_owner o
	on i.ag_O_id=o.O_ID	
where i.AG_id=@AG_ID

UNION

select @BasisID+'_'+CAST(@vjahr as varchar(25))
	, @BasisID+'_'+CAST(@vjahr as varchar(25))+'_Linie_KumSollIst'
	, 'Kum. '+AG_Groesse2+' '+AG_Name+' '+CAST(@vjahr as varchar(25))
	, 'Line'
	, AG_Einheit2
	, 3
	, 'B'
	, '1;'+CAST(@KumSoll2 as varchar(25))+';'+CAST(@KumWert2 as varchar(25))
	, null
from dbo.t_Aggregate i inner join t_owner o
	on i.ag_O_id=o.O_ID
where i.AG_id=@AG_ID

UNION

select @BasisID+'_'+CAST(@vvjahr as varchar(25))
	, @BasisID+'_'+CAST(@vvjahr as varchar(25))+'_Linie_KumSollIst'
	, 'Kum. '+AG_Groesse2+' '+AG_Name+' '+CAST(@vvjahr as varchar(25))
	, 'Line'
	, AG_Einheit2
	, 3
	, 'B'
	, '1;'+CAST(@KumSoll2 as varchar(25))+';'+CAST(@KumWert2 as varchar(25))
	, null
from dbo.t_Aggregate i inner join t_owner o
	on i.ag_O_id=o.O_ID
where i.AG_id=@AG_ID


update #chart
set C_WR_ID=WR_ID
from #chart inner join WEB_Reporting w
	on #chart.C_ItemSource_ID=w.WR_SourceID


--update web_reportingchart
--set 
--	C_Name=c.C_Name
--	, C_WR_ID=c.C_WR_ID
--	, C_ChartType=c.C_ChartType
--	, C_Y_Unit=c.C_Y_Unit
--	, C_Source_ID=c.C_Source_ID
--	, C_SortID=c.C_SortID
--	, C_LegendLength=c.C_LegendLength
--from #chart c inner join web_reportingchart wc
--	on c.C_Source_ID=wc.c_source_id


insert into web_reportingchart
(
	C_Name
	, C_WR_ID
	, C_ChartType
	, C_Y_Unit
	, C_Source_ID
	, C_SortID
	, C_LegendLength
	, C_Columns
	, C_ColumnsDataTable
	)
select c.C_Name
	, c.C_WR_ID
	, c.C_ChartType
	, c.C_Y_Unit
	, c.C_Source_ID
	, c.C_SortID
	, c.C_LegendLength
	, c.C_Columns
	, c.C_ColumnsDataTable
from #chart c left join web_reportingchart wc
	on c.C_Source_ID=wc.c_source_id
where wc.c_id is null



--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
--end catch






GO

GRANT EXECUTE ON [dbo].[spGEN_Prepare_Reporting_Aggregat] TO [ReportingAdmin] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spGEN_Prepare_Reporting_Domain]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spGEN_Prepare_Reporting_Domain] AS' 
END

GO


ALTER proc [dbo].[spGEN_Prepare_Reporting_Domain]
@R_ID int, @OwernId int, @I_ID int, @SortID varchar(255), @FileName varchar(255), @R_Name varchar(255)
/*
Report für eine Domäne hinzufügen

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try

	declare @Jahr int, @VJahr int, @BasisID varchar(255), @EinWert bit, @Soll2 int, @Wert2 int

	set @EinWert=0
	if exists (select * FROM dbo.t_Domain INNER JOIN dbo.t_DomainItemValues
     ON dbo.t_Domain.DO_ID = dbo.t_DomainItemValues.DOI_DO_ID
	INNER JOIN dbo.t_Item 
	ON dbo.t_DomainItemValues.DOI_I_ID  = dbo.t_Item.I_ID 
		where DO_ID=@I_ID 
			and I_O_ID=@OwernId
			and isnull(I_Einheit1,'')=''
			and I_Umrechnungsfaktor=1)
			set @EinWert=1
			
	if @EinWert=1
	begin
		set @Soll2=2
		set @Wert2=3
	end
	else
	begin
		set @Soll2=5
		set @Wert2=6
	end
			

	set @BasisID='R'+CAST(@R_ID as varchar(25))+'_D'+CAST(@I_ID as varchar(25))

	set @Jahr = YEAR(getdate())
	set @VJahr = @Jahr-1

	create table #erg(R_Name varchar(255)
		, R_SQL varchar(max)
		, R_FileName varchar(255)
		, R_Title varchar(255)
		, R_SortID varchar(50)
		, R_Author varchar(255)
		, R_AddInfos varchar(max)
		, R_ShortName varchar(50)
		, R_BackgroundImagePath varchar(900)
		, R_LogoPath varchar(900)
		, R_Title1 varchar(255)
		)
		
		
		
	insert into #erg(R_Name
		, R_SQL
		, R_FileName
		, R_Title
		, R_SortID
		, R_Author
		, R_AddInfos
		, R_ShortName
		, R_BackgroundImagePath
		, R_LogoPath
		, R_Title1)		
		
	select @BasisID+'_D' 
		, 'exec dbo.spREP_Domain_Jahr '+CAST(@OwernID as varchar(25))+', '+cast(@I_ID as varchar(25))+ ', '+cast(@Jahr as varchar(25))
		, @FileName
		, min(DO_Name)
		, @SortID
		, MIN(O_Name)
		, null
		, MIN(O_ShortName)
		, MIN(DO_backgroundImage)
		, MIN(O_LogoPath)
		, @R_Name
	FROM dbo.t_Domain INNER JOIN dbo.t_DomainItemValues
		 ON dbo.t_Domain.DO_ID = dbo.t_DomainItemValues.DOI_DO_ID
		INNER JOIN dbo.t_Item 
		ON dbo.t_DomainItemValues.DOI_I_ID  = dbo.t_Item.I_ID
		inner join t_Owner o
		on t_Item.I_O_ID = o.O_ID
	where DO_ID=@I_ID
	
	
	update dbo.web_reporting
	set 	[WR_Name] = R_Title,
		[WR_FileName] = R_FileName,
		[WR_SQL] = R_SQL,
		[WR_SortID] = R_SortID,
		WR_Author=R_Author,
		WR_AddInfos=R_AddInfos,
		WR_ShortName = R_ShortName,
		WR_BackgroundImagePath=R_BackgroundImagePath,
		WR_LogoPath=R_LogoPath,
		WR_Title=R_Title1
	from #erg inner join web_reporting w
		on #erg.R_Name=w.WR_SourceID


	insert into dbo.web_reporting(	[WR_Name],
		[WR_FileName],
		[WR_SQL],
		[WR_SortID],
		[WR_SourceID],
		WR_Author,
		WR_AddInfos,
		WR_ShortName,
		WR_BackgroundImagePath,
		WR_LogoPath,
		WR_Title)
	select R_Title
		, R_FileName
		, R_SQL
		, R_SortID
		, R_Name
		, R_Author
		, R_AddInfos
		, R_ShortName
		, R_BackgroundImagePath
		, R_LogoPath
		, R_Title1
	from #erg left join web_reporting w
		on #erg.R_Name=w.WR_SourceID
	where WR_ID is null
	order by R_SortID	


	/*********************************

	Charting geht hier los

	*********************************/

	create table #chart(C_Name varchar(255)
		, C_WR_ID int
		, C_ChartType varchar(255)
		, C_Y_Unit varchar(255)
		, C_Source_ID varchar(255)
		, C_ItemSource_ID varchar(255)
		, C_SortID varchar(25)
		, C_LegendLength int default 3
		, C_Title varchar(255)
		, C_Columns varchar(255)
		)	

	insert into #chart(C_ItemSource_ID
		, C_Source_ID
		, C_Name
		, C_ChartType
		, C_Y_Unit
		, C_LegendLength
		, C_SortID
		, C_Title
		, C_Columns
	)	
	
	select @BasisID+'_D' 
		, @BasisID+'_Pie' 
		, min(DO_Name) 
		, 'Pie'
		, MAX(I_Einheit2)
		, 3
		, 'A'
		, @R_Name
		, '1;2'
	FROM dbo.t_Domain INNER JOIN dbo.t_DomainItemValues
		 ON dbo.t_Domain.DO_ID = dbo.t_DomainItemValues.DOI_DO_ID
		INNER JOIN dbo.t_Item 
		ON dbo.t_DomainItemValues.DOI_I_ID  = dbo.t_Item.I_ID
		inner join t_Owner o
		on t_Item.I_O_ID = o.O_ID
	where DO_ID=@I_ID	
		
		
	update #chart
	set C_WR_ID=WR_ID
	from #chart inner join WEB_Reporting w
		on #chart.C_ItemSource_ID=w.WR_SourceID

	--select * from #chart
	--return
	-- Charts für Total-Report Item





	update web_reportingchart
	set 
		C_Name=c.C_Name
		, C_WR_ID=c.C_WR_ID
		, C_ChartType=c.C_ChartType
		, C_Y_Unit=c.C_Y_Unit
		, C_Source_ID=c.C_Source_ID
		, C_SortID=c.C_SortID
		, C_LegendLength=c.C_LegendLength
		, C_Title=c.C_Title
		, C_Columns=c.C_Columns
	from #chart c inner join web_reportingchart wc
		on c.C_Source_ID=wc.c_source_id


	insert into web_reportingchart
	(
		C_Name
		, C_WR_ID
		, C_ChartType
		, C_Y_Unit
		, C_Source_ID
		, C_SortID
		, C_LegendLength
		, C_Title
		, C_Columns
		)
	select c.C_Name
		, c.C_WR_ID
		, c.C_ChartType
		, c.C_Y_Unit
		, c.C_Source_ID
		, c.C_SortID
		, c.C_LegendLength
		, c.C_Title
		, c.C_Columns
	from #chart c left join web_reportingchart wc
		on c.C_Source_ID=wc.c_source_id
	where wc.c_id is null	

--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	--exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
--end catch



GO

GRANT EXECUTE ON [dbo].[spGEN_Prepare_Reporting_Domain] TO [ReportingAdmin] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spGEN_Prepare_Reporting_Item]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spGEN_Prepare_Reporting_Item] AS' 
END

GO


ALTER proc [dbo].[spGEN_Prepare_Reporting_Item]
@R_ID int, @I_ID int, @SortID varchar(255), @FileName varchar(255), @R_Name varchar(255)
/*


© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try

declare @Jahr int, @VJahr int, @VVJahr int, @BasisID varchar(255), @EinWert bit, @Soll2 int, @Wert2 int, @KumSoll2 int, @KumWert2 int

set @EinWert=0
if exists (select * from dbo.t_item 
	where I_ID=@I_ID 
		and isnull(I_Einheit1,'')=''
		and I_Umrechnungsfaktor=1)
		set @EinWert=1
		
if @EinWert=1
begin
	set @Soll2=2
	set @Wert2=3
	set @KumSoll2=5
	set @KumWert2=6
end
else
begin
	set @Soll2=5
	set @Wert2=6
	set @KumSoll2=11
	set @KumWert2=12
end
		

set @BasisID='R'+CAST(@R_ID as varchar(25))+'_I'+CAST(@I_ID as varchar(25))

set @Jahr = YEAR(getdate())
set @VJahr = @Jahr-1
set @VVJahr = @VJahr-1

create table #erg(R_Name varchar(255)
	, R_SQL varchar(max)
	, R_FileName varchar(255)
	, R_Title varchar(255)
	, R_SortID varchar(50)
	, R_Author varchar(255)
	, R_AddInfos varchar(max)
	, R_ShortName varchar(50)
	, R_BackgroundImagePath varchar(900)
	, R_LogoPath varchar(900)
	, R_Title1 varchar(255)
	)


insert into #erg(R_Name
	, R_SQL
	, R_FileName
	, R_Title
	, R_SortID
	, R_Author
	, R_AddInfos
	, R_ShortName
	, R_BackgroundImagePath
	, R_LogoPath
	, R_Title1)
	
-- Einzelreport Item Total
select @BasisID+'_T'
	, 'EXEC dbo.spREP_Item_Total '+CAST(I_ID as varchar(25))
	, @FileName
	, I_ReportName+' '+I_Name
	, @SortID+'A'
	, O_name
	, 'exec dbo.spREP_Item_Details '+CAST(I_ID as varchar(25))
	, O_ShortName
	, I_BackgroundImagePath
	, O_LogoPath
	, @R_Name
from dbo.t_Item i inner join t_owner o
	on i.i_O_id=o.O_ID
where i.I_ID=@I_ID

UNION

-- Einzelreport Item Jahr
select @BasisID+'_'+CAST(@jahr as varchar(25))
	, 'EXEC dbo.spREP_Item_Jahr '+CAST(I_ID as varchar(25))+', '+CAST(@Jahr as varchar(4))
	, @FileName
	, I_ReportName+' '+I_Name+' '+CAST(@Jahr as varchar(4))
	, @SortID+'B'
	, O_name
	, 'exec dbo.spREP_Item_Details '+CAST(I_ID as varchar(25)) 
	, O_ShortName
	, I_BackgroundImagePath
	, O_LogoPath
	, @R_Name
from dbo.t_Item i inner join t_owner o
	on i.i_O_id=o.O_ID
where i.I_ID=@I_ID

UNION

-- Einzelreport Item Vorjahr
select @BasisID+'_'+CAST(@Vjahr as varchar(25))
	, 'EXEC dbo.spREP_Item_Jahr '+CAST(I_ID as varchar(25))+', '+CAST(@VJahr as varchar(4))
	, @FileName
	, I_ReportName+' '+I_Name+' '+CAST(@VJahr as varchar(4))
	, @SortID+'C'
	, O_name
	, 'exec dbo.spREP_Item_Details '+CAST(I_ID as varchar(25))
	, O_ShortName
	, I_BackgroundImagePath
	, O_LogoPath
	, @R_Name
from dbo.t_Item i inner join t_owner o
	on i.i_O_id=o.O_ID
where i.I_ID=@I_ID
	and isnull(@VJahr*100+12,0)>=isnull(I_Start,0)
	
UNION

-- Einzelreport Item Vorjahr
select @BasisID+'_'+CAST(@VVjahr as varchar(25))
	, 'EXEC dbo.spREP_Item_Jahr '+CAST(I_ID as varchar(25))+', '+CAST(@VVJahr as varchar(4))
	, @FileName
	, I_ReportName+' '+I_Name+' '+CAST(@VVJahr as varchar(4))
	, @SortID+'D'
	, O_name
	, 'exec dbo.spREP_Item_Details '+CAST(I_ID as varchar(25))
	, O_ShortName
	, I_BackgroundImagePath
	, O_LogoPath
	, @R_Name
from dbo.t_Item i inner join t_owner o
	on i.i_O_id=o.O_ID
where i.I_ID=@I_ID
	and isnull(@VVJahr*100+12,0)>=isnull(I_Start,0)


--select @BasisID+'_'+CAST(@Vjahr as varchar(25))
--	, 'EXEC dbo.spREP_Item_Jahr '+CAST(I_ID as varchar(25))+', '+CAST(@VJahr as varchar(4))
--	, @FileName
--	, I_ReportName+' '+I_Name+' '+CAST(@VJahr as varchar(4))
--	, @SortID+'C'
--	, O_name
--	, 'exec dbo.spREP_Item_Details '+CAST(I_ID as varchar(25))
--from dbo.t_Item i inner join t_owner o
--	on i.i_O_id=o.O_ID
--where i.I_ID=@I_ID
--	and isnull(@VJahr*100+12,0)>=isnull(I_Start,0)


--select * from #erg
--return

--delete from web_reporting
--where not exists (select * from #erg where #erg.R_Name=web_reporting.WR_SourceID)


--update dbo.web_reporting
--set 	[WR_Name] = R_Title,
--	[WR_FileName] = R_FileName,
--	[WR_SQL] = R_SQL,
--	[WR_SortID] = R_SortID,
--	WR_Author=R_Author,
--	WR_AddInfos=R_AddInfos,
--	WR_ShortName = R_ShortName,
--	WR_BackgroundImagePath=R_BackgroundImagePath,
--	WR_LogoPath=R_LogoPath
--from #erg inner join web_reporting w
--	on #erg.R_Name=w.WR_SourceID


insert into dbo.web_reporting(	[WR_Name],
	[WR_FileName],
	[WR_SQL],
	[WR_SortID],
	[WR_SourceID],
	WR_Author,
	WR_AddInfos,
	WR_ShortName,
	WR_BackgroundImagePath,
	WR_LogoPath,
	WR_Type,
	WR_Title)
select R_Title
	, R_FileName
	, R_SQL
	, R_SortID
	, R_Name
	, R_Author
	, R_AddInfos
	, R_ShortName
	, R_BackgroundImagePath
	, R_LogoPath
	, 'Table'
	, R_Title1
from #erg left join web_reporting w
	on #erg.R_Name=w.WR_SourceID
where WR_ID is null
order by R_SortID

/*********************************

Charting geht hier los

*********************************/

create table #chart(C_Name varchar(255)
	, C_WR_ID int
	, C_ChartType varchar(255)
	, C_Y_Unit varchar(255)
	, C_Source_ID varchar(255)
	, C_ItemSource_ID varchar(255)
	, C_SortID varchar(25)
	, C_LegendLength int default 3
	, C_Columns varchar(255)
	, C_ColumnsDataTable varchar(255)
	, C_Title varchar(255)
	)
	

insert into #chart(C_ItemSource_ID
	, C_Source_ID
	, C_Name
	, C_ChartType
	, C_Y_Unit
	, C_LegendLength
	, C_SortID
	, C_Columns
	, C_ColumnsDataTable
	, C_Title
)

-- Charts für Total-Report Item
select @BasisID+'_T'
	, @BasisID+'_T_Balken_SollIst'
	, I_Groesse2+' '+I_Name
	, 'column'
	, I_Einheit2
	, 4
	, 'A'
	, '1;'+CAST(@Soll2 as varchar(25))+';'+CAST(@Wert2 as varchar(25))
	, null
	, @R_Name
from dbo.t_Item i inner join t_owner o
	on i.i_O_id=o.O_ID	
where i.I_ID=@I_ID

UNION

select @BasisID+'_T'
	, @BasisID+'_T_Linie_KumSollIst'
	, 'Kum. '+I_Groesse2+' '+I_Name
	, 'Line'
	, I_Einheit2
	, 4
	, 'B'
	, '1;'+CAST(@KumSoll2 as varchar(25))+';'+CAST(@KumWert2 as varchar(25))
	, null
	, @R_Name
from dbo.t_Item i inner join t_owner o
	on i.i_O_id=o.O_ID
where i.I_ID=@I_ID
	and I_Kumuliert=1


UNION
-- Charts für Item-Report Jahr
select @BasisID+'_'+CAST(@jahr as varchar(25))
	, @BasisID+'_'+CAST(@jahr as varchar(25))+'_Balken_SollIst'
	, I_Groesse2+' '+I_Name+' '+CAST(@jahr as varchar(25))
	, 'Column'
	, I_Einheit2
	, 3
	, 'A'
	, '1;'+CAST(@Soll2 as varchar(25))+';'+CAST(@Wert2 as varchar(25))
	, null
	, @R_Name
from dbo.t_Item i inner join t_owner o
	on i.i_O_id=o.O_ID	
where i.I_ID=@I_ID

UNION
-- Charts für Item-Report Vorjahr
select @BasisID+'_'+CAST(@vjahr as varchar(25))
	, @BasisID+'_'+CAST(@vjahr as varchar(25))+'_Balken_SollIst'
	, I_Groesse2+' '+I_Name+' '+CAST(@vjahr as varchar(25))
	, 'Column'
	, I_Einheit2
	, 3
	, 'A'
	, '1;'+CAST(@Soll2 as varchar(25))+';'+CAST(@Wert2 as varchar(25))
	, null
	, @R_Name
from dbo.t_Item i inner join t_owner o
	on i.i_O_id=o.O_ID
where i.I_ID=@I_ID
	and isnull(@VJahr*100+12,0)>=isnull(I_Start,0)
	
UNION
-- Charts für Item-Report Vorjahr
select @BasisID+'_'+CAST(@vvjahr as varchar(25))
	, @BasisID+'_'+CAST(@vvjahr as varchar(25))+'_Balken_SollIst'
	, I_Groesse2+' '+I_Name+' '+CAST(@vvjahr as varchar(25))
	, 'Column'
	, I_Einheit2
	, 3
	, 'A'
	, '1;'+CAST(@Soll2 as varchar(25))+';'+CAST(@Wert2 as varchar(25))
	, null
	, @R_Name
from dbo.t_Item i inner join t_owner o
	on i.i_O_id=o.O_ID
where i.I_ID=@I_ID
	and isnull(@VVJahr*100+12,0)>=isnull(I_Start,0)

UNION
-- Charts für kum. Item-Report Jahr
select @BasisID+'_'+CAST(@jahr as varchar(25))
	, @BasisID+'_'+CAST(@jahr as varchar(25))+'_Linie_KumSollIst'
	, 'Kum. '+I_Groesse2+' '+I_Name+' '+CAST(@jahr as varchar(25))
	, 'Line'
	, I_Einheit2
	, 3
	, 'B'
	, '1;'+CAST(@KumSoll2 as varchar(25))+';'+CAST(@KumWert2 as varchar(25))
	, null
	, @R_Name
from dbo.t_Item i inner join t_owner o
	on i.i_O_id=o.O_ID	
where i.I_ID=@I_ID

UNION
-- Charts für Item-Report Vorjahr
select @BasisID+'_'+CAST(@vjahr as varchar(25))
	, @BasisID+'_'+CAST(@vjahr as varchar(25))+'_Linie_KumSollIst'
	, 'Kum. '+I_Groesse2+' '+I_Name+' '+CAST(@vjahr as varchar(25))
	, 'Line'
	, I_Einheit2
	, 3
	, 'B'
	, '1;'+CAST(@KumSoll2 as varchar(25))+';'+CAST(@KumWert2 as varchar(25))
	, null
	, @R_Name
from dbo.t_Item i inner join t_owner o
	on i.i_O_id=o.O_ID
where i.I_ID=@I_ID
	and isnull(@VJahr*100+12,0)>=isnull(I_Start,0)

UNION
-- Charts für Item-Report Vorjahr
select @BasisID+'_'+CAST(@vvjahr as varchar(25))
	, @BasisID+'_'+CAST(@vvjahr as varchar(25))+'_Linie_KumSollIst'
	, 'Kum. '+I_Groesse2+' '+I_Name+' '+CAST(@vvjahr as varchar(25))
	, 'Line'
	, I_Einheit2
	, 3
	, 'B'
	, '1;'+CAST(@KumSoll2 as varchar(25))+';'+CAST(@KumWert2 as varchar(25))
	, null
	, @R_Name
from dbo.t_Item i inner join t_owner o
	on i.i_O_id=o.O_ID
where i.I_ID=@I_ID
	and isnull(@VVJahr*100+12,0)>=isnull(I_Start,0)

update #chart
set C_WR_ID=WR_ID
from #chart inner join WEB_Reporting w
	on #chart.C_ItemSource_ID=w.WR_SourceID

--select * from #chart
--return
-- Charts für Total-Report Item


--delete from #chart c inner join web_reportingchart wc
--	on c.C_Source_ID=wc.c_source_id


--update web_reportingchart
--set 
--	C_Name=c.C_Name
--	, C_WR_ID=c.C_WR_ID
--	, C_ChartType=c.C_ChartType
--	, C_Y_Unit=c.C_Y_Unit
--	, C_Source_ID=c.C_Source_ID
--	, C_SortID=c.C_SortID
--	, C_LegendLength=c.C_LegendLength
--from #chart c inner join web_reportingchart wc
--	on c.C_Source_ID=wc.c_source_id


insert into web_reportingchart
(
	C_Name
	, C_WR_ID
	, C_ChartType
	, C_Y_Unit
	, C_Source_ID
	, C_SortID
	, C_LegendLength
	, C_Columns
	, C_ColumnsDataTable
	, C_Title
	)
select c.C_Name
	, c.C_WR_ID
	, c.C_ChartType
	, c.C_Y_Unit
	, c.C_Source_ID
	, c.C_SortID
	, c.C_LegendLength
	, c.C_Columns
	, c.C_ColumnsDataTable
	, c.c_Title
from #chart c left join web_reportingchart wc
	on c.C_Source_ID=wc.c_source_id
where wc.c_id is null



--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
--end catch








GO

GRANT EXECUTE ON [dbo].[spGEN_Prepare_Reporting_Item] TO [ReportingAdmin] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spGEN_PrepareFreeReporting]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spGEN_PrepareFreeReporting] AS' 
END

GO


ALTER proc [dbo].[spGEN_PrepareFreeReporting]

/*


© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try

delete from [dbo].[WEB_Reporting] where WR_SourceID like 'FR%'

INSERT INTO [dbo].[WEB_Reporting]
           ([WR_Name]
           ,[WR_FileName]
           ,[WR_SQL]
           ,[WR_SortID]
           ,[WR_SourceID]
           ,[WR_Author]
           ,[WR_AddInfos]
           ,[WR_ShortName]
           ,[WR_BackgroundImagePath]
           ,[WR_LogoPath]
           ,[WR_TYPE]
           ,[WR_C_ChartType]
           ,[WR_C_Y_Unit]
           ,[WR_C_Source_ID]
           ,[WR_C_SortID]
           ,[WR_C_Columns]
           ,[WR_C_ColumnsDataTable]
           , WR_C_LegendLength
           , WR_ShowInToc
           , WR_Title
           , WR_landscape)
SELECT     dbo.Web_Charts.WC_Title
	, dbo.t_FreeReporting.R_FileName
	, dbo.Web_Charts.WC_Sql
	, RI_SortID
	, 'FR'+CAST(R_ID as varchar(25))
	, dbo.t_FreeReporting.R_Author
	, dbo.t_FreeReporting.R_AddInfos
	, dbo.t_FreeReporting.R_ShortName
	, dbo.t_FreeReporting.R_BackgroundImagePath
	, dbo.t_FreeReporting.R_LogoPath
	, 'Chart'
	, dbo.Web_Charts.WC_ChartType
	, dbo.Web_Charts.WC_YUnit
	, 'WC'+CAST(WC_ID as varchar(25))
	, RI_SortID
	, dbo.Web_Charts.WC_Columns
	, dbo.Web_Charts.WC_ColumnsDataTable
	, 0
	, RI_ShowInToc
	, R_Name
	, R_Landscape
FROM         dbo.Web_Charts INNER JOIN
                      dbo.t_FreeReportingItems ON dbo.Web_Charts.WC_ID = dbo.t_FreeReportingItems.RI_ObjectID INNER JOIN
                      dbo.t_FreeReporting ON dbo.t_FreeReportingItems.RI_R_ID = dbo.t_FreeReporting.R_ID
WHERE     (dbo.t_FreeReportingItems.RI_ObjectType = 'Chart')


-- Überschriften
INSERT INTO [dbo].[WEB_Reporting]
           ([WR_Name]
           ,[WR_FileName]
           , WR_SQL
           ,[WR_SortID]
           ,[WR_SourceID]
           ,[WR_Author]
           ,[WR_AddInfos]
           ,[WR_ShortName]
           ,[WR_BackgroundImagePath]
           ,[WR_LogoPath]
           ,[WR_TYPE]
           , WR_ShowInToc
           , WR_Title
         , WR_landscape)


SELECT  dbo.t_FreeReportingItems.RI_Text   
	, dbo.t_FreeReporting.R_FileName
	, 'xxx'
	, RI_SortID
	, 'FR_'+CAST(R_ID as varchar(25))
	, dbo.t_FreeReporting.R_Author
	, dbo.t_FreeReporting.R_AddInfos
	, dbo.t_FreeReporting.R_ShortName
	, dbo.t_FreeReporting.R_BackgroundImagePath
	, dbo.t_FreeReporting.R_LogoPath
	, 'HEADING'
	, RI_ShowInToc
	, R_Name
	, R_Landscape
FROM         dbo.t_FreeReportingItems INNER JOIN
                      dbo.t_FreeReporting ON dbo.t_FreeReportingItems.RI_R_ID = dbo.t_FreeReporting.R_ID
WHERE     (dbo.t_FreeReportingItems.RI_ObjectType = 'Heading')


-- WebTables einbauen
INSERT INTO [dbo].[WEB_Reporting]
           ([WR_Name]
           ,[WR_FileName]
           , WR_SQL
           ,[WR_SortID]
           ,[WR_SourceID]
           ,[WR_Author]
           ,[WR_AddInfos]
           ,[WR_ShortName]
           ,[WR_BackgroundImagePath]
           ,[WR_LogoPath]
           ,[WR_TYPE]
           , WR_ShowInToc
           , WR_Title
           , WR_landscape)
SELECT  dbo.Web_Tables.WT_Name
	, dbo.t_FreeReporting.R_FileName
	, dbo.Web_Tables.WT_SQL
	, RI_SortID
	, 'FR_'+CAST(R_ID as varchar(25))
	, dbo.t_FreeReporting.R_Author
	, dbo.t_FreeReporting.R_AddInfos
	, dbo.t_FreeReporting.R_ShortName
	, dbo.t_FreeReporting.R_BackgroundImagePath
	, dbo.t_FreeReporting.R_LogoPath
	, 'TABLE'
	, RI_ShowInToc
	, R_Name
	, R_Landscape
FROM         dbo.Web_Tables INNER JOIN
                      dbo.t_FreeReportingItems ON dbo.Web_Tables.WT_ID = dbo.t_FreeReportingItems.RI_ObjectID 
                      INNER JOIN  dbo.t_FreeReporting ON dbo.t_FreeReportingItems.RI_R_ID = dbo.t_FreeReporting.R_ID
WHERE     (dbo.t_FreeReportingItems.RI_ObjectType = 'Table')


-- Kleine Webtables einbauen
INSERT INTO [dbo].[WEB_Reporting]
           ([WR_Name]
           ,[WR_FileName]
           , WR_SQL
           ,[WR_SortID]
           ,[WR_SourceID]
           ,[WR_Author]
           ,[WR_AddInfos]
           ,[WR_ShortName]
           ,[WR_BackgroundImagePath]
           ,[WR_LogoPath]
           ,[WR_TYPE]
           , WR_ShowInToc
           , WR_Title
           , WR_landscape)
SELECT  dbo.Web_Tables.WT_Name
	, dbo.t_FreeReporting.R_FileName
	, dbo.Web_Tables.WT_SQL
	, RI_SortID
	, 'FR_'+CAST(R_ID as varchar(25))
	, dbo.t_FreeReporting.R_Author
	, dbo.t_FreeReporting.R_AddInfos
	, dbo.t_FreeReporting.R_ShortName
	, dbo.t_FreeReporting.R_BackgroundImagePath
	, dbo.t_FreeReporting.R_LogoPath
	, 'SmallTABLE'
	, RI_ShowInToc
	, R_Name
	, R_Landscape
FROM         dbo.Web_Tables INNER JOIN
                      dbo.t_FreeReportingItems ON dbo.Web_Tables.WT_ID = dbo.t_FreeReportingItems.RI_ObjectID 
                      INNER JOIN  dbo.t_FreeReporting ON dbo.t_FreeReportingItems.RI_R_ID = dbo.t_FreeReporting.R_ID
WHERE     (dbo.t_FreeReportingItems.RI_ObjectType = 'SmallTable')


--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
--end catch



GO

GRANT EXECUTE ON [dbo].[spGEN_PrepareFreeReporting] TO [ReportingAdmin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spGEN_PrepareFreeReporting] TO [ReportingDataUpdater] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spGEN_PrepareReporting]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spGEN_PrepareReporting] AS' 
END

GO


ALTER proc [dbo].[spGEN_PrepareReporting]
/*
Reportings aufbereiten
© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try

delete from [dbo].[WEB_Reporting]
delete from WEB_ReportingChart

declare @R_ID int, @R_Name varchar(255), @R_FileName varchar(255), @RI_I_Type char(1), @RI_I_ID int, @RI_SortID varchar(255), @RI_OwnerId int

/**************************
Individuelle Reports erstellen
**************************/

DECLARE UC CURSOR LOCAL READ_ONLY FOR
SELECT     r.R_ID, r.R_Name, r.R_FileName, ri.RI_I_Type, ri.RI_I_ID, ri.RI_SortID, ri.RI_OwnerID
FROM         dbo.t_Reporting AS r INNER JOIN
                      dbo.t_ReportingItems AS ri ON r.R_ID = ri.RI_R_ID
order by r.R_ID, ri.RI_SortID

OPEN UC

FETCH NEXT FROM UC
INTO @R_ID, @R_Name, @R_FileName, @RI_I_Type, @RI_I_ID, @RI_SortID, @RI_OwnerId

WHILE (@@FETCH_STATUS = 0)
BEGIN
	
	if @RI_I_Type='A'
	begin
		exec dbo.spGEN_Prepare_Reporting_Aggregat @R_ID, @RI_I_ID, @RI_SortID, @R_FileName, @R_name
	end
	else if  @RI_I_Type='I'
	begin
		exec dbo.spGEN_Prepare_Reporting_Item @R_ID, @RI_I_ID, @RI_SortID, @R_FileName, @R_name
	end
	else
	begin
		exec dbo.spGEN_Prepare_Reporting_Domain @R_ID, @RI_OwnerId, @RI_I_ID, @RI_SortID, @R_FileName, @R_name
	end

    FETCH NEXT FROM UC
    INTO @R_ID, @R_Name, @R_FileName, @RI_I_Type, @RI_I_ID, @RI_SortID, @RI_OwnerId
END

CLOSE UC

DEALLOCATE UC

/****************************
Item-Reports erstellen
****************************/


DECLARE UC1 CURSOR LOCAL READ_ONLY FOR
SELECT 0, I_ID, 'I'+cast(I_ID as varchar(25)), 'I'+dbo.formatnum(I_ID, 10,0)+'.pdf', I_name
FROM t_item


OPEN UC1

FETCH NEXT FROM UC1
INTO @R_ID, @RI_I_ID, @RI_SortID, @R_FileName, @R_name 

WHILE (@@FETCH_STATUS = 0)
BEGIN
	exec dbo.spGEN_Prepare_Reporting_Item @R_ID, @RI_I_ID, @RI_SortID, @R_FileName, @R_name

    FETCH NEXT FROM UC1
    INTO @R_ID, @RI_I_ID, @RI_SortID, @R_FileName, @R_Name
END

CLOSE UC1

DEALLOCATE UC1


INSERT INTO [dbo].[WEB_Reporting]
           ([WR_Name]
           ,[WR_FileName]
           ,[WR_SQL]
           ,[WR_SortID]
           ,[WR_SourceID]
           ,[WR_Author]
           ,[WR_AddInfos]
           ,[WR_ShortName]
           ,[WR_BackgroundImagePath]
           ,[WR_LogoPath]
           ,[WR_TYPE]
           ,[WR_C_ChartType]
           ,[WR_C_Y_Unit]
           ,[WR_C_Source_ID]
           ,[WR_C_SortID]
           ,[WR_C_LegendLength]
           , WR_C_Columns
           , WR_C_ColumnsDataTable
           , WR_Title)
SELECT     dbo.WEB_ReportingChart.C_Name
		, dbo.WEB_Reporting.WR_FileName
		, dbo.WEB_Reporting.WR_SQL
		, dbo.WEB_Reporting.WR_SortID+CAST(C_ID as varchar(25))
		, dbo.WEB_Reporting.WR_SourceID
		, dbo.WEB_Reporting.WR_Author
		, dbo.WEB_Reporting.WR_AddInfos
		, dbo.WEB_Reporting.WR_ShortName
		, dbo.WEB_Reporting.WR_BackgroundImagePath
		, dbo.WEB_Reporting.WR_LogoPath
		, 'Chart'
		, dbo.WEB_ReportingChart.C_ChartType
        , dbo.WEB_ReportingChart.C_Y_Unit
        , dbo.WEB_ReportingChart.C_Source_ID
        , dbo.WEB_ReportingChart.C_SortID
        , dbo.WEB_ReportingChart.C_LegendLength
        , dbo.WEB_ReportingChart.C_Columns
        , dbo.WEB_ReportingChart.C_ColumnsDataTable
        , C_Title
FROM         dbo.WEB_Reporting INNER JOIN
                      dbo.WEB_ReportingChart ON dbo.WEB_Reporting.WR_ID = dbo.WEB_ReportingChart.C_WR_ID



-- FreeReporting updaten
exec dbo.spGEN_PrepareFreeReporting


--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
--end catch






GO

GRANT EXECUTE ON [dbo].[spGEN_PrepareReporting] TO [ReportingAdmin] AS [dbo]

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

update t_Aggregate 
set [AG_BackgroundImagePath]=replace([AG_BackgroundImagePath], @OldPath, @NewPath)

update t_Domain 
set [DO_BackgroundImage]=replace([DO_BackgroundImage], @OldPath, @NewPath)

update t_FreeReporting
set [R_BackgroundImagePath]=replace([R_BackgroundImagePath], @OldPath, @NewPath)

update t_FreeReporting
set [R_LogoPath]=replace([R_LogoPath], @OldPath, @NewPath)

update t_Item
set [I_BackgroundImagePath]=replace([I_BackgroundImagePath], @OldPath, @NewPath)

update t_Reporting
set [R_FileName]=replace([R_FileName], @OldPath, @NewPath)

update Web_Charts_Target
set [WCT_TargetPath]=replace([WCT_TargetPath], @OldPath, @NewPath)

update Web_Reporting
set [WR_FileName]=replace([WR_FileName], @OldPath, @NewPath)

update Web_Reporting
set [WR_BackgroundImagePath]=replace([WR_BackgroundImagePath], @OldPath, @NewPath)

update Web_Reporting
set [WR_LogoPath]=replace([WR_LogoPath], @OldPath, @NewPath)

update Web_ReportingTarget
set [RT_Target]=replace([RT_Target], @OldPath, @NewPath)

update Web_Tables_Targets
set [WTT_TargetPath]=replace([WTT_TargetPath], @OldPath, @NewPath)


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

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spItem_Data_Update]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spItem_Data_Update] AS' 
END

GO


ALTER proc [dbo].[spItem_Data_Update]
@I_ID int, @Datum varchar(25), @wert1 money
/*


© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try

declare @Faktor money

select @Faktor=ISNULL(I_Anteil,1) from t_Item where I_ID=@I_ID

--select @Faktor, @Wert1

if exists (select * from t_ItemData where ID_I_ID=@I_ID and ID_Datum=@Datum)
begin
	update t_ItemData 
	set ID_Wert1=@wert1*@Faktor, ID_Wert2=null
	where ID_I_ID=@I_ID and ID_Datum=@Datum

end
else
begin

	insert into t_ItemData(ID_I_ID, ID_Datum, ID_Wert1)
	select @I_ID, @Datum, @Wert1*@Faktor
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

GRANT EXECUTE ON [dbo].[spItem_Data_Update] TO [ReportingAdmin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spItem_Data_Update] TO [ReportingDataUpdater] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spItem_Data_Update1]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spItem_Data_Update1] AS' 
END

GO


ALTER proc [dbo].[spItem_Data_Update1]
@I_ID int, @Datum varchar(25), @wert1 money
/*


© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try

declare @Faktor money

select @Faktor=ISNULL(I_Anteil,1) from t_Item where I_ID=@I_ID



if exists (select * from t_ItemData where ID_I_ID=@I_ID and ID_Datum=@Datum)
begin
	update t_ItemData 
	set ID_Wert2=@wert1*@Faktor, ID_Wert1=null
	where ID_I_ID=@I_ID and ID_Datum=@Datum

end
else
begin

	insert into t_ItemData(ID_I_ID, ID_Datum, ID_Wert2)
	select @I_ID, @Datum, @Wert1*@Faktor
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

GRANT EXECUTE ON [dbo].[spItem_Data_Update1] TO [ReportingDataUpdater] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spItem_List]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spItem_List] AS' 
END

GO


ALTER proc [dbo].[spItem_List]

/*
Item liste für combos

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try

select I_ID, I_Name+isnull(' ('+O_Name+')','') as AT
from t_Item i inner join t_Owner o
	on i.I_O_ID=o.O_ID

--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
--end catch



GO

GRANT EXECUTE ON [dbo].[spItem_List] TO [ReportingAdmin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spItem_List] TO [ReportingDataUpdater] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spItem_Soll_Add_SinglePayment]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spItem_Soll_Add_SinglePayment] AS' 
END

GO


ALTER proc [dbo].[spItem_Soll_Add_SinglePayment]
@ItemID int, @Monat int, @Soll money
/*
Sollprofil für ein Item mit einer Zahlung pro Jahr eintragen.

Rest des Jahres: Soll gleich null

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try

declare @jahr int, @Start int, @I int, @M int, @V money

set @jahr = @Monat/100

select @Start=I_Start
from t_Item
where I_ID=@ItemID

--print @Jahr
--print @Start

set @I = 1
while @I<13
begin
	set @M = @jahr*100+@I 
	
	if @M >= @Start
	begin
		if @M = @Monat
		begin
			set @V = @Soll
		end
		else
		begin
			set @V = 0
		end
		
		if exists (select * from t_ItemData where ID_I_ID=@ItemID and ID_Datum=@M)
		begin
			update t_ItemData
			set ID_Soll2=@V
			where ID_I_ID=@ItemID and ID_Datum=@M
		
		end
		else
		begin
			insert into t_ItemData(ID_I_ID, ID_Datum, ID_Soll2)
			select @ItemID, @M, @V
		
		end
		
	
	end
	
	
	set @I = @I + 1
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

GRANT EXECUTE ON [dbo].[spItem_Soll_Add_SinglePayment] TO [ReportingAdmin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spItem_Soll_Add_SinglePayment] TO [ReportingDataUpdater] AS [dbo]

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
@TO varchar(4000), @Subject varchar(255), @Msg text, @Q varchar(1000)=null, @Delimiter varchar(5)=null, @NoHeader bit=1
as

declare @H varchar(5)



if @delimiter is null set @Delimiter=''

if @NoHeader=1 set @H='FALSE' else set @H='TRUE'

insert into bodobasisdb.dbo.t_mail(sm_to, sm_subject, sm_body, sm_query, sm_delimiter, sm_header)
select @To, @Subject, @Msg, @Q, @Delimiter, @H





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

GRANT EXECUTE ON [dbo].[spMenu] TO [ReportingAdmin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spMenu] TO [ReportingDataUpdater] AS [dbo]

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

GRANT EXECUTE ON [dbo].[spMenu_GetKeyValues] TO [ReportingAdmin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spMenu_GetKeyValues] TO [ReportingDataUpdater] AS [dbo]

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

GRANT EXECUTE ON [dbo].[spMenu_Ribbons] TO [ReportingAdmin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spMenu_Ribbons] TO [ReportingDataUpdater] AS [dbo]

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

GRANT EXECUTE ON [dbo].[spMenu_UserRibbon] TO [ReportingAdmin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spMenu_UserRibbon] TO [ReportingDataUpdater] AS [dbo]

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

GRANT EXECUTE ON [dbo].[spMenuCheck] TO [ReportingAdmin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spMenuCheck] TO [ReportingDataUpdater] AS [dbo]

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

GRANT EXECUTE ON [dbo].[spMenuColors] TO [ReportingAdmin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spMenuColors] TO [ReportingDataUpdater] AS [dbo]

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

GRANT EXECUTE ON [dbo].[spMenuColorsUpdate] TO [ReportingAdmin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spMenuColorsUpdate] TO [ReportingDataUpdater] AS [dbo]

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

GRANT EXECUTE ON [dbo].[spMenuFavorites] TO [ReportingAdmin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spMenuFavorites] TO [ReportingDataUpdater] AS [dbo]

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

GRANT EXECUTE ON [dbo].[spMenuFavoritesAdd] TO [ReportingAdmin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spMenuFavoritesAdd] TO [ReportingDataUpdater] AS [dbo]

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

GRANT EXECUTE ON [dbo].[spMenuFavoritesDelete] TO [ReportingAdmin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spMenuFavoritesDelete] TO [ReportingDataUpdater] AS [dbo]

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

GRANT EXECUTE ON [dbo].[spMenuProzent] TO [ReportingAdmin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spMenuProzent] TO [ReportingDataUpdater] AS [dbo]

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

GRANT EXECUTE ON [dbo].[spMenuProzentUpdate] TO [ReportingAdmin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spMenuProzentUpdate] TO [ReportingDataUpdater] AS [dbo]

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

GRANT EXECUTE ON [dbo].[spMenuStructure] TO [ReportingAdmin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spMenuStructure] TO [ReportingDataUpdater] AS [dbo]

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

GRANT EXECUTE ON [dbo].[spMenuUpdate] TO [ReportingAdmin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spMenuUpdate] TO [ReportingDataUpdater] AS [dbo]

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

GRANT EXECUTE ON [dbo].[spMenuUpdateUser] TO [ReportingAdmin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spMenuUpdateUser] TO [ReportingDataUpdater] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spREP_Aggregat_Jahr]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spREP_Aggregat_Jahr] AS' 
END

GO


ALTER proc [dbo].[spREP_Aggregat_Jahr]
@ItemID int, @Jahr int, @Gesamt bit=1
/*
Jahresübersicht für ein Jahr

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try

declare @Einh1 varchar(10), @Einh2 varchar(10), @SQL nvarchar(max), @EinWert bit

declare @Fill bit, @AM int

if @Jahr<YEAR(getdate()) set @Fill=1 else set @Fill=0
set @AM = MONTH(getdate())


set @EinWert=0
if exists (select * from dbo.t_aggregate
	where AG_ID=@ItemID 
		and isnull(AG_Einheit1,'')='')
		set @EinWert=1

select @Einh1=AG_Einheit1, @Einh2=AG_Einheit2
from t_Aggregate
where AG_ID=@ItemID


create table #erg(Monat int
	, Anzeige varchar(255)
	, Soll1 money
	, Wert1 money
	, Delta1 money
	, Soll2 money
	, Wert2 money
	, Delta2 money
	, KumSoll1 money
	, KumWert1 money
	, KumDelta1 money
	, KumSoll2 money
	, KumWert2 money
	, KumDelta2 money
	)

insert into #erg(Monat
	, Anzeige
	, Soll1
	, Wert1
	, Soll2
	, Wert2
)
select ID_Monat
	, MIN(MonatName) as x
	, sum(ID_Soll1)
	, sum(ID_Wert1)
	, sum(ID_Soll2)
	, sum(ID_Wert2)
from t_itemdata id inner join t_aggregateitem ag
	on id.ID_I_ID=ag.ai_i_id inner join t_Monate m
	on ID_Monat=m.Monat
where AI_AG_ID=@ItemID
	and ID_jahr = @Jahr
group by ID_Monat
order by id_monat


update #erg 
set KumSoll1 = isnull(Soll1,0)+ISNULL((select SUM(soll1) from #erg as e where e.Monat<#erg.Monat),0),
	 KumSoll2 = isnull(Soll2,0)+ISNULL((select SUM(soll2) from #erg as e where e.Monat<#erg.Monat),0)
	 
update #erg 
set KumWert1 = isnull(Wert1,0)+ISNULL((select SUM(Wert1) from #erg as e where e.Monat<#erg.Monat),0)
where Wert1 is not null

update #erg 
set KumWert2 = isnull(Wert2,0)+ISNULL((select SUM(Wert2) from #erg as e where e.Monat<#erg.Monat),0)
where @Fill=1 OR (Monat<=@AM)

update #erg
set Wert1=0
where Wert1 is null and (@Fill=1 OR (Monat<=@AM))

update #erg
set Wert2=0
where Wert2 is null and (@Fill=1 OR (Monat<=@AM))

if @Gesamt=1
begin
	insert into #erg(Monat
		, Anzeige
		, Soll1
		, Wert1
		, Soll2
		, Wert2
	)
	select 99999
		, 'Gesamt'
		, sum(Soll1)
		, sum(Wert1)
		, sum(Soll2)
		, sum(Wert2)		
	from #erg
end 
update #erg set Delta1 = (Wert1/Soll1-1)*100 where ISNULL(soll1,0)<>0

update #erg set Delta2 = (Wert2/Soll2-1)*100 where ISNULL(soll2,0)<>0

update #erg set KumDelta1 = (KumWert1/KumSoll1-1)*100 where ISNULL(Kumsoll1,0)<>0

update #erg set KumDelta2 = (KumWert2/KumSoll2-1)*100 where ISNULL(Kumsoll2,0)<>0

if @EinWert=1
begin 
	set @SQL='select Anzeige as Monat
		, Soll2 as [Soll '+@Einh2+']
		, Wert2 as [Ist '+@Einh2+']
		, Delta2 as [Abw. Soll-Ist-'+@Einh2+' %]
		, KumSoll2 as [Kum. Soll '+@Einh2+']
		, KumWert2 as [Kum. Ist '+@Einh2+']
		, KumDelta2 as [Kum. Abw. Soll-Ist-'+@Einh2+' %]
	from #erg
	order by #erg.Monat'
end
else
begin
	set @SQL='select Anzeige as Monat
		, Soll1 as [Soll '+@Einh1+']
		, Wert1 as [Ist '+@Einh1+']
		, Delta1 as [Abw. Soll-Ist-'+@Einh1+' %]
		, Soll2 as [Soll '+@Einh2+']
		, Wert2 as [Ist '+@Einh2+']
		, Delta2 as [Abw. Soll-Ist-'+@Einh2+' %]
		, KumSoll1 as [Kum. Soll '+@Einh1+']
		, KumWert1 as [Kum Ist '+@Einh1+']
		, KumDelta1 as [Kum Abw. Soll-Ist-'+@Einh1+' %]
		, KumSoll2 as [Kum. Soll '+@Einh2+']
		, KumWert2 as [Kum. Ist '+@Einh2+']
		, KumDelta2 as [Kum. Abw. Soll-Ist-'+@Einh2+' %]
	from #erg
	order by #erg.Monat'
end

exec dbo.sp_executesql @SQL

--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
--end catch




GO

GRANT EXECUTE ON [dbo].[spREP_Aggregat_Jahr] TO [ReportingAdmin] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spREP_Aggregat_JahrVorjahr]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spREP_Aggregat_JahrVorjahr] AS' 
END

GO


ALTER proc [dbo].[spREP_Aggregat_JahrVorjahr]
@ItemID int, @Jahr int, @Gesamt bit=1
/*
Jahresübersicht für ein Jahr

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try

declare @Einh1 varchar(10), @Einh2 varchar(10), @SQL nvarchar(max), @EinWert bit, @Vorjahr int

set @Vorjahr=@Jahr-1

declare @Fill bit, @AM int

if @Jahr<YEAR(getdate()) set @Fill=1 else set @Fill=0
set @AM = MONTH(getdate())


set @EinWert=0
if exists (select * from dbo.t_aggregate
	where AG_ID=@ItemID 
		and isnull(AG_Einheit1,'')='')
		set @EinWert=1

select @Einh1=AG_Einheit1, @Einh2=AG_Einheit2
from t_Aggregate
where AG_ID=@ItemID


create table #erg(Monat int
	, Anzeige varchar(255)
	, Soll1 money
	, Wert1 money
	, Wert3 money
	, Soll2 money
	, Wert2 money
	, Wert4 money
	, KumSoll1 money
	, KumWert1 money
	, KumWert3 money
	, KumSoll2 money
	, KumWert2 money
	, KumWert4 money
	)

insert into #erg(Monat
	, Anzeige
	, Soll1
	, Wert1
	, Soll2
	, Wert2
)
select ID_Monat
	, MIN(MonatName) as x
	, sum(ID_Soll1)
	, sum(ID_Wert1)
	, sum(ID_Soll2)
	, sum(ID_Wert2)
from t_itemdata id inner join t_aggregateitem ag
	on id.ID_I_ID=ag.ai_i_id inner join t_Monate m
	on ID_Monat=m.Monat
where AI_AG_ID=@ItemID
	and ID_jahr = @Jahr
group by ID_Monat
order by id_monat

update #erg
set Wert3=W1,
	Wert4=W2
from #erg inner join (select ID_Monat as Monat
			, sum(ID_Wert1) as W1
			, sum(ID_Wert2) as W2
		from t_itemdata id inner join t_aggregateitem ag
			on id.ID_I_ID=ag.ai_i_id inner join t_Monate m
			on ID_Monat=m.Monat
		where AI_AG_ID=@ItemID
			and ID_jahr = @Vorjahr
		group by ID_Monat) as x
on #erg.Monat=x.Monat




update #erg 
set KumSoll1 = isnull(Soll1,0)+ISNULL((select SUM(soll1) from #erg as e where e.Monat<#erg.Monat),0),
	 KumSoll2 = isnull(Soll2,0)+ISNULL((select SUM(soll2) from #erg as e where e.Monat<#erg.Monat),0)
	 
update #erg 
set KumWert1 = isnull(Wert1,0)+ISNULL((select SUM(Wert1) from #erg as e where e.Monat<#erg.Monat),0)
where Wert1 is not null

update #erg 
set KumWert3 = isnull(Wert3,0)+ISNULL((select SUM(Wert3) from #erg as e where e.Monat<#erg.Monat),0)
where Wert3 is not null

update #erg 
set KumWert2 = isnull(Wert2,0)+ISNULL((select SUM(Wert2) from #erg as e where e.Monat<#erg.Monat),0)
where @Fill=1 OR (Monat<=@AM)

update #erg 
set KumWert4 = isnull(Wert4,0)+ISNULL((select SUM(Wert4) from #erg as e where e.Monat<#erg.Monat),0)
where Wert4 is not null

update #erg
set Wert1=0
where Wert1 is null and (@Fill=1 OR (Monat<=@AM))

update #erg
set Wert2=0
where Wert2 is null and (@Fill=1 OR (Monat<=@AM))

if @Gesamt=1
begin
	insert into #erg(Monat
		, Anzeige
		, Soll1
		, Wert1
		, Soll2
		, Wert2
	)
	select 99999
		, 'Gesamt'
		, sum(Soll1)
		, sum(Wert1)
		, sum(Soll2)
		, sum(Wert2)		
	from #erg
end 


if @EinWert=1
begin 
	set @SQL='select Anzeige as Monat
		, round(Soll2,0) as [Soll '+@Einh2+']
		, round(Wert2,0) as [Ist '+@Einh2+']
		, round(Wert4,0) as [Ist Vorjahr '+@Einh2+']
		, round(KumSoll2,0) as [Kum. Soll '+@Einh2+']
		, round(KumWert2,0) as [Kum. Ist '+@Einh2+']
		, round(KumWert4,0) as [Kum. Ist Vorjahr '+@Einh2+']
	from #erg
	order by #erg.Monat'
end
else
begin
	set @SQL='select Anzeige as Monat
		, round(Soll1,0) as [Soll '+@Einh1+']
		, round(Wert1,0) as [Ist '+@Einh1+']
		, round(Wert3,0) as [Ist Vorjahr '+@Einh1+']
		, round(Soll2,0) as [Soll '+@Einh2+']
		, round(Wert2,0) as [Ist '+@Einh2+']
		, round(Wert4,0) as [Ist Vorjahr'+@Einh2+']
		, round(KumSoll1,0) as [Kum. Soll '+@Einh1+']
		, round(KumWert1,0) as [Kum Ist '+@Einh1+']
		, round(KumWert3,0) as [Kum Ist '+@Einh1+']
		, round(KumSoll2,0) as [Kum. Soll '+@Einh2+']
		, round(KumWert2,0) as [Kum. Ist '+@Einh2+']
		, round(KumWert4,0) as [Kum. Ist Vorjahr '+@Einh2+']
	from #erg
	order by #erg.Monat'
end

exec dbo.sp_executesql @SQL

--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
--end catch






GO

GRANT EXECUTE ON [dbo].[spREP_Aggregat_JahrVorjahr] TO [ReportingAdmin] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spREP_Aggregat_Total]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spREP_Aggregat_Total] AS' 
END

GO


ALTER proc [dbo].[spREP_Aggregat_Total]
@ItemID int, @Gesamt bit=1
/*
Jahresübersicht für ein Jahr

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try

declare @Einh1 varchar(10), @Einh2 varchar(10), @SQL nvarchar(max), @EinWert bit, @Kum bit

declare @Start int, @Ende int

set @Ende=YEAR(getdate())

set @Start = @Ende -11

set @EinWert=0
if exists (select * from dbo.t_aggregate
	where AG_ID=@ItemID 
		and isnull(AG_Einheit1,'')='')
		set @EinWert=1

select @Einh1=AG_Einheit1, @Einh2=AG_Einheit2, @Kum=AG_Kumuliert
from t_Aggregate
where AG_ID=@ItemID


create table #erg(Monat int
	, Anzeige varchar(255)
	, Soll1 money
	, Wert1 money
	, Delta1 money
	, Soll2 money
	, Wert2 money
	, Delta2 money
	, KumSoll1 money
	, KumWert1 money
	, KumDelta1 money
	, KumSoll2 money
	, KumWert2 money
	, KumDelta2 money
	)

insert into #erg(Monat
	, Anzeige
	, Soll1
	, Wert1
	, Soll2
	, Wert2
)
select ID_Jahr
	, ID_jahr as x
	, sum(ID_Soll1)
	, sum(ID_Wert1)
	, sum(ID_Soll2)
	, sum(ID_Wert2)
from t_itemdata id inner join t_aggregateitem ag
	on id.ID_I_ID=ag.ai_i_id inner join t_Monate m
	on ID_Monat=m.Monat
where AI_AG_ID=@ItemID
	and ID_Jahr>@Start
	and ID_Jahr<=@Ende
group by ID_Jahr
order by id_jahr


update #erg 
set KumSoll1 = isnull(Soll1,0)+ISNULL((select SUM(soll1) from #erg as e where e.Monat<#erg.Monat),0),
	 KumSoll2 = isnull(Soll2,0)+ISNULL((select SUM(soll2) from #erg as e where e.Monat<#erg.Monat),0)
	 
update #erg 
set KumWert1 = isnull(Wert1,0)+ISNULL((select SUM(Wert1) from #erg as e where e.Monat<#erg.Monat),0)
where Wert1 is not null

update #erg 
set KumWert2 = isnull(Wert2,0)+ISNULL((select SUM(Wert2) from #erg as e where e.Monat<#erg.Monat),0)
where Wert2 is not null


if @Gesamt=1
begin
	insert into #erg(Monat
		, Anzeige
		, Soll1
		, Wert1
		, Soll2
		, Wert2
	)
	select 99999
		, 'Gesamt'
		, sum(Soll1)
		, sum(Wert1)
		, sum(Soll2)
		, sum(Wert2)		
	from #erg
end

update #erg set Delta1 = (Wert1/Soll1-1)*100 where ISNULL(soll1,0)<>0

update #erg set Delta2 = (Wert2/Soll2-1)*100 where ISNULL(soll2,0)<>0

update #erg set KumDelta1 = (KumWert1/KumSoll1-1)*100 where ISNULL(Kumsoll1,0)<>0

update #erg set KumDelta2 = (KumWert2/KumSoll2-1)*100 where ISNULL(Kumsoll2,0)<>0

if @EinWert=1
begin 
	if @Kum=0
	begin
		set @SQL='select Anzeige as Jahr
			, Soll2 as [Soll '+@Einh2+']
			, Wert2 as [Ist '+@Einh2+']
			, Delta2 as [Abw. Soll-Ist-'+@Einh2+' %]
		from #erg
		order by #erg.Monat'	
	
	end
	else
	begin
		set @SQL='select Anzeige as Jahr
			, Soll2 as [Soll '+@Einh2+']
			, Wert2 as [Ist '+@Einh2+']
			, Delta2 as [Abw. Soll-Ist-'+@Einh2+' %]
			, KumSoll2 as [Kum. Soll '+@Einh2+']
			, KumWert2 as [Kum. Ist '+@Einh2+']
			, KumDelta2 as [Kum. Abw. Soll-Ist-'+@Einh2+' %]
		from #erg
		order by #erg.Monat'
	end
end
else
begin
	if @Kum=0
	begin
		set @SQL='select Anzeige as Jahr
			, Soll1 as [Soll '+@Einh1+']
			, Wert1 as [Ist '+@Einh1+']
			, Delta1 as [Abw. Soll-Ist-'+@Einh1+' %]
			, Soll2 as [Soll '+@Einh2+']
			, Wert2 as [Ist '+@Einh2+']
			, Delta2 as [Abw. Soll-Ist-'+@Einh2+' %]
		from #erg
		order by #erg.Monat'
	end
	else
	begin
		set @SQL='select Anzeige as Jahr
			, Soll1 as [Soll '+@Einh1+']
			, Wert1 as [Ist '+@Einh1+']
			, Delta1 as [Abw. Soll-Ist-'+@Einh1+' %]
			, Soll2 as [Soll '+@Einh2+']
			, Wert2 as [Ist '+@Einh2+']
			, Delta2 as [Abw. Soll-Ist-'+@Einh2+' %]
			, KumSoll1 as [Kum. Soll '+@Einh1+']
			, KumWert1 as [Kum Ist '+@Einh1+']
			, KumDelta1 as [Kum Abw. Soll-Ist-'+@Einh1+' %]
			, KumSoll2 as [Kum. Soll '+@Einh2+']
			, KumWert2 as [Kum. Ist '+@Einh2+']
			, KumDelta2 as [Kum. Abw. Soll-Ist-'+@Einh2+' %]
		from #erg
		order by #erg.Monat'	
	end
end

print @sql

exec dbo.sp_executesql @SQL

--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
--end catch



GO

GRANT EXECUTE ON [dbo].[spREP_Aggregat_Total] TO [ReportingAdmin] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spREP_Domain_Jahr]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spREP_Domain_Jahr] AS' 
END

GO


ALTER proc [dbo].[spREP_Domain_Jahr]
@OwnerId int, @DomainId int, @Year int
/*
Auswertung einer Domain für einen Owner

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try

create table #erg(E_Name varchar(255),
	E_Wert1 money,
	E_Wert2 money,
	E_Soll1 money,
	E_Soll2 money)


declare @MinEinheit varchar(50), @Domain varchar(255), @Einheit varchar(255)
	
select @MinEinheit= MIN(isnull(I_Einheit1,''))	
	, @Domain=MIN(DO_name)
	, @Einheit=MAX(I_Einheit2)
FROM dbo.t_Domain INNER JOIN dbo.t_DomainItemValues
     ON dbo.t_Domain.DO_ID = dbo.t_DomainItemValues.DOI_DO_ID
	INNER JOIN dbo.t_Item 
	ON dbo.t_DomainItemValues.DOI_I_ID  = dbo.t_Item.I_ID
where I_O_ID=@OwnerId                      
	
insert into #erg(E_Name, E_Wert1, E_Wert2, E_Soll1, E_Soll2)
SELECT  DOI_Value,
			sum(dbo.t_ItemData.ID_Wert1) as Wert1,
		    sum(dbo.t_ItemData.ID_Wert2) as Wert2, 
			sum(dbo.t_ItemData.ID_Soll1) as Soll1, 
			sum(dbo.t_ItemData.ID_Soll2) as Soll2
FROM         dbo.t_Domain 
       INNER JOIN
                      dbo.t_DomainItemValues
                      ON dbo.t_Domain.DO_ID = dbo.t_DomainItemValues.DOI_DO_ID
		 INNER JOIN
                      dbo.t_Item ON dbo.t_DomainItemValues.DOI_I_ID  = dbo.t_Item.I_ID
         INNER JOIN
                      dbo.t_ItemData ON dbo.t_ItemData.ID_I_ID = dbo.t_Item.I_ID                   
where I_O_ID=@OwnerId 
	and ID_Jahr=@Year
group by DOI_Value


declare @SQL nvarchar(max)

if @MinEinheit=''
begin
	set @SQL = 'select
		E_Name as ['+@Domain+']
		, E_Wert2 as [Ist '+@Einheit+']
		, E_Soll2 as [Soll '+@Einheit+']
		from #erg
		order by E_name'
end
else
begin
	set @SQL = 'select
		E_Name as ['+@Domain+']
		, E_Wert1 as [Ist '+@MinEinheit+']
		, E_Wert2 as [Ist '+@Einheit+']
		, E_Soll1 as [Soll '+@MinEinheit+']
		, E_Soll2 as [Soll '+@Einheit+']
		from #erg
		order by E_name'
end

exec sp_executesql @SQL



select DOI_Value, I_Name, ID_Jahr, ID_Monat, ID_Wert2
FROM         dbo.t_Domain 
       INNER JOIN
                      dbo.t_DomainItemValues
                      ON dbo.t_Domain.DO_ID = dbo.t_DomainItemValues.DOI_DO_ID
		 INNER JOIN
                      dbo.t_Item ON dbo.t_DomainItemValues.DOI_I_ID  = dbo.t_Item.I_ID
         INNER JOIN
                      dbo.t_ItemData ON dbo.t_ItemData.ID_I_ID = dbo.t_Item.I_ID                   
where I_O_ID=@OwnerId 
	and ID_Jahr=@Year
order by DOI_Value, I_Name, ID_Jahr, ID_Monat




--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
--end catch



GO

GRANT EXECUTE ON [dbo].[spREP_Domain_Jahr] TO [ReportingAdmin] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spREP_Item_Details]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spREP_Item_Details] AS' 
END

GO


ALTER proc [dbo].[spREP_Item_Details]
@ItemID int
/*
Details zum Item anzeigen

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try

declare @erg table (Anzeige varchar(255), Wert varchar(255))

insert into @Erg
select 'Kaufbetrag', cast(I_kaufbetrag as varchar(25))+' EUR'
from t_Item
where I_ID=@ItemID
	and I_kaufbetrag is not null

insert into @Erg
select 'Kaufdatum', convert(varchar, I_kaufdatum, 104)
from t_Item
where I_ID=@ItemID
	and I_kaufdatum is not null
	
insert into @Erg
select 'IRR Soll', cast(round(I_IRR_Soll*100,2) as varchar(255))+'%'
from t_Item
where I_ID=@ItemID
	and I_IRR_Soll is not null

insert into @Erg
select 'IRR Ist', cast(round(I_IRR_Ist*100,2) as varchar(255))+'%'
from t_Item
where I_ID=@ItemID
	and I_IRR_Soll is not null

select * from @Erg



--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
--end catch



GO

GRANT EXECUTE ON [dbo].[spREP_Item_Details] TO [ReportingAdmin] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spREP_Item_Jahr]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spREP_Item_Jahr] AS' 
END

GO


ALTER proc [dbo].[spREP_Item_Jahr]
@ItemID int, @Jahr int
/*
Jahresübersicht für ein Jahr

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try

declare @Einh1 varchar(10), @Einh2 varchar(10), @SQL nvarchar(max), @EinWert bit
declare @Fill bit, @AM int

if @Jahr<YEAR(getdate()) set @Fill=1 else set @Fill=0
set @AM = MONTH(getdate())

set @EinWert=0
if exists (select * from dbo.t_item 
	where I_ID=@ItemID 
		and isnull(I_Einheit1,'')=''
		and I_Umrechnungsfaktor=1)
		set @EinWert=1

select @Einh1=I_Einheit1, @Einh2=I_Einheit2
from t_Item
where I_ID=@ItemID


create table #erg(Monat int
	, Anzeige varchar(255)
	, Soll1 money
	, Wert1 money
	, Delta1 money
	, Soll2 money
	, Wert2 money
	, Delta2 money
	, KumSoll1 money
	, KumWert1 money
	, KumDelta1 money
	, KumSoll2 money
	, KumWert2 money
	, KumDelta2 money
	)

insert into #erg(Monat
	, Anzeige
	, Soll1
	, Wert1
	, Soll2
	, Wert2
)
select ID_Monat
	, MonatName as x
	, ID_Soll1
	, ID_Wert1
	, ID_Soll2
	, ID_Wert2
from t_itemdata id inner join t_Monate m
	on ID_Monat=m.Monat
where ID_I_ID=@ItemID
	and ID_jahr = @Jahr
order by id_monat




update #erg 
set KumSoll1 = isnull(Soll1,0)+ISNULL((select SUM(soll1) from #erg as e where e.Monat<#erg.Monat),0),
	 KumSoll2 = isnull(Soll2,0)+ISNULL((select SUM(soll2) from #erg as e where e.Monat<#erg.Monat),0)
	 
update #erg 
set KumWert1 = isnull(Wert1,0)+ISNULL((select SUM(Wert1) from #erg as e where e.Monat<#erg.Monat),0)
where Wert1 is not null

update #erg 
set KumWert2 = isnull(Wert2,0)+ISNULL((select SUM(Wert2) from #erg as e where e.Monat<#erg.Monat),0)
where @Fill=1 OR (Monat<=@AM)

update #erg
set Wert1=0
where Wert1 is null and (@Fill=1 OR (Monat<=@AM))

update #erg
set Wert2=0
where Wert2 is null and (@Fill=1 OR (Monat<=@AM))


insert into #erg(Monat
	, Anzeige
	, Soll1
	, Wert1
	, Soll2
	, Wert2
)
select 99999
	, 'Gesamt'
	, sum(Soll1)
	, sum(Wert1)
	, sum(Soll2)
	, sum(Wert2)		
from #erg

update #erg set Delta1 = (Wert1/Soll1-1)*100 where ISNULL(soll1,0)<>0

update #erg set Delta2 = (Wert2/Soll2-1)*100 where ISNULL(soll2,0)<>0

update #erg set KumDelta1 = (KumWert1/KumSoll1-1)*100 where ISNULL(Kumsoll1,0)<>0

update #erg set KumDelta2 = (KumWert2/KumSoll2-1)*100 where ISNULL(Kumsoll2,0)<>0

if @EinWert=1
begin 
	set @SQL='select Anzeige as Monat
		, Soll2 as [Soll '+@Einh2+']
		, Wert2 as [Ist '+@Einh2+']
		, Delta2 as [Abw. Soll-Ist-'+@Einh2+' %]
		, KumSoll2 as [Kum. Soll '+@Einh2+']
		, KumWert2 as [Kum. Ist '+@Einh2+']
		, KumDelta2 as [Kum. Abw. Soll-Ist-'+@Einh2+' %]
	from #erg
	order by #erg.Monat'
end
else
begin
	set @SQL='select Anzeige as Monat
		, Soll1 as [Soll '+@Einh1+']
		, Wert1 as [Ist '+@Einh1+']
		, Delta1 as [Abw. Soll-Ist-'+@Einh1+' %]
		, Soll2 as [Soll '+@Einh2+']
		, Wert2 as [Ist '+@Einh2+']
		, Delta2 as [Abw. Soll-Ist-'+@Einh2+' %]
		, KumSoll1 as [Kum. Soll '+@Einh1+']
		, KumWert1 as [Kum Ist '+@Einh1+']
		, KumDelta1 as [Kum Abw. Soll-Ist-'+@Einh1+' %]
		, KumSoll2 as [Kum. Soll '+@Einh2+']
		, KumWert2 as [Kum. Ist '+@Einh2+']
		, KumDelta2 as [Kum. Abw. Soll-Ist-'+@Einh2+' %]
	from #erg
	order by #erg.Monat'
end

exec dbo.sp_executesql @SQL

--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
--end catch



GO

GRANT EXECUTE ON [dbo].[spREP_Item_Jahr] TO [ReportingAdmin] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spREP_Item_Total]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spREP_Item_Total] AS' 
END

GO


ALTER proc [dbo].[spREP_Item_Total]
@ItemID int
/*
Jahresübersicht für ein Jahr

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try

declare @Einh1 varchar(10), @Einh2 varchar(10), @SQL nvarchar(max), @EinWert bit, @Kum bit

declare @Start int, @Ende int

select @Start=min(ID_Datum/100)
from t_ItemData
where ID_I_ID=@ItemID

set @Ende=YEAR(getdate())

if (@Start<@Ende -11) set @Start = @Ende -11

set @EinWert=0
if exists (select * from dbo.t_item 
	where I_ID=@ItemID 
		and isnull(I_Einheit1,'')=''
		and I_Umrechnungsfaktor=1)
		set @EinWert=1

select @Einh1=I_Einheit1, @Einh2=I_Einheit2, @Kum=I_Kumuliert
from t_Item
where I_ID=@ItemID


create table #erg(Monat int
	, Anzeige varchar(255)
	, Soll1 money
	, Wert1 money
	, Delta1 money
	, Soll2 money
	, Wert2 money
	, Delta2 money
	, KumSoll1 money
	, KumWert1 money
	, KumDelta1 money
	, KumSoll2 money
	, KumWert2 money
	, KumDelta2 money
	)

insert into #erg(Monat
	, Anzeige
	, Soll1
	, Wert1
	, Soll2
	, Wert2
)
select ID_Jahr
	, ID_jahr as x
	, sum(ID_Soll1)
	, sum(ID_Wert1)
	, sum(ID_Soll2)
	, sum(ID_Wert2)
from t_itemdata id
where ID_I_ID=@ItemID
	 and ID_Jahr between @Start and @Ende
group by id_jahr
order by id_jahr



update #erg 
set KumSoll1 = isnull(Soll1,0)+ISNULL((select SUM(soll1) from #erg as e where e.Monat<#erg.Monat),0),
	 KumSoll2 = isnull(Soll2,0)+ISNULL((select SUM(soll2) from #erg as e where e.Monat<#erg.Monat),0)
	 
update #erg 
set KumWert1 = isnull(Wert1,0)+ISNULL((select SUM(Wert1) from #erg as e where e.Monat<#erg.Monat),0)
where Wert1 is not null

update #erg 
set KumWert2 = isnull(Wert2,0)+ISNULL((select SUM(Wert2) from #erg as e where e.Monat<#erg.Monat),0)
where Wert2 is not null

insert into #erg(Monat
	, Anzeige
	, Soll1
	, Wert1
	, Soll2
	, Wert2
)
select 99999
	, 'Gesamt'
	, sum(Soll1)
	, sum(Wert1)
	, sum(Soll2)
	, sum(Wert2)		
from #erg

update #erg set Delta1 = (Wert1/Soll1-1)*100 where ISNULL(soll1,0)<>0

update #erg set Delta2 = (Wert2/Soll2-1)*100 where ISNULL(soll2,0)<>0

update #erg set KumDelta1 = (KumWert1/KumSoll1-1)*100 where ISNULL(Kumsoll1,0)<>0

update #erg set KumDelta2 = (KumWert2/KumSoll2-1)*100 where ISNULL(Kumsoll2,0)<>0

if @EinWert=1
begin 
	if @Kum=0
	begin
		set @SQL='select Anzeige as Jahr
			, Soll2 as [Soll '+@Einh2+']
			, Wert2 as [Ist '+@Einh2+']
			, Delta2 as [Abw. Soll-Ist-'+@Einh2+' %]
		from #erg
		order by #erg.Monat'
	end
	else
	begin
		set @SQL='select Anzeige as Jahr
			, Soll2 as [Soll '+@Einh2+']
			, Wert2 as [Ist '+@Einh2+']
			, Delta2 as [Abw. Soll-Ist-'+@Einh2+' %]
			, KumSoll2 as [Kum. Soll '+@Einh2+']
			, KumWert2 as [Kum. Ist '+@Einh2+']
			, KumDelta2 as [Kum. Abw. Soll-Ist-'+@Einh2+' %]
		from #erg
		order by #erg.Monat'
	
	end
end
else
begin
	if @kUM=0
	begin
			set @SQL='select Anzeige as Jahr
			, Soll1 as [Soll '+@Einh1+']
			, Wert1 as [Ist '+@Einh1+']
			, Delta1 as [Abw. Soll-Ist-'+@Einh1+' %]
			, Soll2 as [Soll '+@Einh2+']
			, Wert2 as [Ist '+@Einh2+']
			, Delta2 as [Abw. Soll-Ist-'+@Einh2+' %]
		from #erg
		order by #erg.Monat'
	end
	else
	begin
		set @SQL='select Anzeige as Jahr
			, Soll1 as [Soll '+@Einh1+']
			, Wert1 as [Ist '+@Einh1+']
			, Delta1 as [Abw. Soll-Ist-'+@Einh1+' %]
			, Soll2 as [Soll '+@Einh2+']
			, Wert2 as [Ist '+@Einh2+']
			, Delta2 as [Abw. Soll-Ist-'+@Einh2+' %]
			, KumSoll1 as [Kum. Soll '+@Einh1+']
			, KumWert1 as [Kum Ist '+@Einh1+']
			, KumDelta1 as [Kum Abw. Soll-Ist-'+@Einh1+' %]
			, KumSoll2 as [Kum. Soll '+@Einh2+']
			, KumWert2 as [Kum. Ist '+@Einh2+']
			, KumDelta2 as [Kum. Abw. Soll-Ist-'+@Einh2+' %]
		from #erg
		order by #erg.Monat'	
	end

end

exec dbo.sp_executesql @SQL

--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
--end catch




GO

GRANT EXECUTE ON [dbo].[spREP_Item_Total] TO [ReportingAdmin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spREP_Item_Total] TO [ReportingDataUpdater] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spWEB_Chart_Copy]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spWEB_Chart_Copy] AS' 
END

GO


ALTER proc [dbo].[spWEB_Chart_Copy]
@AltID int
/*


© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try

INSERT INTO [dbo].[Web_Charts]
           ([WC_GUID]
           ,[WC_Title]
           ,[WC_Sql]
           ,[WC_YUnit]
           ,[WC_ChartType]
           ,[WC_Columns]
           ,[WC_Copyright]
           ,[WC_ExportDataTable]
           ,[WC_ColumnsDataTable])
SELECT NEWID()
      ,[WC_Title]
      ,[WC_Sql]
      ,[WC_YUnit]
      ,[WC_ChartType]
      ,[WC_Columns]
      ,[WC_Copyright]
      ,[WC_ExportDataTable]
      ,[WC_ColumnsDataTable]
FROM [dbo].[Web_Charts]
where WC_ID=@AltId

declare @NewID int

set @NewID = @@IDENTITY

INSERT INTO [dbo].[Web_Charts_Target]
           ([WCT_WC_ID]
           ,[WCT_TargetPath])
SELECT @NewID
      ,[WCT_TargetPath]
FROM [dbo].[Web_Charts_Target]
where [WCT_WC_ID]=@AltId




--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
--end catch



GO

GRANT EXECUTE ON [dbo].[spWEB_Chart_Copy] TO [ReportingAdmin] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spWeb_Charts_Copy]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spWeb_Charts_Copy] AS' 
END

GO


ALTER proc [dbo].[spWeb_Charts_Copy]
@ID int
/*


© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

begin try

	declare @New int

	INSERT INTO [dbo].[Web_Charts]
           ([WC_Title]
           ,[WC_Sql]
           ,[WC_YUnit]
           ,[WC_ChartType]
           ,[WC_Columns]
           ,[WC_Copyright])
 	SELECT [WC_Title]
		  ,[WC_Sql]
		  ,[WC_YUnit]
		  ,[WC_ChartType]
		  ,[WC_Columns]
		  ,[WC_Copyright]
	FROM [dbo].[Web_Charts]
	where wc_id=@ID

	set @New = @@IDENTITY
	
	INSERT INTO [dbo].[Web_Charts_Target]
           ([WCT_ID]
           ,[WCT_WC_ID]
           ,[WCT_TargetPath])
	SELECT newid()
		,@New
		,[WCT_TargetPath]
	FROM [dbo].[Web_Charts_Target]
	where [WCT_WC_ID]=@ID





end try
begin catch
	declare @Mail varchar(255), @MailMsg varchar(max)

	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
	print @MailMsg
	
	--exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
end catch



GO

GRANT EXECUTE ON [dbo].[spWeb_Charts_Copy] TO [ReportingAdmin] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spWeb_Charts_Fetch]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spWeb_Charts_Fetch] AS' 
END

GO


ALTER proc [dbo].[spWeb_Charts_Fetch]
@ID int
/*
Daten eines Webcharts holen

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

begin try

	SELECT [WC_ID]
      ,[WC_GUID]
      ,[WC_Title]
      ,[WC_Sql]
      ,[WC_YUnit]
      ,[WC_ChartType]
      ,[WC_Columns]
	FROM [dbo].[Web_Charts]
	WHERE WC_ID=@ID

end try
begin catch
	declare @Mail varchar(255), @MailMsg varchar(max)

	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
	print @MailMsg
	
	--exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
end catch



GO

GRANT EXECUTE ON [dbo].[spWeb_Charts_Fetch] TO [ReportingAdmin] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spWeb_Charts_FetchAll]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spWeb_Charts_FetchAll] AS' 
END

GO


ALTER proc [dbo].[spWeb_Charts_FetchAll]

/*
Webcharts erzeugen

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

begin try

	SELECT *
	FROM [BodoReporting].[dbo].[Web_Charts]
	--where WC_ID=52

end try
begin catch
	declare @Mail varchar(255), @MailMsg varchar(max)

	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
	print @MailMsg
	
	--exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
end catch




GO

GRANT EXECUTE ON [dbo].[spWeb_Charts_FetchAll] TO [ReportingAdmin] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spWeb_Charts_Targets_Get]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spWeb_Charts_Targets_Get] AS' 
END

GO


ALTER proc [dbo].[spWeb_Charts_Targets_Get]
@ID int
/*
WebChartTargets holen

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

begin try

	SELECT [WCT_ID]
		  ,[WCT_WC_ID]
		  ,[WCT_TargetPath]
	FROM [BodoReporting].[dbo].[Web_Charts_Target]
	where [WCT_WC_ID]=@ID



end try
begin catch
	declare @Mail varchar(255), @MailMsg varchar(max)

	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
	print @MailMsg
	
	--exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
end catch



GO

GRANT EXECUTE ON [dbo].[spWeb_Charts_Targets_Get] TO [ReportingAdmin] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spWEB_ReportCharts]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spWEB_ReportCharts] AS' 
END

GO


ALTER proc [dbo].[spWEB_ReportCharts]
@WR_ID int
/*
Charts für einen Report anzeigen

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try

select *
from web_reportingchart
where c_wr_id=@WR_ID
order by C_SortID


--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
--end catch



GO

GRANT EXECUTE ON [dbo].[spWEB_ReportCharts] TO [ReportingAdmin] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spWEB_Reporting]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spWEB_Reporting] AS' 
END

GO



ALTER proc [dbo].[spWEB_Reporting]
@FileName varchar(255)
/*


© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try


SELECT [WR_Name]
      ,[WR_SQL]
      , WR_Filename
      ,[WR_Name] as WR_Title
      ,[WR_Name] as WR_Subject
      , WR_Author
      , WR_ID
      , WR_AddInfos
--      , WR_ShortName
		, WR_BackgroundImagePath
		, WR_LogoPath, 
		[WR_TYPE],
	[WR_C_ChartType],
	[WR_C_Columns],
	[WR_C_ColumnsDataTable],
	[WR_C_Y_Unit],
	[WR_C_Source_ID],
	[WR_C_SortID],
	[WR_C_LegendLength],
	WR_SortID,
	WR_ShowInToc,
	WR_Title as WR_Title1,
	WR_Landscape
FROM [dbo].[WEB_Reporting]
where WR_Filename=@FileName
ORDER BY WR_SortID

--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
--end catch



GO

GRANT EXECUTE ON [dbo].[spWEB_Reporting] TO [ReportingAdmin] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spWEB_Reporting_File]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spWEB_Reporting_File] AS' 
END

GO



ALTER proc [dbo].[spWEB_Reporting_File]
@FileName varchar(255)
/*
Hole die unterschiedlichen Files für Reports

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try


select WR_Filename,
	MIN(WR_Author) as WR_Author,
	MIN(WR_ShortName) as WR_ShortName,
	min(WR_LogoPath) as WR_LogoPath,
	max(cast(WR_Landscape as tinyint)) as WR_Landscape,
	max(WR_BackgroundImagePath) as WR_BackgroundImagePath
from WEB_Reporting
where WR_FileName = @FileName
--where WR_FileName IN ('Bodoconsult_PV.pdf') --, 'BP_Gesamtbericht.pdf', 'BC_LiquiForecast.pdf', 'Andrea_Gesamtbericht.pdf') --'BP_Gesamtbericht.pdf', 'Bodoconsult_PV.pdf', 'Johanna_Gesamtbericht.pdf')
group by WR_FileName

--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
--end catch



GO

GRANT EXECUTE ON [dbo].[spWEB_Reporting_File] TO [ReportingAdmin] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spWEB_Reporting_Files]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spWEB_Reporting_Files] AS' 
END

GO



ALTER proc [dbo].[spWEB_Reporting_Files]
/*
Hole die unterschiedlichen Files für Reports

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try


select WR_Filename,
	MIN(WR_Author) as WR_Author,
	MIN(WR_ShortName) as WR_ShortName,
	min(WR_LogoPath) as WR_LogoPath,
	max(cast(WR_Landscape as tinyint)) as WR_Landscape,
	max(WR_BackgroundImagePath) as WR_BackgroundImagePath
from WEB_Reporting
--where WR_FileName IN ('Bodoconsult_PV.pdf') --, 'BP_Gesamtbericht.pdf', 'BC_LiquiForecast.pdf', 'Andrea_Gesamtbericht.pdf') --'BP_Gesamtbericht.pdf', 'Bodoconsult_PV.pdf', 'Johanna_Gesamtbericht.pdf')
group by WR_FileName

--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
--end catch








GO

GRANT EXECUTE ON [dbo].[spWEB_Reporting_Files] TO [ReportingAdmin] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spWEB_Reporting_GetItemNumber]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spWEB_Reporting_GetItemNumber] AS' 
END

GO


ALTER proc [dbo].[spWEB_Reporting_GetItemNumber]
@FileName varchar(255)
/*


© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try

select COUNT(*)
from WEB_Reporting
where WR_FileName=@FileName



--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
--end catch



GO

GRANT EXECUTE ON [dbo].[spWEB_Reporting_GetItemNumber] TO [ReportingAdmin] AS [dbo]

GO

GRANT EXECUTE ON [dbo].[spWEB_Reporting_GetItemNumber] TO [ReportingDataUpdater] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spWEB_ReportingChart_Details]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spWEB_ReportingChart_Details] AS' 
END

GO


ALTER proc [dbo].[spWEB_ReportingChart_Details]
@C_ID int
/*
Chart-Daten holen

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try

select *
from web_reportingchart
where C_ID=@C_ID

--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
--end catch



GO

GRANT EXECUTE ON [dbo].[spWEB_ReportingChart_Details] TO [ReportingAdmin] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spWEB_ReportingTarget]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spWEB_ReportingTarget] AS' 
END

GO



ALTER proc [dbo].[spWEB_ReportingTarget]

/*
Kopiere exportierte Reports an ihr finales Ziel

© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

--begin try

SELECT [RT_FileName]
      ,[RT_Target]
FROM [dbo].[WEB_ReportingTarget]
ORDER BY RT_FileName




--end try
--begin catch
--	declare @Mail varchar(255), @MailMsg varchar(max)

--	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

--	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
--	print @MailMsg
	
--	exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
--end catch





GO

GRANT EXECUTE ON [dbo].[spWEB_ReportingTarget] TO [ReportingAdmin] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spWeb_Tables_FetchAll]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spWeb_Tables_FetchAll] AS' 
END

GO


ALTER proc [dbo].[spWeb_Tables_FetchAll]

/*


© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

begin try

	select *
	from dbo.Web_Tables
	order by WT_ID


end try
begin catch
	declare @Mail varchar(255), @MailMsg varchar(max)

	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
	print @MailMsg
	
	--exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
end catch



GO

GRANT EXECUTE ON [dbo].[spWeb_Tables_FetchAll] TO [ReportingAdmin] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[spWeb_Tables_Targets_Get]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[spWeb_Tables_Targets_Get] AS' 
END

GO


ALTER proc [dbo].[spWeb_Tables_Targets_Get]
@ID int
/*


© 2011 Bodoconsult EDV-Dienstleistungen GmbH
*/
as


set nocount on
set transaction isolation level read uncommitted

begin try

	SELECT [WTT_ID]
		,[WTT_WT_ID]
		,[WTT_TargetPath]
	FROM [dbo].[Web_Tables_Targets]
	where [WTT_WT_ID]=@ID


end try
begin catch
	declare @Mail varchar(255), @MailMsg varchar(max)

	select @Mail=CAST(value as varchar(255)) from dbo.Settings where SKey = 'MailAdmin'

	set @MailMsg= DB_NAME()+': '+ERROR_PROCEDURE()+': Row '+cast(ERROR_LINE() as varchar(max))+': '+ERROR_MESSAGE()
	
	print @MailMsg
	
	--exec dbo.spMail_New @Mail, 'Database-Error',@MailMsg, null, null, null
	
end catch



GO

GRANT EXECUTE ON [dbo].[spWeb_Tables_Targets_Get] TO [ReportingAdmin] AS [dbo]

GO

SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[FormatNum]') AND type in (N'FN', N'IF', N'TF', N'FS', N'FT'))
BEGIN
execute dbo.sp_executesql @statement = N'

CREATE FUNCTION [FormatNum]
	(
@N float,
@I smallint,
@D smallint
	)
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

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[irr]') AND type in (N'FN', N'IF', N'TF', N'FS', N'FT'))
BEGIN
execute dbo.sp_executesql @statement = N'
CREATE function irr(
@d datetime
) returns decimal(18,10) as begin
declare @irrPrev float set @irrPrev = 0
declare @irr float set @irr = 0.1
declare @pvPrev float
declare @pv float

if not exists (select * from t_IRR where amt<0) return null
if not exists (select * from t_IRR where amt>0) return null

set @pvPrev = (select sum(amt) from t_IRR)
set @pv = (select sum(amt/power(1e0+@irr,cast(d-@d as float)/360e0))
from t_IRR)
while abs(@pv) >= 0.0001 
begin
	declare @t float
	set @t = @irrPrev
	set @irrPrev = @irr
	set @irr = @irr + (@t-@irr)*@pv/(@pv-@pvPrev)
	set @pvPrev = @pv
	set @pv = (select sum(amt/power(1e0+@irr,cast(d-@d as float)/365e0))
	from t_IRR	)
end
return @irr
end
' 
END


GO

GRANT EXECUTE ON [dbo].[irr] TO [ReportingAdmin] AS [dbo]

GO

