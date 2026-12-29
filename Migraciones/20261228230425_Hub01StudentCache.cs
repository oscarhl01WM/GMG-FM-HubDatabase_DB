using System;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Hub.Migrations.Migraciones
{
    /// <inheritdoc />
    public partial class Hub01StudentCache : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.AddColumn<long>(
                name: "AssociationGeneration",
                table: "STUDENT",
                type: "bigint",
                nullable: false,
                defaultValue: 0L);

            migrationBuilder.CreateTable(
                name: "STUDENT_CACHE_LEASE",
                columns: table => new
                {
                    Resource = table.Column<string>(type: "nvarchar(100)", maxLength: 100, nullable: false),
                    HolderId = table.Column<Guid>(type: "uniqueidentifier", nullable: true),
                    Generation = table.Column<long>(type: "bigint", nullable: false),
                    ExpiresAtUtc = table.Column<DateTimeOffset>(type: "datetimeoffset", nullable: false),
                    RenewedAtUtc = table.Column<DateTimeOffset>(type: "datetimeoffset", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_STUDENT_CACHE_LEASE", x => x.Resource);
                });

            migrationBuilder.CreateTable(
                name: "STUDENT_CACHE_REFRESH_REQUEST",
                columns: table => new
                {
                    Id = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    Kind = table.Column<string>(type: "nvarchar(32)", maxLength: 32, nullable: false),
                    DeduplicationKey = table.Column<string>(type: "nvarchar(400)", maxLength: 400, nullable: false, collation: "Latin1_General_100_BIN2"),
                    State = table.Column<int>(type: "int", nullable: false),
                    RequestedAtUtc = table.Column<DateTimeOffset>(type: "datetimeoffset", nullable: false),
                    StartedAtUtc = table.Column<DateTimeOffset>(type: "datetimeoffset", nullable: true),
                    FinishedAtUtc = table.Column<DateTimeOffset>(type: "datetimeoffset", nullable: true),
                    NextAttemptAtUtc = table.Column<DateTimeOffset>(type: "datetimeoffset", nullable: true),
                    AttemptCount = table.Column<int>(type: "int", nullable: false),
                    OutcomeCategory = table.Column<string>(type: "nvarchar(64)", maxLength: 64, nullable: true),
                    ProcessedCount = table.Column<int>(type: "int", nullable: false),
                    SucceededCount = table.Column<int>(type: "int", nullable: false),
                    FailedCount = table.Column<int>(type: "int", nullable: false),
                    LeaseGeneration = table.Column<long>(type: "bigint", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_STUDENT_CACHE_REFRESH_REQUEST", x => x.Id);
                });

            migrationBuilder.CreateTable(
                name: "STUDENT_CACHE_SCHEDULE",
                columns: table => new
                {
                    Resource = table.Column<string>(type: "nvarchar(100)", maxLength: 100, nullable: false),
                    NextScheduledAtUtc = table.Column<DateTimeOffset>(type: "datetimeoffset", nullable: false),
                    IntervalHours = table.Column<int>(type: "int", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_STUDENT_CACHE_SCHEDULE", x => x.Resource);
                    table.CheckConstraint("CK_STUDENT_CACHE_SCHEDULE_IntervalHours", "[IntervalHours] > 0 AND [IntervalHours] <= 8");
                });

            migrationBuilder.CreateTable(
                name: "STUDENT_CRM_CACHE",
                columns: table => new
                {
                    StudentId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    AssociationGeneration = table.Column<long>(type: "bigint", nullable: false),
                    ContactIdAtFetch = table.Column<string>(type: "nvarchar(450)", maxLength: 450, nullable: false, collation: "Latin1_General_100_BIN2"),
                    FirstName = table.Column<string>(type: "nvarchar(max)", nullable: true),
                    LastName = table.Column<string>(type: "nvarchar(max)", nullable: true),
                    Identification = table.Column<string>(type: "nvarchar(max)", nullable: true),
                    Email = table.Column<string>(type: "nvarchar(max)", nullable: true),
                    Phone = table.Column<string>(type: "nvarchar(max)", nullable: true),
                    State = table.Column<string>(type: "nvarchar(max)", nullable: true),
                    Pipeline = table.Column<string>(type: "nvarchar(max)", nullable: true),
                    TechnicalSpecialty = table.Column<string>(type: "nvarchar(max)", nullable: true),
                    Specialty = table.Column<string>(type: "nvarchar(max)", nullable: true),
                    CoordinatorId = table.Column<string>(type: "nvarchar(450)", maxLength: 450, nullable: true, collation: "Latin1_General_100_BIN2"),
                    Archived = table.Column<bool>(type: "bit", nullable: true),
                    DealFetchedAtUtc = table.Column<DateTimeOffset>(type: "datetimeoffset", nullable: true),
                    ContactFetchedAtUtc = table.Column<DateTimeOffset>(type: "datetimeoffset", nullable: true),
                    DealState = table.Column<int>(type: "int", nullable: false),
                    ContactState = table.Column<int>(type: "int", nullable: false),
                    DealLastFailureAtUtc = table.Column<DateTimeOffset>(type: "datetimeoffset", nullable: true),
                    ContactLastFailureAtUtc = table.Column<DateTimeOffset>(type: "datetimeoffset", nullable: true),
                    DealFailureCategory = table.Column<string>(type: "nvarchar(64)", maxLength: 64, nullable: true),
                    ContactFailureCategory = table.Column<string>(type: "nvarchar(64)", maxLength: 64, nullable: true)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_STUDENT_CRM_CACHE", x => x.StudentId);
                    table.ForeignKey(
                        name: "FK_STUDENT_CRM_CACHE_STUDENT_StudentId",
                        column: x => x.StudentId,
                        principalTable: "STUDENT",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Restrict);
                });

            migrationBuilder.CreateTable(
                name: "STUDENT_CRM_OWNER_CACHE",
                columns: table => new
                {
                    OwnerId = table.Column<string>(type: "nvarchar(450)", maxLength: 450, nullable: false, collation: "Latin1_General_100_BIN2"),
                    Name = table.Column<string>(type: "nvarchar(max)", nullable: true),
                    Email = table.Column<string>(type: "nvarchar(320)", maxLength: 320, nullable: true, collation: "Latin1_General_100_CI_AS_SC"),
                    Active = table.Column<bool>(type: "bit", nullable: true),
                    FetchedAtUtc = table.Column<DateTimeOffset>(type: "datetimeoffset", nullable: true),
                    LastFailureAtUtc = table.Column<DateTimeOffset>(type: "datetimeoffset", nullable: true),
                    FailureCategory = table.Column<string>(type: "nvarchar(64)", maxLength: 64, nullable: true),
                    State = table.Column<int>(type: "int", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_STUDENT_CRM_OWNER_CACHE", x => x.OwnerId);
                });

            migrationBuilder.CreateTable(
                name: "STUDENT_CRM_OWNER_LOOKUP",
                columns: table => new
                {
                    AccountId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    LookupGeneration = table.Column<long>(type: "bigint", nullable: false),
                    Outcome = table.Column<int>(type: "int", nullable: false),
                    OwnerId = table.Column<string>(type: "nvarchar(450)", maxLength: 450, nullable: true, collation: "Latin1_General_100_BIN2"),
                    LookupAtUtc = table.Column<DateTimeOffset>(type: "datetimeoffset", nullable: true),
                    LastFailureAtUtc = table.Column<DateTimeOffset>(type: "datetimeoffset", nullable: true),
                    FailureCategory = table.Column<string>(type: "nvarchar(64)", maxLength: 64, nullable: true),
                    NextRetryAtUtc = table.Column<DateTimeOffset>(type: "datetimeoffset", nullable: true)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_STUDENT_CRM_OWNER_LOOKUP", x => x.AccountId);
                    table.ForeignKey(
                        name: "FK_STUDENT_CRM_OWNER_LOOKUP_APP_USER_AccountId",
                        column: x => x.AccountId,
                        principalTable: "APP_USER",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Restrict);
                    table.ForeignKey(
                        name: "FK_STUDENT_CRM_OWNER_LOOKUP_STUDENT_CRM_OWNER_CACHE_OwnerId",
                        column: x => x.OwnerId,
                        principalTable: "STUDENT_CRM_OWNER_CACHE",
                        principalColumn: "OwnerId",
                        onDelete: ReferentialAction.Restrict);
                });

            migrationBuilder.CreateIndex(
                name: "IX_STUDENT_CACHE_REFRESH_REQUEST_State_NextAttemptAtUtc",
                table: "STUDENT_CACHE_REFRESH_REQUEST",
                columns: new[] { "State", "NextAttemptAtUtc" });

            migrationBuilder.CreateIndex(
                name: "UX_STUDENT_CACHE_ACTIVE_REQUEST",
                table: "STUDENT_CACHE_REFRESH_REQUEST",
                columns: new[] { "Kind", "DeduplicationKey" },
                unique: true,
                filter: "[State] < 2");

            migrationBuilder.CreateIndex(
                name: "IX_STUDENT_CRM_CACHE_CoordinatorId",
                table: "STUDENT_CRM_CACHE",
                column: "CoordinatorId");

            migrationBuilder.CreateIndex(
                name: "IX_STUDENT_CRM_OWNER_CACHE_Email",
                table: "STUDENT_CRM_OWNER_CACHE",
                column: "Email");

            migrationBuilder.CreateIndex(
                name: "IX_STUDENT_CRM_OWNER_LOOKUP_OwnerId",
                table: "STUDENT_CRM_OWNER_LOOKUP",
                column: "OwnerId");
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropTable(
                name: "STUDENT_CACHE_LEASE");

            migrationBuilder.DropTable(
                name: "STUDENT_CACHE_REFRESH_REQUEST");

            migrationBuilder.DropTable(
                name: "STUDENT_CACHE_SCHEDULE");

            migrationBuilder.DropTable(
                name: "STUDENT_CRM_CACHE");

            migrationBuilder.DropTable(
                name: "STUDENT_CRM_OWNER_LOOKUP");

            migrationBuilder.DropTable(
                name: "STUDENT_CRM_OWNER_CACHE");

            migrationBuilder.DropColumn(
                name: "AssociationGeneration",
                table: "STUDENT");
        }
    }
}
