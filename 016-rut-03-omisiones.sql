BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261229002152_Rut03PreviewOmissions'
)
BEGIN
    ALTER TABLE [ROUTE_ASSIGNMENT_PREVIEW_BUSINESS] ADD [OmissionCode] nvarchar(80) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261229002152_Rut03PreviewOmissions'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261229002152_Rut03PreviewOmissions', N'10.0.16');
END;

COMMIT;
GO

