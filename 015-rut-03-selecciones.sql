BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261229001030_Rut03RouteSelections'
)
BEGIN
    CREATE TABLE [ROUTE_ASSIGNMENT_SELECTION] (
        [Id] uniqueidentifier NOT NULL,
        [ActorId] uniqueidentifier NOT NULL,
        [Revision] uniqueidentifier NOT NULL,
        [ManualJson] nvarchar(max) NOT NULL,
        [FilteredJson] nvarchar(max) NOT NULL,
        [ExcludedJson] nvarchar(max) NOT NULL,
        CONSTRAINT [PK_ROUTE_ASSIGNMENT_SELECTION] PRIMARY KEY ([Id]),
        CONSTRAINT [CK_ROUTE_SELECTION_Excluded_Json] CHECK (ISJSON([ExcludedJson]) = 1),
        CONSTRAINT [CK_ROUTE_SELECTION_Filtered_Json] CHECK (ISJSON([FilteredJson]) = 1),
        CONSTRAINT [CK_ROUTE_SELECTION_Manual_Json] CHECK (ISJSON([ManualJson]) = 1),
        CONSTRAINT [FK_ROUTE_ASSIGNMENT_SELECTION_APP_USER_ActorId] FOREIGN KEY ([ActorId]) REFERENCES [APP_USER] ([Id]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261229001030_Rut03RouteSelections'
)
BEGIN
    CREATE INDEX [IX_ROUTE_ASSIGNMENT_SELECTION_ActorId_Id] ON [ROUTE_ASSIGNMENT_SELECTION] ([ActorId], [Id]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261229001030_Rut03RouteSelections'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261229001030_Rut03RouteSelections', N'10.0.16');
END;

COMMIT;
GO

