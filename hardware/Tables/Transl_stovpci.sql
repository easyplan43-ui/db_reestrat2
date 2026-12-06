USE [vpn_serv01]
GO

/****** Object:  Table [hardware].[Transl_stovpci2]    Script Date: 12/6/2026 7:10:27 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [hardware].[Transl_stovpci2](
	[eng_namestovp] [varchar](30) NOT NULL,
	[ukr_namestovp] [nvarchar](30) NOT NULL,
	[table_name] [nvarchar](30) NOT NULL,
 CONSTRAINT [PK_transl_engstovp_table] PRIMARY KEY CLUSTERED 
(
	[eng_namestovp] ASC,
	[table_name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

