USE [vpn_serv01]
GO

/****** Object:  Table [inventory].[Skladu]    Script Date: 12/6/2026 7:14:27 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [inventory].[Skladu](
	[Locid] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](50) NOT NULL,
	[Typeid] [int] NOT NULL,
	[City] [nvarchar](20) NOT NULL,
	[Address] [nvarchar](50) NULL,
	[IsActive] [bit] NULL,
 CONSTRAINT [PK_Skladu_Locid] PRIMARY KEY CLUSTERED 
(
	[Locid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [IN_UK_Skladu_Name] UNIQUE NONCLUSTERED 
(
	[Name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [inventory].[Skladu] ADD  CONSTRAINT [DF__Skladu__IsActive__3429BB53]  DEFAULT ((1)) FOR [IsActive]
GO

ALTER TABLE [inventory].[Skladu]  WITH CHECK ADD  CONSTRAINT [FK_Skladu_TypePoints] FOREIGN KEY([Typeid])
REFERENCES [inventory].[Type_points] ([Typid])
GO

ALTER TABLE [inventory].[Skladu] CHECK CONSTRAINT [FK_Skladu_TypePoints]
GO

