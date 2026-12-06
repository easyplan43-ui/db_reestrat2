USE [vpn_serv01]
GO

/****** Object:  Table [inventory].[Zalushku]    Script Date: 12/6/2026 7:15:14 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [inventory].[Zalushku](
	[Locid] [int] NOT NULL,
	[Prodid] [int] NOT NULL,
	[Kilkist] [int] NOT NULL,
 CONSTRAINT [PK_Zalushku_Locid_Prodid] PRIMARY KEY CLUSTERED 
(
	[Locid] ASC,
	[Prodid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [inventory].[Zalushku]  WITH CHECK ADD  CONSTRAINT [FK_Zalushku_Product] FOREIGN KEY([Prodid])
REFERENCES [hardware].[Products] ([Prodid])
ON DELETE CASCADE
GO

ALTER TABLE [inventory].[Zalushku] CHECK CONSTRAINT [FK_Zalushku_Product]
GO

ALTER TABLE [inventory].[Zalushku]  WITH CHECK ADD  CONSTRAINT [FK_Zalushku_Skladu] FOREIGN KEY([Locid])
REFERENCES [inventory].[Skladu] ([Locid])
ON DELETE CASCADE
GO

ALTER TABLE [inventory].[Zalushku] CHECK CONSTRAINT [FK_Zalushku_Skladu]
GO

