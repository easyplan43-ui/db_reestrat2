USE [vpn_serv01]
GO

/****** Object:  Table [hardware].[Mainboard_det]    Script Date: 12/6/2026 7:08:57 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [hardware].[Mainboard_det](
	[boardid] [int] NOT NULL,
	[socket] [nvarchar](30) NOT NULL,
	[chipset] [nvarchar](30) NOT NULL,
	[form_factor] [nvarchar](15) NOT NULL,
	[ram_slots] [int] NOT NULL,
 CONSTRAINT [PK_Mainboard_Boardid] PRIMARY KEY CLUSTERED 
(
	[boardid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [hardware].[Mainboard_det]  WITH CHECK ADD  CONSTRAINT [FK_Mainboard_Product] FOREIGN KEY([boardid])
REFERENCES [hardware].[Products] ([Prodid])
ON DELETE CASCADE
GO

ALTER TABLE [hardware].[Mainboard_det] CHECK CONSTRAINT [FK_Mainboard_Product]
GO

