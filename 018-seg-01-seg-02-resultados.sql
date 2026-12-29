BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261229191235_Seg01Seg02ActivityResults'
)
BEGIN
    CREATE TABLE [ACTIVITY_RESULT] (
        [Id] uniqueidentifier NOT NULL,
        [AssignmentId] uniqueidentifier NOT NULL,
        [Version] uniqueidentifier NOT NULL,
        [Values] nvarchar(max) NOT NULL,
        [CriterionState] nvarchar(16) NOT NULL,
        [IsComplete] bit NOT NULL,
        CONSTRAINT [PK_ACTIVITY_RESULT] PRIMARY KEY ([Id]),
        CONSTRAINT [CK_ACTIVITY_RESULT_CriterionState] CHECK ([CriterionState] IN ('pending', 'in_progress', 'failed', 'passed')),
        CONSTRAINT [CK_ACTIVITY_RESULT_Values_Json] CHECK (ISJSON([Values]) = 1),
        CONSTRAINT [FK_ACTIVITY_RESULT_ACTIVITY_ASSIGNMENT_AssignmentId] FOREIGN KEY ([AssignmentId]) REFERENCES [ACTIVITY_ASSIGNMENT] ([Id]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261229191235_Seg01Seg02ActivityResults'
)
BEGIN
    CREATE TABLE [ACTIVITY_RESULT_REVISION] (
        [Id] uniqueidentifier NOT NULL,
        [ResultId] uniqueidentifier NOT NULL,
        [ActorId] uniqueidentifier NOT NULL,
        [CreatedAtUtc] datetimeoffset NOT NULL,
        [Values] nvarchar(max) NOT NULL,
        CONSTRAINT [PK_ACTIVITY_RESULT_REVISION] PRIMARY KEY ([Id]),
        CONSTRAINT [CK_ACTIVITY_RESULT_REVISION_Values_Json] CHECK (ISJSON([Values]) = 1),
        CONSTRAINT [FK_ACTIVITY_RESULT_REVISION_ACTIVITY_RESULT_ResultId] FOREIGN KEY ([ResultId]) REFERENCES [ACTIVITY_RESULT] ([Id]) ON DELETE NO ACTION,
        CONSTRAINT [FK_ACTIVITY_RESULT_REVISION_APP_USER_ActorId] FOREIGN KEY ([ActorId]) REFERENCES [APP_USER] ([Id]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261229191235_Seg01Seg02ActivityResults'
)
BEGIN
    CREATE UNIQUE INDEX [IX_ACTIVITY_RESULT_AssignmentId] ON [ACTIVITY_RESULT] ([AssignmentId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261229191235_Seg01Seg02ActivityResults'
)
BEGIN
    CREATE INDEX [IX_ACTIVITY_RESULT_REVISION_ActorId] ON [ACTIVITY_RESULT_REVISION] ([ActorId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261229191235_Seg01Seg02ActivityResults'
)
BEGIN
    CREATE INDEX [IX_ACTIVITY_RESULT_REVISION_ResultId_CreatedAtUtc_Id] ON [ACTIVITY_RESULT_REVISION] ([ResultId], [CreatedAtUtc], [Id]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261229191235_Seg01Seg02ActivityResults'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261229191235_Seg01Seg02ActivityResults', N'10.0.16');
END;

COMMIT;
GO

