using System;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Hub.Migrations.Migraciones
{
    /// <inheritdoc />
    public partial class Seg01Seg02ActivityResults : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.CreateTable(
                name: "ACTIVITY_RESULT",
                columns: table => new
                {
                    Id = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    AssignmentId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    Version = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    Values = table.Column<string>(type: "nvarchar(max)", nullable: false),
                    CriterionState = table.Column<string>(type: "nvarchar(16)", maxLength: 16, nullable: false),
                    IsComplete = table.Column<bool>(type: "bit", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_ACTIVITY_RESULT", x => x.Id);
                    table.CheckConstraint("CK_ACTIVITY_RESULT_CriterionState", "[CriterionState] IN ('pending', 'in_progress', 'failed', 'passed')");
                    table.CheckConstraint("CK_ACTIVITY_RESULT_Values_Json", "ISJSON([Values]) = 1");
                    table.ForeignKey(
                        name: "FK_ACTIVITY_RESULT_ACTIVITY_ASSIGNMENT_AssignmentId",
                        column: x => x.AssignmentId,
                        principalTable: "ACTIVITY_ASSIGNMENT",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Restrict);
                });

            migrationBuilder.CreateTable(
                name: "ACTIVITY_RESULT_REVISION",
                columns: table => new
                {
                    Id = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    ResultId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    ActorId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    CreatedAtUtc = table.Column<DateTimeOffset>(type: "datetimeoffset", nullable: false),
                    Values = table.Column<string>(type: "nvarchar(max)", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_ACTIVITY_RESULT_REVISION", x => x.Id);
                    table.CheckConstraint("CK_ACTIVITY_RESULT_REVISION_Values_Json", "ISJSON([Values]) = 1");
                    table.ForeignKey(
                        name: "FK_ACTIVITY_RESULT_REVISION_ACTIVITY_RESULT_ResultId",
                        column: x => x.ResultId,
                        principalTable: "ACTIVITY_RESULT",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Restrict);
                    table.ForeignKey(
                        name: "FK_ACTIVITY_RESULT_REVISION_APP_USER_ActorId",
                        column: x => x.ActorId,
                        principalTable: "APP_USER",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Restrict);
                });

            migrationBuilder.CreateIndex(
                name: "IX_ACTIVITY_RESULT_AssignmentId",
                table: "ACTIVITY_RESULT",
                column: "AssignmentId",
                unique: true);

            migrationBuilder.CreateIndex(
                name: "IX_ACTIVITY_RESULT_REVISION_ActorId",
                table: "ACTIVITY_RESULT_REVISION",
                column: "ActorId");

            migrationBuilder.CreateIndex(
                name: "IX_ACTIVITY_RESULT_REVISION_ResultId_CreatedAtUtc_Id",
                table: "ACTIVITY_RESULT_REVISION",
                columns: new[] { "ResultId", "CreatedAtUtc", "Id" });
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropTable(
                name: "ACTIVITY_RESULT_REVISION");

            migrationBuilder.DropTable(
                name: "ACTIVITY_RESULT");
        }
    }
}
