BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261229164928_Rut05ActivityRetirement'
)
BEGIN
    CREATE TABLE [ACTIVITY_RETIREMENT_RECORD] (
        [Id] uniqueidentifier NOT NULL,
        [ActorId] uniqueidentifier NOT NULL,
        [StudentId] uniqueidentifier NOT NULL,
        [AssignmentId] uniqueidentifier NOT NULL,
        [ActivityId] uniqueidentifier NOT NULL,
        [SecurityEventId] uniqueidentifier NOT NULL,
        [KeyHash] varbinary(32) NOT NULL,
        [IdempotencyKey] nvarchar(200) NOT NULL,
        [Reason] nvarchar(1000) NULL,
        [RouteAssignmentId] uniqueidentifier NULL,
        [RouteVersionId] uniqueidentifier NULL,
        [ConcreteUnitId] uniqueidentifier NULL,
        [RequirementUnitId] uniqueidentifier NULL,
        CONSTRAINT [PK_ACTIVITY_RETIREMENT_RECORD] PRIMARY KEY ([Id]),
        CONSTRAINT [CK_ACTIVITY_RETIREMENT_RECORD_Unit] CHECK (([ConcreteUnitId] IS NULL AND [RequirementUnitId] IS NULL AND [RouteAssignmentId] IS NULL AND [RouteVersionId] IS NULL) OR ([RouteAssignmentId] IS NOT NULL AND [RouteVersionId] IS NOT NULL AND (([ConcreteUnitId] IS NOT NULL AND [RequirementUnitId] IS NULL) OR ([ConcreteUnitId] IS NULL AND [RequirementUnitId] IS NOT NULL)))),
        CONSTRAINT [FK_ACTIVITY_RETIREMENT_RECORD_ACTIVITY_ASSIGNMENT_AssignmentId] FOREIGN KEY ([AssignmentId]) REFERENCES [ACTIVITY_ASSIGNMENT] ([Id]) ON DELETE NO ACTION,
        CONSTRAINT [FK_ACTIVITY_RETIREMENT_RECORD_APP_USER_ActorId] FOREIGN KEY ([ActorId]) REFERENCES [APP_USER] ([Id]) ON DELETE NO ACTION,
        CONSTRAINT [FK_ACTIVITY_RETIREMENT_RECORD_SECURITY_EVENT_SecurityEventId] FOREIGN KEY ([SecurityEventId]) REFERENCES [SECURITY_EVENT] ([Id]) ON DELETE NO ACTION,
        CONSTRAINT [FK_ACTIVITY_RETIREMENT_RECORD_STUDENT_StudentId] FOREIGN KEY ([StudentId]) REFERENCES [STUDENT] ([Id]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261229164928_Rut05ActivityRetirement'
)
BEGIN
    CREATE INDEX [IX_ACTIVITY_RETIREMENT_RECORD_ActorId_KeyHash] ON [ACTIVITY_RETIREMENT_RECORD] ([ActorId], [KeyHash]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261229164928_Rut05ActivityRetirement'
)
BEGIN
    CREATE INDEX [IX_ACTIVITY_RETIREMENT_RECORD_AssignmentId] ON [ACTIVITY_RETIREMENT_RECORD] ([AssignmentId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261229164928_Rut05ActivityRetirement'
)
BEGIN
    CREATE UNIQUE INDEX [IX_ACTIVITY_RETIREMENT_RECORD_SecurityEventId] ON [ACTIVITY_RETIREMENT_RECORD] ([SecurityEventId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261229164928_Rut05ActivityRetirement'
)
BEGIN
    CREATE INDEX [IX_ACTIVITY_RETIREMENT_RECORD_StudentId] ON [ACTIVITY_RETIREMENT_RECORD] ([StudentId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261229164928_Rut05ActivityRetirement'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261229164928_Rut05ActivityRetirement', N'10.0.16');
END;

COMMIT;
GO

