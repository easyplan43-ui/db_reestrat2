USE [vpn_serv01]
GO

/****** Object:  Table [hardware].[Proccess_det]    Script Date: 12/6/2026 7:09:23 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [hardware].[Proccess_det](
	[proccid] [int] NOT NULL,
	[socket] [varchar](30) NOT NULL,
	[cores] [int] NOT NULL,
	[threads] [int] NOT NULL,
	[frequency] [decimal](4, 2) NOT NULL,
	[watt] [int] NOT NULL,
 CONSTRAINT [PK_Proccess_Proccid] PRIMARY KEY CLUSTERED 
(
	[proccid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [hardware].[Proccess_det]  WITH CHECK ADD  CONSTRAINT [FK_Processor_Product] FOREIGN KEY([proccid])
REFERENCES [hardware].[Products] ([Prodid])
ON DELETE CASCADE
GO

ALTER TABLE [hardware].[Proccess_det] CHECK CONSTRAINT [FK_Processor_Product]
GO

