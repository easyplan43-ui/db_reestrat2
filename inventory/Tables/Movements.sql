USE [vpn_serv01]
GO

/****** Object:  Table [inventory].[Movements]    Script Date: 12/6/2026 7:14:12 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [inventory].[Movements](
	[Movid] [int] IDENTITY(1,1) NOT NULL,
	[Fromlocatid] [int] NOT NULL,
	[Tolocatid] [int] NOT NULL,
	[Prodid] [int] NOT NULL,
	[Kilkist] [int] NOT NULL,
	[Movedate] [datetime] NULL,
	[Userid] [int] NULL,
	[Comments] [nvarchar](100) NULL,
PRIMARY KEY CLUSTERED 
(
	[Movid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [inventory].[Movements] ADD  DEFAULT (getdate()) FOR [Movedate]
GO

