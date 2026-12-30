BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261230005137_Seg01InitializeSyncCapability'
)
BEGIN
    IF NOT EXISTS (SELECT 1 FROM [ACTIVITY_SYNC_CAPABILITY] WITH (UPDLOCK, HOLDLOCK) WHERE [Id] = 1)
        INSERT INTO [ACTIVITY_SYNC_CAPABILITY] ([Id], [State]) VALUES (1, 1);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261230005137_Seg01InitializeSyncCapability'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261230005137_Seg01InitializeSyncCapability', N'10.0.16');
END;

COMMIT;
GO
