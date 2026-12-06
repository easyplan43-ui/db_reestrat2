USE [vpn_serv01]
GO

/****** Object:  Table [hardware].[Storage_det]    Script Date: 12/6/2026 7:09:56 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [hardware].[Storage_det](
	[storid] [int] NOT NULL,
	[stor_type] [varchar](15) NOT NULL,
	[disk_capacity] [int] NULL,
	[disk_speed] [int] NULL,
 CONSTRAINT [PK_Stordet_storid] PRIMARY KEY CLUSTERED 
(
	[storid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [hardware].[Storage_det]  WITH CHECK ADD  CONSTRAINT [FK_Storage_Product] FOREIGN KEY([storid])
REFERENCES [hardware].[Products] ([Prodid])
ON DELETE CASCADE
GO

ALTER TABLE [hardware].[Storage_det] CHECK CONSTRAINT [FK_Storage_Product]
GO

