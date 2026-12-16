CREATE TABLE [dbo].[Categories] (
    [Id]          INT             IDENTITY (1, 1) NOT NULL,
    [Code]        NVARCHAR (50)   NOT NULL,
    [Name]        NVARCHAR (150)  NOT NULL,
    [Description] NVARCHAR (1500) NULL,
    [DeletedAt]   DATETIME2 (7)   NULL,
    [IsDeleted]   BIT             DEFAULT (CONVERT([bit],(0))) NOT NULL,
    CONSTRAINT [PK_Categories] PRIMARY KEY CLUSTERED ([Id] ASC)
);

