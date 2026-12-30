using System;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Hub.Migrations.Migraciones
{
    /// <inheritdoc />
    public partial class Seg04ActivitySend : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.CreateTable(
                name: "ACTIVITY_SEND_REQUEST",
                columns: table => new
                {
                    OperationId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    AssignmentId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    StudentId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    ActorId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    BusinessCrmId = table.Column<string>(type: "nvarchar(450)", maxLength: 450, nullable: false),
                    ResultVersion = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    FrozenFields = table.Column<string>(type: "nvarchar(max)", nullable: false),
                    RequestFingerprint = table.Column<byte[]>(type: "varbinary(32)", maxLength: 32, nullable: false),
                    State = table.Column<string>(type: "nvarchar(24)", maxLength: 24, nullable: false),
                    FailureCode = table.Column<string>(type: "nvarchar(64)", maxLength: 64, nullable: true),
                    AcceptedAtUtc = table.Column<DateTimeOffset>(type: "datetimeoffset", nullable: false),
                    UpdatedAtUtc = table.Column<DateTimeOffset>(type: "datetimeoffset", nullable: false),
                    Version = table.Column<byte[]>(type: "rowversion", rowVersion: true, nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_ACTIVITY_SEND_REQUEST", x => x.OperationId);
                    table.CheckConstraint("CK_ACTIVITY_SEND_REQUEST_Fields_Json", "ISJSON([FrozenFields]) = 1");
                    table.CheckConstraint("CK_ACTIVITY_SEND_REQUEST_Fingerprint", "DATALENGTH([RequestFingerprint]) = 32");
                    table.CheckConstraint("CK_ACTIVITY_SEND_REQUEST_State", "[State] IN ('queued','dispatching','confirmed','already_present','failed_not_applied','unknown','cancelled')");
                    table.ForeignKey(
                        name: "FK_ACTIVITY_SEND_REQUEST_ACTIVITY_ASSIGNMENT_AssignmentId",
                        column: x => x.AssignmentId,
                        principalTable: "ACTIVITY_ASSIGNMENT",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Restrict);
                    table.ForeignKey(
                        name: "FK_ACTIVITY_SEND_REQUEST_APP_USER_ActorId",
                        column: x => x.ActorId,
                        principalTable: "APP_USER",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Restrict);
                    table.ForeignKey(
                        name: "FK_ACTIVITY_SEND_REQUEST_STUDENT_StudentId",
                        column: x => x.StudentId,
                        principalTable: "STUDENT",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Restrict);
                });

            migrationBuilder.CreateTable(
                name: "ACTIVITY_SEND_ASSIGNMENT_BARRIER",
                columns: table => new
                {
                    AssignmentId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    OperationId = table.Column<Guid>(type: "uniqueidentifier", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_ACTIVITY_SEND_ASSIGNMENT_BARRIER", x => x.AssignmentId);
                    table.ForeignKey(
                        name: "FK_ACTIVITY_SEND_ASSIGNMENT_BARRIER_ACTIVITY_SEND_REQUEST_OperationId",
                        column: x => x.OperationId,
                        principalTable: "ACTIVITY_SEND_REQUEST",
                        principalColumn: "OperationId",
                        onDelete: ReferentialAction.Restrict);
                });

            migrationBuilder.CreateTable(
                name: "ACTIVITY_SEND_EVIDENCE",
                columns: table => new
                {
                    OperationId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    AssignmentId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    ResultVersion = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    Kind = table.Column<string>(type: "nvarchar(24)", maxLength: 24, nullable: false),
                    FieldIdsJson = table.Column<string>(type: "nvarchar(max)", nullable: false),
                    RecordedAtUtc = table.Column<DateTimeOffset>(type: "datetimeoffset", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_ACTIVITY_SEND_EVIDENCE", x => x.OperationId);
                    table.CheckConstraint("CK_ACTIVITY_SEND_EVIDENCE_Fields_Json", "ISJSON([FieldIdsJson]) = 1");
                    table.CheckConstraint("CK_ACTIVITY_SEND_EVIDENCE_Kind", "[Kind] IN ('confirmed','already_present')");
                    table.ForeignKey(
                        name: "FK_ACTIVITY_SEND_EVIDENCE_ACTIVITY_SEND_REQUEST_OperationId",
                        column: x => x.OperationId,
                        principalTable: "ACTIVITY_SEND_REQUEST",
                        principalColumn: "OperationId",
                        onDelete: ReferentialAction.Restrict);
                });

            migrationBuilder.CreateTable(
                name: "ACTIVITY_SEND_RESOURCE_BARRIER",
                columns: table => new
                {
                    ResourceKey = table.Column<byte[]>(type: "varbinary(32)", maxLength: 32, nullable: false),
                    OperationId = table.Column<Guid>(type: "uniqueidentifier", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_ACTIVITY_SEND_RESOURCE_BARRIER", x => x.ResourceKey);
                    table.CheckConstraint("CK_ACTIVITY_SEND_RESOURCE_BARRIER_Key", "DATALENGTH([ResourceKey]) = 32");
                    table.ForeignKey(
                        name: "FK_ACTIVITY_SEND_RESOURCE_BARRIER_ACTIVITY_SEND_REQUEST_OperationId",
                        column: x => x.OperationId,
                        principalTable: "ACTIVITY_SEND_REQUEST",
                        principalColumn: "OperationId",
                        onDelete: ReferentialAction.Restrict);
                });

            migrationBuilder.CreateIndex(
                name: "IX_ACTIVITY_SEND_ASSIGNMENT_BARRIER_OperationId",
                table: "ACTIVITY_SEND_ASSIGNMENT_BARRIER",
                column: "OperationId",
                unique: true);

            migrationBuilder.CreateIndex(
                name: "IX_ACTIVITY_SEND_EVIDENCE_AssignmentId_RecordedAtUtc",
                table: "ACTIVITY_SEND_EVIDENCE",
                columns: new[] { "AssignmentId", "RecordedAtUtc" });

            migrationBuilder.CreateIndex(
                name: "IX_ACTIVITY_SEND_REQUEST_ActorId",
                table: "ACTIVITY_SEND_REQUEST",
                column: "ActorId");

            migrationBuilder.CreateIndex(
                name: "IX_ACTIVITY_SEND_REQUEST_AssignmentId_AcceptedAtUtc",
                table: "ACTIVITY_SEND_REQUEST",
                columns: new[] { "AssignmentId", "AcceptedAtUtc" });

            migrationBuilder.CreateIndex(
                name: "IX_ACTIVITY_SEND_REQUEST_StudentId",
                table: "ACTIVITY_SEND_REQUEST",
                column: "StudentId");

            migrationBuilder.CreateIndex(
                name: "IX_ACTIVITY_SEND_RESOURCE_BARRIER_OperationId",
                table: "ACTIVITY_SEND_RESOURCE_BARRIER",
                column: "OperationId");
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropTable(
                name: "ACTIVITY_SEND_ASSIGNMENT_BARRIER");

            migrationBuilder.DropTable(
                name: "ACTIVITY_SEND_EVIDENCE");

            migrationBuilder.DropTable(
                name: "ACTIVITY_SEND_RESOURCE_BARRIER");

            migrationBuilder.DropTable(
                name: "ACTIVITY_SEND_REQUEST");
        }
    }
}
