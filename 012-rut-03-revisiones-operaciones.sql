BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228225825_Rut03DurableWorkflow'
)
BEGIN
    CREATE TABLE [ROUTE_ASSIGNMENT_PREVIEW] (
        [Id] uniqueidentifier NOT NULL,
        [ActorId] uniqueidentifier NOT NULL,
        [RouteVersionId] uniqueidentifier NOT NULL,
        [CreatedAtUtc] datetimeoffset NOT NULL,
        [IsInvalidated] bit NOT NULL,
        CONSTRAINT [PK_ROUTE_ASSIGNMENT_PREVIEW] PRIMARY KEY ([Id]),
        CONSTRAINT [AK_ROUTE_ASSIGNMENT_PREVIEW_Id_ActorId] UNIQUE ([Id], [ActorId]),
        CONSTRAINT [FK_ROUTE_ASSIGNMENT_PREVIEW_APP_USER_ActorId] FOREIGN KEY ([ActorId]) REFERENCES [APP_USER] ([Id]) ON DELETE NO ACTION,
        CONSTRAINT [FK_ROUTE_ASSIGNMENT_PREVIEW_ROUTE_VERSION_RouteVersionId] FOREIGN KEY ([RouteVersionId]) REFERENCES [ROUTE_VERSION] ([Id]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228225825_Rut03DurableWorkflow'
)
BEGIN
    CREATE TABLE [ROUTE_ASSIGNMENT_OPERATION] (
        [Id] uniqueidentifier NOT NULL,
        [PreviewId] uniqueidentifier NOT NULL,
        [ActorId] uniqueidentifier NOT NULL,
        [KeyHash] binary(32) NOT NULL,
        [IdempotencyKey] nvarchar(max) NOT NULL,
        [RequestFingerprint] nvarchar(max) NOT NULL,
        [Status] int NOT NULL,
        CONSTRAINT [PK_ROUTE_ASSIGNMENT_OPERATION] PRIMARY KEY ([Id]),
        CONSTRAINT [AK_ROUTE_ASSIGNMENT_OPERATION_Id_PreviewId] UNIQUE ([Id], [PreviewId]),
        CONSTRAINT [CK_ROUTE_ASSIGNMENT_OPERATION_Status] CHECK ([Status] IN (0, 1)),
        CONSTRAINT [FK_ROUTE_ASSIGNMENT_OPERATION_ROUTE_ASSIGNMENT_PREVIEW_PreviewId_ActorId] FOREIGN KEY ([PreviewId], [ActorId]) REFERENCES [ROUTE_ASSIGNMENT_PREVIEW] ([Id], [ActorId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228225825_Rut03DurableWorkflow'
)
BEGIN
    CREATE TABLE [ROUTE_ASSIGNMENT_PREVIEW_BUSINESS] (
        [PreviewId] uniqueidentifier NOT NULL,
        [StudentId] uniqueidentifier NOT NULL,
        [DraftJson] nvarchar(max) NOT NULL,
        CONSTRAINT [PK_ROUTE_ASSIGNMENT_PREVIEW_BUSINESS] PRIMARY KEY ([PreviewId], [StudentId]),
        CONSTRAINT [CK_ROUTE_PREVIEW_BUSINESS_Json] CHECK (ISJSON([DraftJson]) = 1),
        CONSTRAINT [FK_ROUTE_ASSIGNMENT_PREVIEW_BUSINESS_ROUTE_ASSIGNMENT_PREVIEW_PreviewId] FOREIGN KEY ([PreviewId]) REFERENCES [ROUTE_ASSIGNMENT_PREVIEW] ([Id]) ON DELETE NO ACTION,
        CONSTRAINT [FK_ROUTE_ASSIGNMENT_PREVIEW_BUSINESS_STUDENT_StudentId] FOREIGN KEY ([StudentId]) REFERENCES [STUDENT] ([Id]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228225825_Rut03DurableWorkflow'
)
BEGIN
    CREATE TABLE [ROUTE_ASSIGNMENT_OPERATION_ITEM] (
        [OperationId] uniqueidentifier NOT NULL,
        [StudentId] uniqueidentifier NOT NULL,
        [PreviewId] uniqueidentifier NOT NULL,
        [Status] int NOT NULL,
        [Code] nvarchar(max) NULL,
        [Message] nvarchar(max) NULL,
        CONSTRAINT [PK_ROUTE_ASSIGNMENT_OPERATION_ITEM] PRIMARY KEY ([OperationId], [StudentId]),
        CONSTRAINT [CK_ROUTE_OPERATION_ITEM_Result] CHECK (([Status] = 0 AND [Code] IS NULL AND [Message] IS NULL) OR ([Status] <> 0 AND [Code] IS NOT NULL AND [Message] IS NOT NULL)),
        CONSTRAINT [CK_ROUTE_OPERATION_ITEM_Status] CHECK ([Status] IN (0, 1, 2, 3, 4)),
        CONSTRAINT [FK_ROUTE_ASSIGNMENT_OPERATION_ITEM_ROUTE_ASSIGNMENT_OPERATION_OperationId_PreviewId] FOREIGN KEY ([OperationId], [PreviewId]) REFERENCES [ROUTE_ASSIGNMENT_OPERATION] ([Id], [PreviewId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_ROUTE_ASSIGNMENT_OPERATION_ITEM_ROUTE_ASSIGNMENT_PREVIEW_BUSINESS_PreviewId_StudentId] FOREIGN KEY ([PreviewId], [StudentId]) REFERENCES [ROUTE_ASSIGNMENT_PREVIEW_BUSINESS] ([PreviewId], [StudentId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228225825_Rut03DurableWorkflow'
)
BEGIN
    CREATE INDEX [IX_ROUTE_ASSIGNMENT_OPERATION_PreviewId_ActorId] ON [ROUTE_ASSIGNMENT_OPERATION] ([PreviewId], [ActorId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228225825_Rut03DurableWorkflow'
)
BEGIN
    CREATE INDEX [IX_ROUTE_OPERATION_Actor_KeyHash] ON [ROUTE_ASSIGNMENT_OPERATION] ([ActorId], [KeyHash]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228225825_Rut03DurableWorkflow'
)
BEGIN
    CREATE INDEX [IX_ROUTE_ASSIGNMENT_OPERATION_ITEM_OperationId_PreviewId] ON [ROUTE_ASSIGNMENT_OPERATION_ITEM] ([OperationId], [PreviewId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228225825_Rut03DurableWorkflow'
)
BEGIN
    CREATE INDEX [IX_ROUTE_ASSIGNMENT_OPERATION_ITEM_PreviewId_StudentId] ON [ROUTE_ASSIGNMENT_OPERATION_ITEM] ([PreviewId], [StudentId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228225825_Rut03DurableWorkflow'
)
BEGIN
    CREATE INDEX [IX_ROUTE_ASSIGNMENT_PREVIEW_ActorId] ON [ROUTE_ASSIGNMENT_PREVIEW] ([ActorId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228225825_Rut03DurableWorkflow'
)
BEGIN
    CREATE INDEX [IX_ROUTE_ASSIGNMENT_PREVIEW_RouteVersionId] ON [ROUTE_ASSIGNMENT_PREVIEW] ([RouteVersionId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228225825_Rut03DurableWorkflow'
)
BEGIN
    CREATE INDEX [IX_ROUTE_ASSIGNMENT_PREVIEW_BUSINESS_StudentId] ON [ROUTE_ASSIGNMENT_PREVIEW_BUSINESS] ([StudentId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261228225825_Rut03DurableWorkflow'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261228225825_Rut03DurableWorkflow', N'10.0.16');
END;

COMMIT;
GO

