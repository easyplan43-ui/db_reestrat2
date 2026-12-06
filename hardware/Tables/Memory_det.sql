USE [vpn_serv01]
GO

/****** Object:  Table [hardware].[Memory_det]    Script Date: 12/6/2026 7:09:11 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [hardware].[Memory_det](
	[memid] [int] NOT NULL,
	[mem_type] [varchar](50) NOT NULL,
	[capacity] [int] NULL,
	[speed] [int] NULL,
 CONSTRAINT [PK_Memory_Memid] PRIMARY KEY CLUSTERED 
(
	[memid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [hardware].[Memory_det]  WITH CHECK ADD  CONSTRAINT [FK_Memory_Product] FOREIGN KEY([memid])
REFERENCES [hardware].[Products] ([Prodid])
ON DELETE CASCADE
GO

ALTER TABLE [hardware].[Memory_det] CHECK CONSTRAINT [FK_Memory_Product]
GO

