BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228230425_Hub01StudentCache'
)
BEGIN
    ALTER TABLE [STUDENT] ADD [AssociationGeneration] bigint NOT NULL DEFAULT CAST(0 AS bigint);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228230425_Hub01StudentCache'
)
BEGIN
    CREATE TABLE [STUDENT_CACHE_LEASE] (
        [Resource] nvarchar(100) NOT NULL,
        [HolderId] uniqueidentifier NULL,
        [Generation] bigint NOT NULL,
        [ExpiresAtUtc] datetimeoffset NOT NULL,
        [RenewedAtUtc] datetimeoffset NOT NULL,
        CONSTRAINT [PK_STUDENT_CACHE_LEASE] PRIMARY KEY ([Resource])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228230425_Hub01StudentCache'
)
BEGIN
    CREATE TABLE [STUDENT_CACHE_REFRESH_REQUEST] (
        [Id] uniqueidentifier NOT NULL,
        [Kind] nvarchar(32) NOT NULL,
        [DeduplicationKey] nvarchar(400) COLLATE Latin1_General_100_BIN2 NOT NULL,
        [State] int NOT NULL,
        [RequestedAtUtc] datetimeoffset NOT NULL,
        [StartedAtUtc] datetimeoffset NULL,
        [FinishedAtUtc] datetimeoffset NULL,
        [NextAttemptAtUtc] datetimeoffset NULL,
        [AttemptCount] int NOT NULL,
        [OutcomeCategory] nvarchar(64) NULL,
        [ProcessedCount] int NOT NULL,
        [SucceededCount] int NOT NULL,
        [FailedCount] int NOT NULL,
        [LeaseGeneration] bigint NOT NULL,
        CONSTRAINT [PK_STUDENT_CACHE_REFRESH_REQUEST] PRIMARY KEY ([Id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228230425_Hub01StudentCache'
)
BEGIN
    CREATE TABLE [STUDENT_CACHE_SCHEDULE] (
        [Resource] nvarchar(100) NOT NULL,
        [NextScheduledAtUtc] datetimeoffset NOT NULL,
        [IntervalHours] int NOT NULL,
        CONSTRAINT [PK_STUDENT_CACHE_SCHEDULE] PRIMARY KEY ([Resource]),
        CONSTRAINT [CK_STUDENT_CACHE_SCHEDULE_IntervalHours] CHECK ([IntervalHours] > 0 AND [IntervalHours] <= 8)
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228230425_Hub01StudentCache'
)
BEGIN
    CREATE TABLE [STUDENT_CRM_CACHE] (
        [StudentId] uniqueidentifier NOT NULL,
        [AssociationGeneration] bigint NOT NULL,
        [ContactIdAtFetch] nvarchar(450) COLLATE Latin1_General_100_BIN2 NOT NULL,
        [FirstName] nvarchar(max) NULL,
        [LastName] nvarchar(max) NULL,
        [Identification] nvarchar(max) NULL,
        [Email] nvarchar(max) NULL,
        [Phone] nvarchar(max) NULL,
        [State] nvarchar(max) NULL,
        [Pipeline] nvarchar(max) NULL,
        [TechnicalSpecialty] nvarchar(max) NULL,
        [Specialty] nvarchar(max) NULL,
        [CoordinatorId] nvarchar(450) COLLATE Latin1_General_100_BIN2 NULL,
        [Archived] bit NULL,
        [DealFetchedAtUtc] datetimeoffset NULL,
        [ContactFetchedAtUtc] datetimeoffset NULL,
        [DealState] int NOT NULL,
        [ContactState] int NOT NULL,
        [DealLastFailureAtUtc] datetimeoffset NULL,
        [ContactLastFailureAtUtc] datetimeoffset NULL,
        [DealFailureCategory] nvarchar(64) NULL,
        [ContactFailureCategory] nvarchar(64) NULL,
        CONSTRAINT [PK_STUDENT_CRM_CACHE] PRIMARY KEY ([StudentId]),
        CONSTRAINT [FK_STUDENT_CRM_CACHE_STUDENT_StudentId] FOREIGN KEY ([StudentId]) REFERENCES [STUDENT] ([Id]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228230425_Hub01StudentCache'
)
BEGIN
    CREATE TABLE [STUDENT_CRM_OWNER_CACHE] (
        [OwnerId] nvarchar(450) COLLATE Latin1_General_100_BIN2 NOT NULL,
        [Name] nvarchar(max) NULL,
        [Email] nvarchar(320) COLLATE Latin1_General_100_CI_AS_SC NULL,
        [Active] bit NULL,
        [FetchedAtUtc] datetimeoffset NULL,
        [LastFailureAtUtc] datetimeoffset NULL,
        [FailureCategory] nvarchar(64) NULL,
        [State] int NOT NULL,
        CONSTRAINT [PK_STUDENT_CRM_OWNER_CACHE] PRIMARY KEY ([OwnerId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228230425_Hub01StudentCache'
)
BEGIN
    CREATE TABLE [STUDENT_CRM_OWNER_LOOKUP] (
        [AccountId] uniqueidentifier NOT NULL,
        [LookupGeneration] bigint NOT NULL,
        [Outcome] int NOT NULL,
        [OwnerId] nvarchar(450) COLLATE Latin1_General_100_BIN2 NULL,
        [LookupAtUtc] datetimeoffset NULL,
        [LastFailureAtUtc] datetimeoffset NULL,
        [FailureCategory] nvarchar(64) NULL,
        [NextRetryAtUtc] datetimeoffset NULL,
        CONSTRAINT [PK_STUDENT_CRM_OWNER_LOOKUP] PRIMARY KEY ([AccountId]),
        CONSTRAINT [FK_STUDENT_CRM_OWNER_LOOKUP_APP_USER_AccountId] FOREIGN KEY ([AccountId]) REFERENCES [APP_USER] ([Id]) ON DELETE NO ACTION,
        CONSTRAINT [FK_STUDENT_CRM_OWNER_LOOKUP_STUDENT_CRM_OWNER_CACHE_OwnerId] FOREIGN KEY ([OwnerId]) REFERENCES [STUDENT_CRM_OWNER_CACHE] ([OwnerId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228230425_Hub01StudentCache'
)
BEGIN
    CREATE INDEX [IX_STUDENT_CACHE_REFRESH_REQUEST_State_NextAttemptAtUtc] ON [STUDENT_CACHE_REFRESH_REQUEST] ([State], [NextAttemptAtUtc]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228230425_Hub01StudentCache'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [UX_STUDENT_CACHE_ACTIVE_REQUEST] ON [STUDENT_CACHE_REFRESH_REQUEST] ([Kind], [DeduplicationKey]) WHERE [State] < 2');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228230425_Hub01StudentCache'
)
BEGIN
    CREATE INDEX [IX_STUDENT_CRM_CACHE_CoordinatorId] ON [STUDENT_CRM_CACHE] ([CoordinatorId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228230425_Hub01StudentCache'
)
BEGIN
    CREATE INDEX [IX_STUDENT_CRM_OWNER_CACHE_Email] ON [STUDENT_CRM_OWNER_CACHE] ([Email]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228230425_Hub01StudentCache'
)
BEGIN
    CREATE INDEX [IX_STUDENT_CRM_OWNER_LOOKUP_OwnerId] ON [STUDENT_CRM_OWNER_LOOKUP] ([OwnerId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228230425_Hub01StudentCache'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261228230425_Hub01StudentCache', N'10.0.16');
END;

COMMIT;
GO

