USE [vpn_serv01]
GO

/****** Object:  Table [hardware].[Products]    Script Date: 12/6/2026 7:09:42 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [hardware].[Products](
	[Prodid] [int] IDENTITY(1,1) NOT NULL,
	[Category_catid] [int] NOT NULL,
	[Artukyl] [varchar](25) NOT NULL,
	[Nazva_tov] [nvarchar](50) NOT NULL,
	[Description] [nvarchar](200) NOT NULL,
	[Created] [datetime] NULL,
	[ZArtukyl] [varchar](25) NULL,
 CONSTRAINT [PK_Products_Prodid] PRIMARY KEY CLUSTERED 
(
	[Prodid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

SET ANSI_PADDING ON
GO

/****** Object:  Index [IN_Products_Nazva_tov]    Script Date: 12/6/2026 7:09:43 PM ******/
CREATE NONCLUSTERED INDEX [IN_Products_Nazva_tov] ON [hardware].[Products]
(
	[Nazva_tov] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO

SET ANSI_PADDING ON
GO

/****** Object:  Index [IN_UK_Products_Artukyl]    Script Date: 12/6/2026 7:09:43 PM ******/
CREATE UNIQUE NONCLUSTERED INDEX [IN_UK_Products_Artukyl] ON [hardware].[Products]
(
	[Artukyl] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO

SET ANSI_PADDING ON
GO

/****** Object:  Index [IN_UK_Products_ZArtukyl]    Script Date: 12/6/2026 7:09:43 PM ******/
CREATE UNIQUE NONCLUSTERED INDEX [IN_UK_Products_ZArtukyl] ON [hardware].[Products]
(
	[ZArtukyl] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO

ALTER TABLE [hardware].[Products] ADD  CONSTRAINT [Date_Products_Created]  DEFAULT (getdate()) FOR [Created]
GO

ALTER TABLE [hardware].[Products]  WITH CHECK ADD  CONSTRAINT [FK_Products_Category] FOREIGN KEY([Category_catid])
REFERENCES [hardware].[Categories] ([Catid])
GO

ALTER TABLE [hardware].[Products] CHECK CONSTRAINT [FK_Products_Category]
GO

