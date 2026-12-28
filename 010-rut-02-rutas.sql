BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228181924_Rut02Routes'
)
BEGIN
    CREATE TABLE [ROUTE] (
        [Id] uniqueidentifier NOT NULL,
        [CreatedByUserId] uniqueidentifier NOT NULL,
        [CreatedAt] datetimeoffset NOT NULL,
        CONSTRAINT [PK_ROUTE] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_ROUTE_APP_USER_CreatedByUserId] FOREIGN KEY ([CreatedByUserId]) REFERENCES [APP_USER] ([Id]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228181924_Rut02Routes'
)
BEGIN
    CREATE TABLE [ROUTE_NAME_RESERVATION] (
        [Id] uniqueidentifier NOT NULL,
        [RouteId] uniqueidentifier NOT NULL,
        [ComparisonKey] nvarchar(max) NOT NULL,
        [KeyHash] binary(32) NOT NULL,
        CONSTRAINT [PK_ROUTE_NAME_RESERVATION] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_ROUTE_NAME_RESERVATION_ROUTE_RouteId] FOREIGN KEY ([RouteId]) REFERENCES [ROUTE] ([Id]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228181924_Rut02Routes'
)
BEGIN
    CREATE TABLE [ROUTE_VERSION] (
        [Id] uniqueidentifier NOT NULL,
        [RouteId] uniqueidentifier NOT NULL,
        [VersionNumber] int NOT NULL,
        [Name] nvarchar(max) NOT NULL,
        [IsActive] bit NOT NULL,
        [BasedOnVersionId] uniqueidentifier NULL,
        [CreatedByUserId] uniqueidentifier NOT NULL,
        [CreatedAt] datetimeoffset NOT NULL,
        [Version] rowversion NOT NULL,
        CONSTRAINT [PK_ROUTE_VERSION] PRIMARY KEY ([Id]),
        CONSTRAINT [AK_ROUTE_VERSION_RouteId_Id] UNIQUE ([RouteId], [Id]),
        CONSTRAINT [CK_ROUTE_VERSION_Number] CHECK ([VersionNumber] > 0),
        CONSTRAINT [FK_ROUTE_VERSION_APP_USER_CreatedByUserId] FOREIGN KEY ([CreatedByUserId]) REFERENCES [APP_USER] ([Id]) ON DELETE NO ACTION,
        CONSTRAINT [FK_ROUTE_VERSION_ROUTE_RouteId] FOREIGN KEY ([RouteId]) REFERENCES [ROUTE] ([Id]) ON DELETE NO ACTION,
        CONSTRAINT [FK_ROUTE_VERSION_ROUTE_VERSION_RouteId_BasedOnVersionId] FOREIGN KEY ([RouteId], [BasedOnVersionId]) REFERENCES [ROUTE_VERSION] ([RouteId], [Id]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228181924_Rut02Routes'
)
BEGIN
    CREATE TABLE [ROUTE_VERSION_ACTIVITY] (
        [Id] uniqueidentifier NOT NULL,
        [RouteVersionId] uniqueidentifier NOT NULL,
        [ActivityId] uniqueidentifier NOT NULL,
        [Position] int NOT NULL,
        CONSTRAINT [PK_ROUTE_VERSION_ACTIVITY] PRIMARY KEY ([Id]),
        CONSTRAINT [CK_ROUTE_VERSION_ACTIVITY_Position] CHECK ([Position] > 0),
        CONSTRAINT [FK_ROUTE_VERSION_ACTIVITY_CATALOG_ACTIVITY_ActivityId] FOREIGN KEY ([ActivityId]) REFERENCES [CATALOG_ACTIVITY] ([Id]) ON DELETE NO ACTION,
        CONSTRAINT [FK_ROUTE_VERSION_ACTIVITY_ROUTE_VERSION_RouteVersionId] FOREIGN KEY ([RouteVersionId]) REFERENCES [ROUTE_VERSION] ([Id]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228181924_Rut02Routes'
)
BEGIN
    CREATE TABLE [ROUTE_VERSION_REQUIREMENT] (
        [Id] uniqueidentifier NOT NULL,
        [RouteVersionId] uniqueidentifier NOT NULL,
        [ActivityTypeId] uniqueidentifier NOT NULL,
        [Position] int NOT NULL,
        CONSTRAINT [PK_ROUTE_VERSION_REQUIREMENT] PRIMARY KEY ([Id]),
        CONSTRAINT [CK_ROUTE_VERSION_REQUIREMENT_Position] CHECK ([Position] > 0),
        CONSTRAINT [FK_ROUTE_VERSION_REQUIREMENT_ACTIVITY_TYPE_ActivityTypeId] FOREIGN KEY ([ActivityTypeId]) REFERENCES [ACTIVITY_TYPE] ([Id]) ON DELETE NO ACTION,
        CONSTRAINT [FK_ROUTE_VERSION_REQUIREMENT_ROUTE_VERSION_RouteVersionId] FOREIGN KEY ([RouteVersionId]) REFERENCES [ROUTE_VERSION] ([Id]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228181924_Rut02Routes'
)
BEGIN
    CREATE INDEX [IX_ROUTE_CreatedByUserId] ON [ROUTE] ([CreatedByUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228181924_Rut02Routes'
)
BEGIN
    CREATE INDEX [IX_ROUTE_NAME_RESERVATION_KeyHash] ON [ROUTE_NAME_RESERVATION] ([KeyHash]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228181924_Rut02Routes'
)
BEGIN
    CREATE INDEX [IX_ROUTE_NAME_RESERVATION_RouteId] ON [ROUTE_NAME_RESERVATION] ([RouteId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228181924_Rut02Routes'
)
BEGIN
    CREATE INDEX [IX_ROUTE_VERSION_CreatedByUserId] ON [ROUTE_VERSION] ([CreatedByUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228181924_Rut02Routes'
)
BEGIN
    CREATE INDEX [IX_ROUTE_VERSION_RouteId_BasedOnVersionId] ON [ROUTE_VERSION] ([RouteId], [BasedOnVersionId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228181924_Rut02Routes'
)
BEGIN
    CREATE UNIQUE INDEX [IX_ROUTE_VERSION_RouteId_VersionNumber] ON [ROUTE_VERSION] ([RouteId], [VersionNumber]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228181924_Rut02Routes'
)
BEGIN
    CREATE INDEX [IX_ROUTE_VERSION_ACTIVITY_ActivityId] ON [ROUTE_VERSION_ACTIVITY] ([ActivityId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228181924_Rut02Routes'
)
BEGIN
    CREATE UNIQUE INDEX [IX_ROUTE_VERSION_ACTIVITY_RouteVersionId_Position] ON [ROUTE_VERSION_ACTIVITY] ([RouteVersionId], [Position]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228181924_Rut02Routes'
)
BEGIN
    CREATE INDEX [IX_ROUTE_VERSION_REQUIREMENT_ActivityTypeId] ON [ROUTE_VERSION_REQUIREMENT] ([ActivityTypeId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228181924_Rut02Routes'
)
BEGIN
    CREATE UNIQUE INDEX [IX_ROUTE_VERSION_REQUIREMENT_RouteVersionId_Position] ON [ROUTE_VERSION_REQUIREMENT] ([RouteVersionId], [Position]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228181924_Rut02Routes'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261228181924_Rut02Routes', N'10.0.16');
END;

COMMIT;
GO

