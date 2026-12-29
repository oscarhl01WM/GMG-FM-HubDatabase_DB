BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228224436_Rut03AssignmentPersistence'
)
BEGIN
    ALTER TABLE [ROUTE_VERSION_REQUIREMENT] ADD CONSTRAINT [AK_ROUTE_VERSION_REQUIREMENT_Id_RouteVersionId_ActivityTypeId] UNIQUE ([Id], [RouteVersionId], [ActivityTypeId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228224436_Rut03AssignmentPersistence'
)
BEGIN
    ALTER TABLE [ROUTE_VERSION_ACTIVITY] ADD CONSTRAINT [AK_ROUTE_VERSION_ACTIVITY_Id_RouteVersionId_ActivityId] UNIQUE ([Id], [RouteVersionId], [ActivityId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228224436_Rut03AssignmentPersistence'
)
BEGIN
    ALTER TABLE [CATALOG_ACTIVITY] ADD CONSTRAINT [AK_CATALOG_ACTIVITY_Id_TypeId] UNIQUE ([Id], [TypeId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228224436_Rut03AssignmentPersistence'
)
BEGIN
    CREATE TABLE [ACTIVITY_ASSIGNMENT] (
        [Id] uniqueidentifier NOT NULL,
        [StudentId] uniqueidentifier NOT NULL,
        [ActivityId] uniqueidentifier NOT NULL,
        [TypeId] uniqueidentifier NOT NULL,
        [Status] int NOT NULL,
        [AssignedByUserId] uniqueidentifier NOT NULL,
        [AssignedAtUtc] datetimeoffset NOT NULL,
        [CriterionSnapshot] nvarchar(max) NOT NULL,
        [TemplateSnapshot] nvarchar(max) NOT NULL,
        CONSTRAINT [PK_ACTIVITY_ASSIGNMENT] PRIMARY KEY ([Id]),
        CONSTRAINT [AK_ACTIVITY_ASSIGNMENT_Id_StudentId_ActivityId_TypeId] UNIQUE ([Id], [StudentId], [ActivityId], [TypeId]),
        CONSTRAINT [CK_ACTIVITY_ASSIGNMENT_Criterion_Json] CHECK (ISJSON([CriterionSnapshot]) = 1),
        CONSTRAINT [CK_ACTIVITY_ASSIGNMENT_Status] CHECK ([Status] IN (0, 1)),
        CONSTRAINT [CK_ACTIVITY_ASSIGNMENT_Template_Json] CHECK (ISJSON([TemplateSnapshot]) = 1),
        CONSTRAINT [FK_ACTIVITY_ASSIGNMENT_APP_USER_AssignedByUserId] FOREIGN KEY ([AssignedByUserId]) REFERENCES [APP_USER] ([Id]) ON DELETE NO ACTION,
        CONSTRAINT [FK_ACTIVITY_ASSIGNMENT_CATALOG_ACTIVITY_ActivityId_TypeId] FOREIGN KEY ([ActivityId], [TypeId]) REFERENCES [CATALOG_ACTIVITY] ([Id], [TypeId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_ACTIVITY_ASSIGNMENT_STUDENT_StudentId] FOREIGN KEY ([StudentId]) REFERENCES [STUDENT] ([Id]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228224436_Rut03AssignmentPersistence'
)
BEGIN
    CREATE TABLE [ROUTE_ASSIGNMENT] (
        [Id] uniqueidentifier NOT NULL,
        [StudentId] uniqueidentifier NOT NULL,
        [RouteVersionId] uniqueidentifier NOT NULL,
        [Status] int NOT NULL,
        [CreatedByUserId] uniqueidentifier NOT NULL,
        [CreatedAtUtc] datetimeoffset NOT NULL,
        [Version] rowversion NOT NULL,
        CONSTRAINT [PK_ROUTE_ASSIGNMENT] PRIMARY KEY ([Id]),
        CONSTRAINT [AK_ROUTE_ASSIGNMENT_Id_StudentId_RouteVersionId] UNIQUE ([Id], [StudentId], [RouteVersionId]),
        CONSTRAINT [CK_ROUTE_ASSIGNMENT_Status] CHECK ([Status] IN (0, 1)),
        CONSTRAINT [FK_ROUTE_ASSIGNMENT_APP_USER_CreatedByUserId] FOREIGN KEY ([CreatedByUserId]) REFERENCES [APP_USER] ([Id]) ON DELETE NO ACTION,
        CONSTRAINT [FK_ROUTE_ASSIGNMENT_ROUTE_VERSION_RouteVersionId] FOREIGN KEY ([RouteVersionId]) REFERENCES [ROUTE_VERSION] ([Id]) ON DELETE NO ACTION,
        CONSTRAINT [FK_ROUTE_ASSIGNMENT_STUDENT_StudentId] FOREIGN KEY ([StudentId]) REFERENCES [STUDENT] ([Id]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228224436_Rut03AssignmentPersistence'
)
BEGIN
    CREATE TABLE [ROUTE_ACTIVITY_EXCLUSION] (
        [RouteAssignmentId] uniqueidentifier NOT NULL,
        [ActivityId] uniqueidentifier NOT NULL,
        [ActorId] uniqueidentifier NOT NULL,
        [CreatedAtUtc] datetimeoffset NOT NULL,
        CONSTRAINT [PK_ROUTE_ACTIVITY_EXCLUSION] PRIMARY KEY ([RouteAssignmentId], [ActivityId]),
        CONSTRAINT [FK_ROUTE_ACTIVITY_EXCLUSION_APP_USER_ActorId] FOREIGN KEY ([ActorId]) REFERENCES [APP_USER] ([Id]) ON DELETE NO ACTION,
        CONSTRAINT [FK_ROUTE_ACTIVITY_EXCLUSION_CATALOG_ACTIVITY_ActivityId] FOREIGN KEY ([ActivityId]) REFERENCES [CATALOG_ACTIVITY] ([Id]) ON DELETE NO ACTION,
        CONSTRAINT [FK_ROUTE_ACTIVITY_EXCLUSION_ROUTE_ASSIGNMENT_RouteAssignmentId] FOREIGN KEY ([RouteAssignmentId]) REFERENCES [ROUTE_ASSIGNMENT] ([Id]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228224436_Rut03AssignmentPersistence'
)
BEGIN
    CREATE TABLE [ROUTE_UNIT_LINK] (
        [Id] uniqueidentifier NOT NULL,
        [RouteAssignmentId] uniqueidentifier NOT NULL,
        [StudentId] uniqueidentifier NOT NULL,
        [RouteVersionId] uniqueidentifier NOT NULL,
        [ActivityAssignmentId] uniqueidentifier NOT NULL,
        [ActivityId] uniqueidentifier NOT NULL,
        [TypeId] uniqueidentifier NOT NULL,
        [ConcreteUnitId] uniqueidentifier NULL,
        [RequirementUnitId] uniqueidentifier NULL,
        CONSTRAINT [PK_ROUTE_UNIT_LINK] PRIMARY KEY ([Id]),
        CONSTRAINT [CK_ROUTE_UNIT_LINK_Unit] CHECK (([ConcreteUnitId] IS NOT NULL AND [RequirementUnitId] IS NULL) OR ([ConcreteUnitId] IS NULL AND [RequirementUnitId] IS NOT NULL)),
        CONSTRAINT [FK_ROUTE_UNIT_LINK_ACTIVITY_ASSIGNMENT_ActivityAssignmentId_StudentId_ActivityId_TypeId] FOREIGN KEY ([ActivityAssignmentId], [StudentId], [ActivityId], [TypeId]) REFERENCES [ACTIVITY_ASSIGNMENT] ([Id], [StudentId], [ActivityId], [TypeId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_ROUTE_UNIT_LINK_ROUTE_ASSIGNMENT_RouteAssignmentId_StudentId_RouteVersionId] FOREIGN KEY ([RouteAssignmentId], [StudentId], [RouteVersionId]) REFERENCES [ROUTE_ASSIGNMENT] ([Id], [StudentId], [RouteVersionId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_ROUTE_UNIT_LINK_ROUTE_VERSION_ACTIVITY_ConcreteUnitId_RouteVersionId_ActivityId] FOREIGN KEY ([ConcreteUnitId], [RouteVersionId], [ActivityId]) REFERENCES [ROUTE_VERSION_ACTIVITY] ([Id], [RouteVersionId], [ActivityId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_ROUTE_UNIT_LINK_ROUTE_VERSION_REQUIREMENT_RequirementUnitId_RouteVersionId_TypeId] FOREIGN KEY ([RequirementUnitId], [RouteVersionId], [TypeId]) REFERENCES [ROUTE_VERSION_REQUIREMENT] ([Id], [RouteVersionId], [ActivityTypeId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228224436_Rut03AssignmentPersistence'
)
BEGIN
    CREATE INDEX [IX_ACTIVITY_ASSIGNMENT_ActivityId_TypeId] ON [ACTIVITY_ASSIGNMENT] ([ActivityId], [TypeId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228224436_Rut03AssignmentPersistence'
)
BEGIN
    CREATE INDEX [IX_ACTIVITY_ASSIGNMENT_AssignedByUserId] ON [ACTIVITY_ASSIGNMENT] ([AssignedByUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228224436_Rut03AssignmentPersistence'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [UX_ACTIVITY_ASSIGNMENT_ActiveStudentActivity] ON [ACTIVITY_ASSIGNMENT] ([StudentId], [ActivityId]) WHERE [Status] = 0');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228224436_Rut03AssignmentPersistence'
)
BEGIN
    CREATE INDEX [IX_ROUTE_ACTIVITY_EXCLUSION_ActivityId] ON [ROUTE_ACTIVITY_EXCLUSION] ([ActivityId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228224436_Rut03AssignmentPersistence'
)
BEGIN
    CREATE INDEX [IX_ROUTE_ACTIVITY_EXCLUSION_ActorId] ON [ROUTE_ACTIVITY_EXCLUSION] ([ActorId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228224436_Rut03AssignmentPersistence'
)
BEGIN
    CREATE INDEX [IX_ROUTE_ASSIGNMENT_CreatedByUserId] ON [ROUTE_ASSIGNMENT] ([CreatedByUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228224436_Rut03AssignmentPersistence'
)
BEGIN
    CREATE INDEX [IX_ROUTE_ASSIGNMENT_RouteVersionId] ON [ROUTE_ASSIGNMENT] ([RouteVersionId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228224436_Rut03AssignmentPersistence'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [UX_ROUTE_ASSIGNMENT_ActiveStudent] ON [ROUTE_ASSIGNMENT] ([StudentId]) WHERE [Status] = 0');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228224436_Rut03AssignmentPersistence'
)
BEGIN
    CREATE INDEX [IX_ROUTE_UNIT_LINK_ActivityAssignmentId_StudentId_ActivityId_TypeId] ON [ROUTE_UNIT_LINK] ([ActivityAssignmentId], [StudentId], [ActivityId], [TypeId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228224436_Rut03AssignmentPersistence'
)
BEGIN
    CREATE INDEX [IX_ROUTE_UNIT_LINK_ConcreteUnitId_RouteVersionId_ActivityId] ON [ROUTE_UNIT_LINK] ([ConcreteUnitId], [RouteVersionId], [ActivityId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228224436_Rut03AssignmentPersistence'
)
BEGIN
    CREATE INDEX [IX_ROUTE_UNIT_LINK_RequirementUnitId_RouteVersionId_TypeId] ON [ROUTE_UNIT_LINK] ([RequirementUnitId], [RouteVersionId], [TypeId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228224436_Rut03AssignmentPersistence'
)
BEGIN
    CREATE UNIQUE INDEX [IX_ROUTE_UNIT_LINK_RouteAssignmentId_ActivityAssignmentId] ON [ROUTE_UNIT_LINK] ([RouteAssignmentId], [ActivityAssignmentId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228224436_Rut03AssignmentPersistence'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [IX_ROUTE_UNIT_LINK_RouteAssignmentId_ConcreteUnitId] ON [ROUTE_UNIT_LINK] ([RouteAssignmentId], [ConcreteUnitId]) WHERE [ConcreteUnitId] IS NOT NULL');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228224436_Rut03AssignmentPersistence'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [IX_ROUTE_UNIT_LINK_RouteAssignmentId_RequirementUnitId] ON [ROUTE_UNIT_LINK] ([RouteAssignmentId], [RequirementUnitId]) WHERE [RequirementUnitId] IS NOT NULL');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228224436_Rut03AssignmentPersistence'
)
BEGIN
    CREATE INDEX [IX_ROUTE_UNIT_LINK_RouteAssignmentId_StudentId_RouteVersionId] ON [ROUTE_UNIT_LINK] ([RouteAssignmentId], [StudentId], [RouteVersionId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228224436_Rut03AssignmentPersistence'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261228224436_Rut03AssignmentPersistence', N'10.0.16');
END;

COMMIT;
GO

