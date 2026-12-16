CREATE TABLE [dbo].[CartItems] (
    [Id]        INT           IDENTITY (1, 1) NOT NULL,
    [UserId]    INT           NOT NULL,
    [ProductId] INT           NOT NULL,
    [Quantity]  INT           NOT NULL,
    [AddedAt]   DATETIME2 (7) NOT NULL,
    CONSTRAINT [PK_CartItems] PRIMARY KEY CLUSTERED ([Id] ASC),
    CONSTRAINT [FK_CartItems_Products_ProductId] FOREIGN KEY ([ProductId]) REFERENCES [dbo].[Products] ([Id]) ON DELETE CASCADE,
    CONSTRAINT [FK_CartItems_Users_UserId] FOREIGN KEY ([UserId]) REFERENCES [dbo].[Users] ([Id]) ON DELETE CASCADE
);


GO
CREATE NONCLUSTERED INDEX [IX_CartItems_ProductId]
    ON [dbo].[CartItems]([ProductId] ASC);


GO
CREATE UNIQUE NONCLUSTERED INDEX [IX_CartItems_UserId_ProductId]
    ON [dbo].[CartItems]([UserId] ASC, [ProductId] ASC);

