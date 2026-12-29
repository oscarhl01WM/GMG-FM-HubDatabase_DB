BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261229005443_Hub01StudentCacheProgress'
)
BEGIN
    ALTER TABLE [STUDENT_CACHE_REFRESH_REQUEST] ADD [LastProcessedTargetId] uniqueidentifier NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261229005443_Hub01StudentCacheProgress'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261229005443_Hub01StudentCacheProgress', N'10.0.16');
END;

COMMIT;
GO

