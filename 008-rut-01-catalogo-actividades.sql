BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261225201800_Rut01ActivityCatalog'
)
BEGIN
    ALTER TABLE [ACTIVITY_TYPE] ADD [ActivitySyncGeneration] bigint NOT NULL DEFAULT CAST(0 AS bigint);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261225201800_Rut01ActivityCatalog'
)
BEGIN
    ALTER TABLE [ACTIVITY_TYPE] ADD [DefaultCompanyInternalName] nvarchar(max) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261225201800_Rut01ActivityCatalog'
)
BEGIN
    ALTER TABLE [ACTIVITY_TYPE] ADD [DefaultCriteria] nvarchar(max) NOT NULL DEFAULT N'[]';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261225201800_Rut01ActivityCatalog'
)
BEGIN
    CREATE TABLE [CATALOG_ACTIVITY] (
        [Id] uniqueidentifier NOT NULL,
        [TypeId] uniqueidentifier NOT NULL,
        [SourceValue] nvarchar(max) NOT NULL,
        [SourceValueHash] binary(32) NOT NULL,
        [Name] nvarchar(max) NOT NULL,
        [AvailableForSelection] bit NOT NULL,
        [SpecialProperties] nvarchar(max) NOT NULL,
        [Criteria] nvarchar(max) NOT NULL,
        [CompanyInternalName] nvarchar(max) NULL,
        [CreatedBy] uniqueidentifier NOT NULL,
        [CreatedAt] datetimeoffset NOT NULL,
        [LastEditedBy] uniqueidentifier NULL,
        [LastEditedAt] datetimeoffset NULL,
        [Version] rowversion NOT NULL,
        CONSTRAINT [PK_CATALOG_ACTIVITY] PRIMARY KEY ([Id]),
        CONSTRAINT [CK_CATALOG_ACTIVITY_Criteria_Json] CHECK (ISJSON([Criteria]) = 1),
        CONSTRAINT [CK_CATALOG_ACTIVITY_SpecialProperties_Json] CHECK (ISJSON([SpecialProperties]) = 1),
        CONSTRAINT [FK_CATALOG_ACTIVITY_ACTIVITY_TYPE_TypeId] FOREIGN KEY ([TypeId]) REFERENCES [ACTIVITY_TYPE] ([Id]) ON DELETE NO ACTION,
        CONSTRAINT [FK_CATALOG_ACTIVITY_APP_USER_CreatedBy] FOREIGN KEY ([CreatedBy]) REFERENCES [APP_USER] ([Id]) ON DELETE NO ACTION,
        CONSTRAINT [FK_CATALOG_ACTIVITY_APP_USER_LastEditedBy] FOREIGN KEY ([LastEditedBy]) REFERENCES [APP_USER] ([Id]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261225201800_Rut01ActivityCatalog'
)
BEGIN
    EXEC(N'ALTER TABLE [ACTIVITY_TYPE] ADD CONSTRAINT [CK_ACTIVITY_TYPE_DefaultCriteria_Json] CHECK (ISJSON([DefaultCriteria]) = 1)');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261225201800_Rut01ActivityCatalog'
)
BEGIN
    CREATE INDEX [IX_CATALOG_ACTIVITY_CreatedBy] ON [CATALOG_ACTIVITY] ([CreatedBy]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261225201800_Rut01ActivityCatalog'
)
BEGIN
    CREATE INDEX [IX_CATALOG_ACTIVITY_LastEditedBy] ON [CATALOG_ACTIVITY] ([LastEditedBy]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261225201800_Rut01ActivityCatalog'
)
BEGIN
    CREATE UNIQUE INDEX [UX_CATALOG_ACTIVITY_Type_SourceHash] ON [CATALOG_ACTIVITY] ([TypeId], [SourceValueHash]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261225201800_Rut01ActivityCatalog'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261225201800_Rut01ActivityCatalog', N'10.0.16');
END;

COMMIT;
GO

