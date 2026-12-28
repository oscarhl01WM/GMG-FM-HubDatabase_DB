BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228160604_Tip02ActivityTemplates'
)
BEGIN
    ALTER TABLE [CATALOG_ACTIVITY] DROP CONSTRAINT [CK_CATALOG_ACTIVITY_SpecialProperties_Json];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228160604_Tip02ActivityTemplates'
)
BEGIN
    ALTER TABLE [ACTIVITY_TYPE] DROP CONSTRAINT [CK_ACTIVITY_TYPE_SpecialProperties_Json];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228160604_Tip02ActivityTemplates'
)
BEGIN
    DECLARE @var nvarchar(max);
    SELECT @var = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[CATALOG_ACTIVITY]') AND [c].[name] = N'CompanyInternalName');
    IF @var IS NOT NULL EXEC(N'ALTER TABLE [CATALOG_ACTIVITY] DROP CONSTRAINT ' + @var + ';');
    ALTER TABLE [CATALOG_ACTIVITY] DROP COLUMN [CompanyInternalName];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228160604_Tip02ActivityTemplates'
)
BEGIN
    DECLARE @var1 nvarchar(max);
    SELECT @var1 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[ACTIVITY_TYPE]') AND [c].[name] = N'DefaultCompanyInternalName');
    IF @var1 IS NOT NULL EXEC(N'ALTER TABLE [ACTIVITY_TYPE] DROP CONSTRAINT ' + @var1 + ';');
    ALTER TABLE [ACTIVITY_TYPE] DROP COLUMN [DefaultCompanyInternalName];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228160604_Tip02ActivityTemplates'
)
BEGIN
    EXEC sp_rename N'[CATALOG_ACTIVITY].[SpecialProperties]', N'ActivityTemplate', 'COLUMN';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228160604_Tip02ActivityTemplates'
)
BEGIN
    EXEC sp_rename N'[ACTIVITY_TYPE].[SpecialProperties]', N'TypeTemplate', 'COLUMN';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228160604_Tip02ActivityTemplates'
)
BEGIN
    EXEC(N'IF EXISTS (SELECT 1 FROM [ACTIVITY_TYPE] WHERE ISJSON([TypeTemplate]) <> 1 OR LEFT(LTRIM([TypeTemplate]), 1) <> ''['')
       OR EXISTS (SELECT 1 FROM [CATALOG_ACTIVITY] WHERE ISJSON([ActivityTemplate]) <> 1 OR LEFT(LTRIM([ActivityTemplate]), 1) <> ''['')
        THROW 51000, ''Hay plantillas de propiedades que no son arreglos JSON válidos.'', 1;
    UPDATE [ACTIVITY_TYPE]
      SET [TypeTemplate] = N''{"schemaVersion":1,"specialProperties":'' + [TypeTemplate] + N''}'';
    UPDATE [CATALOG_ACTIVITY]
      SET [ActivityTemplate] = N''{"schemaVersion":1,"specialProperties":'' + [ActivityTemplate] + N'',"modules":[],"localFields":[]}'';')
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228160604_Tip02ActivityTemplates'
)
BEGIN
    UPDATE [ACTIVITY_TYPE] SET [DefaultCriteria] = N'[]'
    WHERE ISJSON([DefaultCriteria]) <> 1 OR LEFT(LTRIM([DefaultCriteria]), 1) <> '['
       OR (SELECT COUNT(*) FROM OPENJSON([DefaultCriteria])) > 1
       OR EXISTS (SELECT 1 FROM OPENJSON([DefaultCriteria]) AS c
         WHERE c.[type] <> 5 OR JSON_VALUE(CASE WHEN c.[type] = 5 THEN c.[value] ELSE N'{}' END, '$.kind') NOT IN ('minimumGrade','attendance','passFail','modules')
            OR JSON_VALUE(CASE WHEN c.[type] = 5 THEN c.[value] ELSE N'{}' END, '$.kind') IS NULL
            OR (JSON_VALUE(CASE WHEN c.[type] = 5 THEN c.[value] ELSE N'{}' END, '$.kind') = 'minimumGrade' AND
                (NOT EXISTS (SELECT 1 FROM OPENJSON(CASE WHEN c.[type] = 5 THEN c.[value] ELSE N'{}' END) AS m WHERE m.[key] = 'minimum' AND m.[type] = 2)
                 OR TRY_CONVERT(decimal(38,18), JSON_VALUE(CASE WHEN c.[type] = 5 THEN c.[value] ELSE N'{}' END, '$.minimum')) IS NULL
                 OR TRY_CONVERT(decimal(38,18), JSON_VALUE(CASE WHEN c.[type] = 5 THEN c.[value] ELSE N'{}' END, '$.minimum')) NOT BETWEEN 0 AND 100
                 OR TRY_CONVERT(decimal(38,18), JSON_VALUE(CASE WHEN c.[type] = 5 THEN c.[value] ELSE N'{}' END, '$.minimum')) <> ROUND(TRY_CONVERT(decimal(38,18), JSON_VALUE(CASE WHEN c.[type] = 5 THEN c.[value] ELSE N'{}' END, '$.minimum')), 2)))
            OR (JSON_VALUE(CASE WHEN c.[type] = 5 THEN c.[value] ELSE N'{}' END, '$.kind') <> 'minimumGrade' AND JSON_VALUE(CASE WHEN c.[type] = 5 THEN c.[value] ELSE N'{}' END, '$.minimum') IS NOT NULL));
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228160604_Tip02ActivityTemplates'
)
BEGIN
    UPDATE [CATALOG_ACTIVITY] SET [Criteria] = N'[]'
    WHERE ISJSON([Criteria]) <> 1 OR LEFT(LTRIM([Criteria]), 1) <> '['
       OR (SELECT COUNT(*) FROM OPENJSON([Criteria])) > 1
       OR EXISTS (SELECT 1 FROM OPENJSON([Criteria]) AS c
         WHERE c.[type] <> 5 OR JSON_VALUE(CASE WHEN c.[type] = 5 THEN c.[value] ELSE N'{}' END, '$.kind') NOT IN ('minimumGrade','attendance','passFail','modules')
            OR JSON_VALUE(CASE WHEN c.[type] = 5 THEN c.[value] ELSE N'{}' END, '$.kind') IS NULL
            OR (JSON_VALUE(CASE WHEN c.[type] = 5 THEN c.[value] ELSE N'{}' END, '$.kind') = 'minimumGrade' AND
                (NOT EXISTS (SELECT 1 FROM OPENJSON(CASE WHEN c.[type] = 5 THEN c.[value] ELSE N'{}' END) AS m WHERE m.[key] = 'minimum' AND m.[type] = 2)
                 OR TRY_CONVERT(decimal(38,18), JSON_VALUE(CASE WHEN c.[type] = 5 THEN c.[value] ELSE N'{}' END, '$.minimum')) IS NULL
                 OR TRY_CONVERT(decimal(38,18), JSON_VALUE(CASE WHEN c.[type] = 5 THEN c.[value] ELSE N'{}' END, '$.minimum')) NOT BETWEEN 0 AND 100
                 OR TRY_CONVERT(decimal(38,18), JSON_VALUE(CASE WHEN c.[type] = 5 THEN c.[value] ELSE N'{}' END, '$.minimum')) <> ROUND(TRY_CONVERT(decimal(38,18), JSON_VALUE(CASE WHEN c.[type] = 5 THEN c.[value] ELSE N'{}' END, '$.minimum')), 2)))
            OR (JSON_VALUE(CASE WHEN c.[type] = 5 THEN c.[value] ELSE N'{}' END, '$.kind') <> 'minimumGrade' AND JSON_VALUE(CASE WHEN c.[type] = 5 THEN c.[value] ELSE N'{}' END, '$.minimum') IS NOT NULL));
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228160604_Tip02ActivityTemplates'
)
BEGIN
    ALTER TABLE [ACTIVITY_TYPE] ADD [IsPlaceholder] bit NOT NULL DEFAULT CAST(0 AS bit);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228160604_Tip02ActivityTemplates'
)
BEGIN
    EXEC(N'ALTER TABLE [CATALOG_ACTIVITY] ADD CONSTRAINT [CK_CATALOG_ACTIVITY_ActivityTemplate_Json] CHECK (ISJSON([ActivityTemplate]) = 1)');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228160604_Tip02ActivityTemplates'
)
BEGIN
    EXEC(N'ALTER TABLE [ACTIVITY_TYPE] ADD CONSTRAINT [CK_ACTIVITY_TYPE_TypeTemplate_Json] CHECK (ISJSON([TypeTemplate]) = 1)');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228160604_Tip02ActivityTemplates'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261228160604_Tip02ActivityTemplates', N'10.0.16');
END;

COMMIT;
GO

