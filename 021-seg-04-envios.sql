BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261230034523_Seg04ActivitySend'
)
BEGIN
    CREATE TABLE [ACTIVITY_SEND_REQUEST] (
        [OperationId] uniqueidentifier NOT NULL,
        [AssignmentId] uniqueidentifier NOT NULL,
        [StudentId] uniqueidentifier NOT NULL,
        [ActorId] uniqueidentifier NOT NULL,
        [BusinessCrmId] nvarchar(450) NOT NULL,
        [ResultVersion] uniqueidentifier NOT NULL,
        [FrozenFields] nvarchar(max) NOT NULL,
        [RequestFingerprint] varbinary(32) NOT NULL,
        [State] nvarchar(24) NOT NULL,
        [FailureCode] nvarchar(64) NULL,
        [AcceptedAtUtc] datetimeoffset NOT NULL,
        [UpdatedAtUtc] datetimeoffset NOT NULL,
        [Version] rowversion NOT NULL,
        CONSTRAINT [PK_ACTIVITY_SEND_REQUEST] PRIMARY KEY ([OperationId]),
        CONSTRAINT [CK_ACTIVITY_SEND_REQUEST_Fields_Json] CHECK (ISJSON([FrozenFields]) = 1),
        CONSTRAINT [CK_ACTIVITY_SEND_REQUEST_Fingerprint] CHECK (DATALENGTH([RequestFingerprint]) = 32),
        CONSTRAINT [CK_ACTIVITY_SEND_REQUEST_State] CHECK ([State] IN ('queued','dispatching','confirmed','already_present','failed_not_applied','unknown','cancelled')),
        CONSTRAINT [FK_ACTIVITY_SEND_REQUEST_ACTIVITY_ASSIGNMENT_AssignmentId] FOREIGN KEY ([AssignmentId]) REFERENCES [ACTIVITY_ASSIGNMENT] ([Id]) ON DELETE NO ACTION,
        CONSTRAINT [FK_ACTIVITY_SEND_REQUEST_APP_USER_ActorId] FOREIGN KEY ([ActorId]) REFERENCES [APP_USER] ([Id]) ON DELETE NO ACTION,
        CONSTRAINT [FK_ACTIVITY_SEND_REQUEST_STUDENT_StudentId] FOREIGN KEY ([StudentId]) REFERENCES [STUDENT] ([Id]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261230034523_Seg04ActivitySend'
)
BEGIN
    CREATE TABLE [ACTIVITY_SEND_ASSIGNMENT_BARRIER] (
        [AssignmentId] uniqueidentifier NOT NULL,
        [OperationId] uniqueidentifier NOT NULL,
        CONSTRAINT [PK_ACTIVITY_SEND_ASSIGNMENT_BARRIER] PRIMARY KEY ([AssignmentId]),
        CONSTRAINT [FK_ACTIVITY_SEND_ASSIGNMENT_BARRIER_ACTIVITY_SEND_REQUEST_OperationId] FOREIGN KEY ([OperationId]) REFERENCES [ACTIVITY_SEND_REQUEST] ([OperationId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261230034523_Seg04ActivitySend'
)
BEGIN
    CREATE TABLE [ACTIVITY_SEND_EVIDENCE] (
        [OperationId] uniqueidentifier NOT NULL,
        [AssignmentId] uniqueidentifier NOT NULL,
        [ResultVersion] uniqueidentifier NOT NULL,
        [Kind] nvarchar(24) NOT NULL,
        [FieldIdsJson] nvarchar(max) NOT NULL,
        [RecordedAtUtc] datetimeoffset NOT NULL,
        CONSTRAINT [PK_ACTIVITY_SEND_EVIDENCE] PRIMARY KEY ([OperationId]),
        CONSTRAINT [CK_ACTIVITY_SEND_EVIDENCE_Fields_Json] CHECK (ISJSON([FieldIdsJson]) = 1),
        CONSTRAINT [CK_ACTIVITY_SEND_EVIDENCE_Kind] CHECK ([Kind] IN ('confirmed','already_present')),
        CONSTRAINT [FK_ACTIVITY_SEND_EVIDENCE_ACTIVITY_SEND_REQUEST_OperationId] FOREIGN KEY ([OperationId]) REFERENCES [ACTIVITY_SEND_REQUEST] ([OperationId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261230034523_Seg04ActivitySend'
)
BEGIN
    CREATE TABLE [ACTIVITY_SEND_RESOURCE_BARRIER] (
        [ResourceKey] varbinary(32) NOT NULL,
        [OperationId] uniqueidentifier NOT NULL,
        CONSTRAINT [PK_ACTIVITY_SEND_RESOURCE_BARRIER] PRIMARY KEY ([ResourceKey]),
        CONSTRAINT [CK_ACTIVITY_SEND_RESOURCE_BARRIER_Key] CHECK (DATALENGTH([ResourceKey]) = 32),
        CONSTRAINT [FK_ACTIVITY_SEND_RESOURCE_BARRIER_ACTIVITY_SEND_REQUEST_OperationId] FOREIGN KEY ([OperationId]) REFERENCES [ACTIVITY_SEND_REQUEST] ([OperationId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261230034523_Seg04ActivitySend'
)
BEGIN
    CREATE UNIQUE INDEX [IX_ACTIVITY_SEND_ASSIGNMENT_BARRIER_OperationId] ON [ACTIVITY_SEND_ASSIGNMENT_BARRIER] ([OperationId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261230034523_Seg04ActivitySend'
)
BEGIN
    CREATE INDEX [IX_ACTIVITY_SEND_EVIDENCE_AssignmentId_RecordedAtUtc] ON [ACTIVITY_SEND_EVIDENCE] ([AssignmentId], [RecordedAtUtc]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261230034523_Seg04ActivitySend'
)
BEGIN
    CREATE INDEX [IX_ACTIVITY_SEND_REQUEST_ActorId] ON [ACTIVITY_SEND_REQUEST] ([ActorId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261230034523_Seg04ActivitySend'
)
BEGIN
    CREATE INDEX [IX_ACTIVITY_SEND_REQUEST_AssignmentId_AcceptedAtUtc] ON [ACTIVITY_SEND_REQUEST] ([AssignmentId], [AcceptedAtUtc]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261230034523_Seg04ActivitySend'
)
BEGIN
    CREATE INDEX [IX_ACTIVITY_SEND_REQUEST_StudentId] ON [ACTIVITY_SEND_REQUEST] ([StudentId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261230034523_Seg04ActivitySend'
)
BEGIN
    CREATE INDEX [IX_ACTIVITY_SEND_RESOURCE_BARRIER_OperationId] ON [ACTIVITY_SEND_RESOURCE_BARRIER] ([OperationId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261230034523_Seg04ActivitySend'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261230034523_Seg04ActivitySend', N'10.0.16');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261230034612_Seg04SendEvidenceIntegrity'
)
BEGIN
    ALTER TABLE [ACTIVITY_SEND_ASSIGNMENT_BARRIER] DROP CONSTRAINT [FK_ACTIVITY_SEND_ASSIGNMENT_BARRIER_ACTIVITY_SEND_REQUEST_OperationId];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261230034612_Seg04SendEvidenceIntegrity'
)
BEGIN
    ALTER TABLE [ACTIVITY_SEND_EVIDENCE] DROP CONSTRAINT [FK_ACTIVITY_SEND_EVIDENCE_ACTIVITY_SEND_REQUEST_OperationId];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261230034612_Seg04SendEvidenceIntegrity'
)
BEGIN
    ALTER TABLE [ACTIVITY_SEND_REQUEST] ADD CONSTRAINT [AK_ACTIVITY_SEND_REQUEST_OperationId_AssignmentId] UNIQUE ([OperationId], [AssignmentId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261230034612_Seg04SendEvidenceIntegrity'
)
BEGIN
    ALTER TABLE [ACTIVITY_SEND_REQUEST] ADD CONSTRAINT [AK_ACTIVITY_SEND_REQUEST_OperationId_AssignmentId_ResultVersion] UNIQUE ([OperationId], [AssignmentId], [ResultVersion]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261230034612_Seg04SendEvidenceIntegrity'
)
BEGIN
    CREATE INDEX [IX_ACTIVITY_SEND_EVIDENCE_OperationId_AssignmentId_ResultVersion] ON [ACTIVITY_SEND_EVIDENCE] ([OperationId], [AssignmentId], [ResultVersion]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261230034612_Seg04SendEvidenceIntegrity'
)
BEGIN
    CREATE INDEX [IX_ACTIVITY_SEND_ASSIGNMENT_BARRIER_OperationId_AssignmentId] ON [ACTIVITY_SEND_ASSIGNMENT_BARRIER] ([OperationId], [AssignmentId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261230034612_Seg04SendEvidenceIntegrity'
)
BEGIN
    ALTER TABLE [ACTIVITY_SEND_ASSIGNMENT_BARRIER] ADD CONSTRAINT [FK_ACTIVITY_SEND_ASSIGNMENT_BARRIER_ACTIVITY_SEND_REQUEST_OperationId_AssignmentId] FOREIGN KEY ([OperationId], [AssignmentId]) REFERENCES [ACTIVITY_SEND_REQUEST] ([OperationId], [AssignmentId]) ON DELETE NO ACTION;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261230034612_Seg04SendEvidenceIntegrity'
)
BEGIN
    ALTER TABLE [ACTIVITY_SEND_EVIDENCE] ADD CONSTRAINT [FK_ACTIVITY_SEND_EVIDENCE_ACTIVITY_SEND_REQUEST_OperationId_AssignmentId_ResultVersion] FOREIGN KEY ([OperationId], [AssignmentId], [ResultVersion]) REFERENCES [ACTIVITY_SEND_REQUEST] ([OperationId], [AssignmentId], [ResultVersion]) ON DELETE NO ACTION;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261230034612_Seg04SendEvidenceIntegrity'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261230034612_Seg04SendEvidenceIntegrity', N'10.0.16');
END;

COMMIT;
GO
