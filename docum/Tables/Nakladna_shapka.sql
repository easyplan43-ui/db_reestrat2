USE [vpn_serv01]
GO

/****** Object:  Table [docum].[Nakladna_shapka]    Script Date: 12/6/2026 7:07:13 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [docum].[Nakladna_shapka](
	[Naklid] [int] IDENTITY(1,1) NOT NULL,
	[Num_naklad] [nvarchar](30) NOT NULL,
	[Date_naklad] [datetime] NOT NULL,
	[Date_vnesena] [datetime] NOT NULL,
	[fromto_whomid] [int] NOT NULL,
	[Skladid] [int] NOT NULL,
	[Tot_sum] [decimal](5, 2) NOT NULL,
	[Type_moveid] [int] NOT NULL,
 CONSTRAINT [PK_naklshapka_Naklid] PRIMARY KEY CLUSTERED 
(
	[Naklid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [docum].[Nakladna_shapka] ADD  CONSTRAINT [Total_Naklad_Totsum]  DEFAULT ((0.00)) FOR [Tot_sum]
GO

ALTER TABLE [docum].[Nakladna_shapka]  WITH CHECK ADD  CONSTRAINT [FK_Naklad_Skladu] FOREIGN KEY([Skladid])
REFERENCES [inventory].[Skladu] ([Locid])
GO

ALTER TABLE [docum].[Nakladna_shapka] CHECK CONSTRAINT [FK_Naklad_Skladu]
GO

ALTER TABLE [docum].[Nakladna_shapka]  WITH CHECK ADD  CONSTRAINT [FK_Naklshapk_Typemove] FOREIGN KEY([Type_moveid])
REFERENCES [docum].[Type_move] ([Movid])
GO

ALTER TABLE [docum].[Nakladna_shapka] CHECK CONSTRAINT [FK_Naklshapk_Typemove]
GO

ALTER TABLE [docum].[Nakladna_shapka]  WITH CHECK ADD  CONSTRAINT [FK_Naklshapka_Agentu] FOREIGN KEY([fromto_whomid])
REFERENCES [contragent].[Agentu] ([Contid])
GO

ALTER TABLE [docum].[Nakladna_shapka] CHECK CONSTRAINT [FK_Naklshapka_Agentu]
GO

