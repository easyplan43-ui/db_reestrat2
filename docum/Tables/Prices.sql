USE [vpn_serv01]
GO

/****** Object:  Table [docum].[Prices]    Script Date: 12/6/2026 7:07:25 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [docum].[Prices](
	[Priceid] [int] IDENTITY(1,1) NOT NULL,
	[Prodid] [int] NOT NULL,
	[Pricetypeid] [int] NOT NULL,
	[Cina] [decimal](8, 2) NOT NULL,
	[Startdate] [datetime] NOT NULL,
 CONSTRAINT [PK_Prices_Priceid] PRIMARY KEY CLUSTERED 
(
	[Priceid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [docum].[Prices] ADD  CONSTRAINT [Date_price_started]  DEFAULT (getdate()) FOR [Startdate]
GO

ALTER TABLE [docum].[Prices]  WITH CHECK ADD  CONSTRAINT [FK_Prices_Product] FOREIGN KEY([Prodid])
REFERENCES [hardware].[Products] ([Prodid])
ON DELETE CASCADE
GO

ALTER TABLE [docum].[Prices] CHECK CONSTRAINT [FK_Prices_Product]
GO

ALTER TABLE [docum].[Prices]  WITH CHECK ADD  CONSTRAINT [FK_Prices_Typeprice] FOREIGN KEY([Pricetypeid])
REFERENCES [docum].[Type_price] ([pritypeid])
GO

ALTER TABLE [docum].[Prices] CHECK CONSTRAINT [FK_Prices_Typeprice]
GO

ALTER TABLE [docum].[Prices]  WITH CHECK ADD  CONSTRAINT [Perev_minusov_price] CHECK  (([Cina]>=(0)))
GO

ALTER TABLE [docum].[Prices] CHECK CONSTRAINT [Perev_minusov_price]
GO

