CREATE TABLE [dbo].[Products] (
    [Id]          INT             IDENTITY (1, 1) NOT NULL,
    [Code]        NVARCHAR (50)   NOT NULL,
    [Name]        NVARCHAR (150)  NOT NULL,
    [Description] NVARCHAR (1500) NULL,
    [CategoryId]  INT             NULL,
    [ImagePath]   NVARCHAR (255)  NULL,
    [Price]       DECIMAL (18, 2) DEFAULT ((0.0)) NOT NULL,
    [DeletedAt]   DATETIME2 (7)   NULL,
    [IsDeleted]   BIT             DEFAULT (CONVERT([bit],(0))) NOT NULL,
    CONSTRAINT [PK_Products] PRIMARY KEY CLUSTERED ([Id] ASC),
    CONSTRAINT [FK_Products_Categories_CategoryId] FOREIGN KEY ([CategoryId]) REFERENCES [dbo].[Categories] ([Id])
);


GO
CREATE NONCLUSTERED INDEX [IX_Products_CategoryId]
    ON [dbo].[Products]([CategoryId] ASC);

