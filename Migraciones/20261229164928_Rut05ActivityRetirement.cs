using System;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Hub.Migrations.Migraciones
{
    /// <inheritdoc />
    public partial class Rut05ActivityRetirement : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.CreateTable(
                name: "ACTIVITY_RETIREMENT_RECORD",
                columns: table => new
                {
                    Id = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    ActorId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    StudentId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    AssignmentId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    ActivityId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    SecurityEventId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    KeyHash = table.Column<byte[]>(type: "varbinary(32)", maxLength: 32, nullable: false),
                    IdempotencyKey = table.Column<string>(type: "nvarchar(200)", maxLength: 200, nullable: false),
                    Reason = table.Column<string>(type: "nvarchar(1000)", maxLength: 1000, nullable: true),
                    RouteAssignmentId = table.Column<Guid>(type: "uniqueidentifier", nullable: true),
                    RouteVersionId = table.Column<Guid>(type: "uniqueidentifier", nullable: true),
                    ConcreteUnitId = table.Column<Guid>(type: "uniqueidentifier", nullable: true),
                    RequirementUnitId = table.Column<Guid>(type: "uniqueidentifier", nullable: true)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_ACTIVITY_RETIREMENT_RECORD", x => x.Id);
                    table.CheckConstraint("CK_ACTIVITY_RETIREMENT_RECORD_Unit", "([ConcreteUnitId] IS NULL AND [RequirementUnitId] IS NULL AND [RouteAssignmentId] IS NULL AND [RouteVersionId] IS NULL) OR ([RouteAssignmentId] IS NOT NULL AND [RouteVersionId] IS NOT NULL AND (([ConcreteUnitId] IS NOT NULL AND [RequirementUnitId] IS NULL) OR ([ConcreteUnitId] IS NULL AND [RequirementUnitId] IS NOT NULL)))");
                    table.ForeignKey(
                        name: "FK_ACTIVITY_RETIREMENT_RECORD_ACTIVITY_ASSIGNMENT_AssignmentId",
                        column: x => x.AssignmentId,
                        principalTable: "ACTIVITY_ASSIGNMENT",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Restrict);
                    table.ForeignKey(
                        name: "FK_ACTIVITY_RETIREMENT_RECORD_APP_USER_ActorId",
                        column: x => x.ActorId,
                        principalTable: "APP_USER",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Restrict);
                    table.ForeignKey(
                        name: "FK_ACTIVITY_RETIREMENT_RECORD_SECURITY_EVENT_SecurityEventId",
                        column: x => x.SecurityEventId,
                        principalTable: "SECURITY_EVENT",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Restrict);
                    table.ForeignKey(
                        name: "FK_ACTIVITY_RETIREMENT_RECORD_STUDENT_StudentId",
                        column: x => x.StudentId,
                        principalTable: "STUDENT",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Restrict);
                });

            migrationBuilder.CreateIndex(
                name: "IX_ACTIVITY_RETIREMENT_RECORD_ActorId_KeyHash",
                table: "ACTIVITY_RETIREMENT_RECORD",
                columns: new[] { "ActorId", "KeyHash" });

            migrationBuilder.CreateIndex(
                name: "IX_ACTIVITY_RETIREMENT_RECORD_AssignmentId",
                table: "ACTIVITY_RETIREMENT_RECORD",
                column: "AssignmentId");

            migrationBuilder.CreateIndex(
                name: "IX_ACTIVITY_RETIREMENT_RECORD_SecurityEventId",
                table: "ACTIVITY_RETIREMENT_RECORD",
                column: "SecurityEventId",
                unique: true);

            migrationBuilder.CreateIndex(
                name: "IX_ACTIVITY_RETIREMENT_RECORD_StudentId",
                table: "ACTIVITY_RETIREMENT_RECORD",
                column: "StudentId");
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropTable(
                name: "ACTIVITY_RETIREMENT_RECORD");
        }
    }
}
