BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261231171125_Tip01PhoneLabelsDescription'
)
BEGIN
    ALTER TABLE [ACTIVITY_TYPE] ADD [Description] nvarchar(250) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261231171125_Tip01PhoneLabelsDescription'
)
BEGIN
    ALTER TABLE [ACTIVITY_TYPE] ADD [IsNameCustomized] bit NOT NULL DEFAULT CAST(0 AS bit);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261231171125_Tip01PhoneLabelsDescription'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261231171125_Tip01PhoneLabelsDescription', N'10.0.16');
END;

COMMIT;
GO
