BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261230180759_Rep02CachePeriod'
)
BEGIN
    ALTER TABLE [STUDENT_CRM_CACHE] ADD [Period] nvarchar(450) COLLATE Latin1_General_100_BIN2 NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261230180759_Rep02CachePeriod'
)
BEGIN
    ALTER TABLE [STUDENT_CRM_CACHE] ADD [PeriodFailureCategory] nvarchar(64) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261230180759_Rep02CachePeriod'
)
BEGIN
    ALTER TABLE [STUDENT_CRM_CACHE] ADD [PeriodFetchedAtUtc] datetimeoffset NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261230180759_Rep02CachePeriod'
)
BEGIN
    ALTER TABLE [STUDENT_CRM_CACHE] ADD [PeriodLastFailureAtUtc] datetimeoffset NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261230180759_Rep02CachePeriod'
)
BEGIN
    ALTER TABLE [STUDENT_CRM_CACHE] ADD [PeriodRead] bit NOT NULL DEFAULT CAST(0 AS bit);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261230180759_Rep02CachePeriod'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261230180759_Rep02CachePeriod', N'10.0.16');
END;

COMMIT;
GO
