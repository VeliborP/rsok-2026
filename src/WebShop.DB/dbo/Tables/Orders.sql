CREATE TABLE [dbo].[Orders] (
    [Id]              INT             IDENTITY (1, 1) NOT NULL,
    [OrderNumber]     NVARCHAR (20)   NOT NULL,
    [UserId]          INT             NOT NULL,
    [OrderDate]       DATETIME2 (7)   NOT NULL,
    [Status]          INT             NOT NULL,
    [FullName]        NVARCHAR (150)  NOT NULL,
    [Address]         NVARCHAR (250)  NOT NULL,
    [City]            NVARCHAR (100)  NOT NULL,
    [PostalCode]      NVARCHAR (20)   NOT NULL,
    [Phone]           NVARCHAR (30)   NOT NULL,
    [Note]            NVARCHAR (1000) NULL,
    [TotalAmount]     DECIMAL (18, 2) NOT NULL,
    [StatusChangedAt] DATETIME2 (7)   NULL,
    [DeletedAt]       DATETIME2 (7)   NULL,
    [IsDeleted]       BIT             DEFAULT (CONVERT([bit],(0))) NOT NULL,
    CONSTRAINT [PK_Orders] PRIMARY KEY CLUSTERED ([Id] ASC),
    CONSTRAINT [FK_Orders_Users_UserId] FOREIGN KEY ([UserId]) REFERENCES [dbo].[Users] ([Id])
);


GO
CREATE UNIQUE NONCLUSTERED INDEX [IX_Orders_OrderNumber]
    ON [dbo].[Orders]([OrderNumber] ASC);


GO
CREATE NONCLUSTERED INDEX [IX_Orders_UserId]
    ON [dbo].[Orders]([UserId] ASC);

