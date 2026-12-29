BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261229191504_Seg01ClosedSyncCapability'
)
BEGIN
    CREATE TABLE [ACTIVITY_SYNC_CAPABILITY] (
        [Id] int NOT NULL,
        [State] int NOT NULL,
        CONSTRAINT [PK_ACTIVITY_SYNC_CAPABILITY] PRIMARY KEY ([Id]),
        CONSTRAINT [CK_ACTIVITY_SYNC_CAPABILITY_Singleton] CHECK ([Id] = 1),
        CONSTRAINT [CK_ACTIVITY_SYNC_CAPABILITY_State] CHECK ([State] IN (0, 1, 2, 3))
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261229191504_Seg01ClosedSyncCapability'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261229191504_Seg01ClosedSyncCapability', N'10.0.16');
END;

COMMIT;
GO

