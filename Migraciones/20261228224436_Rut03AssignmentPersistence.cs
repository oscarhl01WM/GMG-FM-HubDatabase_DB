using System;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Hub.Migrations.Migraciones
{
    /// <inheritdoc />
    public partial class Rut03AssignmentPersistence : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.AddUniqueConstraint(
                name: "AK_ROUTE_VERSION_REQUIREMENT_Id_RouteVersionId_ActivityTypeId",
                table: "ROUTE_VERSION_REQUIREMENT",
                columns: new[] { "Id", "RouteVersionId", "ActivityTypeId" });

            migrationBuilder.AddUniqueConstraint(
                name: "AK_ROUTE_VERSION_ACTIVITY_Id_RouteVersionId_ActivityId",
                table: "ROUTE_VERSION_ACTIVITY",
                columns: new[] { "Id", "RouteVersionId", "ActivityId" });

            migrationBuilder.AddUniqueConstraint(
                name: "AK_CATALOG_ACTIVITY_Id_TypeId",
                table: "CATALOG_ACTIVITY",
                columns: new[] { "Id", "TypeId" });

            migrationBuilder.CreateTable(
                name: "ACTIVITY_ASSIGNMENT",
                columns: table => new
                {
                    Id = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    StudentId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    ActivityId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    TypeId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    Status = table.Column<int>(type: "int", nullable: false),
                    AssignedByUserId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    AssignedAtUtc = table.Column<DateTimeOffset>(type: "datetimeoffset", nullable: false),
                    CriterionSnapshot = table.Column<string>(type: "nvarchar(max)", nullable: false),
                    TemplateSnapshot = table.Column<string>(type: "nvarchar(max)", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_ACTIVITY_ASSIGNMENT", x => x.Id);
                    table.UniqueConstraint("AK_ACTIVITY_ASSIGNMENT_Id_StudentId_ActivityId_TypeId", x => new { x.Id, x.StudentId, x.ActivityId, x.TypeId });
                    table.CheckConstraint("CK_ACTIVITY_ASSIGNMENT_Criterion_Json", "ISJSON([CriterionSnapshot]) = 1");
                    table.CheckConstraint("CK_ACTIVITY_ASSIGNMENT_Status", "[Status] IN (0, 1)");
                    table.CheckConstraint("CK_ACTIVITY_ASSIGNMENT_Template_Json", "ISJSON([TemplateSnapshot]) = 1");
                    table.ForeignKey(
                        name: "FK_ACTIVITY_ASSIGNMENT_APP_USER_AssignedByUserId",
                        column: x => x.AssignedByUserId,
                        principalTable: "APP_USER",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Restrict);
                    table.ForeignKey(
                        name: "FK_ACTIVITY_ASSIGNMENT_CATALOG_ACTIVITY_ActivityId_TypeId",
                        columns: x => new { x.ActivityId, x.TypeId },
                        principalTable: "CATALOG_ACTIVITY",
                        principalColumns: new[] { "Id", "TypeId" },
                        onDelete: ReferentialAction.Restrict);
                    table.ForeignKey(
                        name: "FK_ACTIVITY_ASSIGNMENT_STUDENT_StudentId",
                        column: x => x.StudentId,
                        principalTable: "STUDENT",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Restrict);
                });

            migrationBuilder.CreateTable(
                name: "ROUTE_ASSIGNMENT",
                columns: table => new
                {
                    Id = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    StudentId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    RouteVersionId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    Status = table.Column<int>(type: "int", nullable: false),
                    CreatedByUserId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    CreatedAtUtc = table.Column<DateTimeOffset>(type: "datetimeoffset", nullable: false),
                    Version = table.Column<byte[]>(type: "rowversion", rowVersion: true, nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_ROUTE_ASSIGNMENT", x => x.Id);
                    table.UniqueConstraint("AK_ROUTE_ASSIGNMENT_Id_StudentId_RouteVersionId", x => new { x.Id, x.StudentId, x.RouteVersionId });
                    table.CheckConstraint("CK_ROUTE_ASSIGNMENT_Status", "[Status] IN (0, 1)");
                    table.ForeignKey(
                        name: "FK_ROUTE_ASSIGNMENT_APP_USER_CreatedByUserId",
                        column: x => x.CreatedByUserId,
                        principalTable: "APP_USER",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Restrict);
                    table.ForeignKey(
                        name: "FK_ROUTE_ASSIGNMENT_ROUTE_VERSION_RouteVersionId",
                        column: x => x.RouteVersionId,
                        principalTable: "ROUTE_VERSION",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Restrict);
                    table.ForeignKey(
                        name: "FK_ROUTE_ASSIGNMENT_STUDENT_StudentId",
                        column: x => x.StudentId,
                        principalTable: "STUDENT",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Restrict);
                });

            migrationBuilder.CreateTable(
                name: "ROUTE_ACTIVITY_EXCLUSION",
                columns: table => new
                {
                    RouteAssignmentId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    ActivityId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    ActorId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    CreatedAtUtc = table.Column<DateTimeOffset>(type: "datetimeoffset", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_ROUTE_ACTIVITY_EXCLUSION", x => new { x.RouteAssignmentId, x.ActivityId });
                    table.ForeignKey(
                        name: "FK_ROUTE_ACTIVITY_EXCLUSION_APP_USER_ActorId",
                        column: x => x.ActorId,
                        principalTable: "APP_USER",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Restrict);
                    table.ForeignKey(
                        name: "FK_ROUTE_ACTIVITY_EXCLUSION_CATALOG_ACTIVITY_ActivityId",
                        column: x => x.ActivityId,
                        principalTable: "CATALOG_ACTIVITY",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Restrict);
                    table.ForeignKey(
                        name: "FK_ROUTE_ACTIVITY_EXCLUSION_ROUTE_ASSIGNMENT_RouteAssignmentId",
                        column: x => x.RouteAssignmentId,
                        principalTable: "ROUTE_ASSIGNMENT",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Restrict);
                });

            migrationBuilder.CreateTable(
                name: "ROUTE_UNIT_LINK",
                columns: table => new
                {
                    Id = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    RouteAssignmentId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    StudentId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    RouteVersionId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    ActivityAssignmentId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    ActivityId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    TypeId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    ConcreteUnitId = table.Column<Guid>(type: "uniqueidentifier", nullable: true),
                    RequirementUnitId = table.Column<Guid>(type: "uniqueidentifier", nullable: true)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_ROUTE_UNIT_LINK", x => x.Id);
                    table.CheckConstraint("CK_ROUTE_UNIT_LINK_Unit", "([ConcreteUnitId] IS NOT NULL AND [RequirementUnitId] IS NULL) OR ([ConcreteUnitId] IS NULL AND [RequirementUnitId] IS NOT NULL)");
                    table.ForeignKey(
                        name: "FK_ROUTE_UNIT_LINK_ACTIVITY_ASSIGNMENT_ActivityAssignmentId_StudentId_ActivityId_TypeId",
                        columns: x => new { x.ActivityAssignmentId, x.StudentId, x.ActivityId, x.TypeId },
                        principalTable: "ACTIVITY_ASSIGNMENT",
                        principalColumns: new[] { "Id", "StudentId", "ActivityId", "TypeId" },
                        onDelete: ReferentialAction.Restrict);
                    table.ForeignKey(
                        name: "FK_ROUTE_UNIT_LINK_ROUTE_ASSIGNMENT_RouteAssignmentId_StudentId_RouteVersionId",
                        columns: x => new { x.RouteAssignmentId, x.StudentId, x.RouteVersionId },
                        principalTable: "ROUTE_ASSIGNMENT",
                        principalColumns: new[] { "Id", "StudentId", "RouteVersionId" },
                        onDelete: ReferentialAction.Restrict);
                    table.ForeignKey(
                        name: "FK_ROUTE_UNIT_LINK_ROUTE_VERSION_ACTIVITY_ConcreteUnitId_RouteVersionId_ActivityId",
                        columns: x => new { x.ConcreteUnitId, x.RouteVersionId, x.ActivityId },
                        principalTable: "ROUTE_VERSION_ACTIVITY",
                        principalColumns: new[] { "Id", "RouteVersionId", "ActivityId" },
                        onDelete: ReferentialAction.Restrict);
                    table.ForeignKey(
                        name: "FK_ROUTE_UNIT_LINK_ROUTE_VERSION_REQUIREMENT_RequirementUnitId_RouteVersionId_TypeId",
                        columns: x => new { x.RequirementUnitId, x.RouteVersionId, x.TypeId },
                        principalTable: "ROUTE_VERSION_REQUIREMENT",
                        principalColumns: new[] { "Id", "RouteVersionId", "ActivityTypeId" },
                        onDelete: ReferentialAction.Restrict);
                });

            migrationBuilder.CreateIndex(
                name: "IX_ACTIVITY_ASSIGNMENT_ActivityId_TypeId",
                table: "ACTIVITY_ASSIGNMENT",
                columns: new[] { "ActivityId", "TypeId" });

            migrationBuilder.CreateIndex(
                name: "IX_ACTIVITY_ASSIGNMENT_AssignedByUserId",
                table: "ACTIVITY_ASSIGNMENT",
                column: "AssignedByUserId");

            migrationBuilder.CreateIndex(
                name: "UX_ACTIVITY_ASSIGNMENT_ActiveStudentActivity",
                table: "ACTIVITY_ASSIGNMENT",
                columns: new[] { "StudentId", "ActivityId" },
                unique: true,
                filter: "[Status] = 0");

            migrationBuilder.CreateIndex(
                name: "IX_ROUTE_ACTIVITY_EXCLUSION_ActivityId",
                table: "ROUTE_ACTIVITY_EXCLUSION",
                column: "ActivityId");

            migrationBuilder.CreateIndex(
                name: "IX_ROUTE_ACTIVITY_EXCLUSION_ActorId",
                table: "ROUTE_ACTIVITY_EXCLUSION",
                column: "ActorId");

            migrationBuilder.CreateIndex(
                name: "IX_ROUTE_ASSIGNMENT_CreatedByUserId",
                table: "ROUTE_ASSIGNMENT",
                column: "CreatedByUserId");

            migrationBuilder.CreateIndex(
                name: "IX_ROUTE_ASSIGNMENT_RouteVersionId",
                table: "ROUTE_ASSIGNMENT",
                column: "RouteVersionId");

            migrationBuilder.CreateIndex(
                name: "UX_ROUTE_ASSIGNMENT_ActiveStudent",
                table: "ROUTE_ASSIGNMENT",
                column: "StudentId",
                unique: true,
                filter: "[Status] = 0");

            migrationBuilder.CreateIndex(
                name: "IX_ROUTE_UNIT_LINK_ActivityAssignmentId_StudentId_ActivityId_TypeId",
                table: "ROUTE_UNIT_LINK",
                columns: new[] { "ActivityAssignmentId", "StudentId", "ActivityId", "TypeId" });

            migrationBuilder.CreateIndex(
                name: "IX_ROUTE_UNIT_LINK_ConcreteUnitId_RouteVersionId_ActivityId",
                table: "ROUTE_UNIT_LINK",
                columns: new[] { "ConcreteUnitId", "RouteVersionId", "ActivityId" });

            migrationBuilder.CreateIndex(
                name: "IX_ROUTE_UNIT_LINK_RequirementUnitId_RouteVersionId_TypeId",
                table: "ROUTE_UNIT_LINK",
                columns: new[] { "RequirementUnitId", "RouteVersionId", "TypeId" });

            migrationBuilder.CreateIndex(
                name: "IX_ROUTE_UNIT_LINK_RouteAssignmentId_ActivityAssignmentId",
                table: "ROUTE_UNIT_LINK",
                columns: new[] { "RouteAssignmentId", "ActivityAssignmentId" },
                unique: true);

            migrationBuilder.CreateIndex(
                name: "IX_ROUTE_UNIT_LINK_RouteAssignmentId_ConcreteUnitId",
                table: "ROUTE_UNIT_LINK",
                columns: new[] { "RouteAssignmentId", "ConcreteUnitId" },
                unique: true,
                filter: "[ConcreteUnitId] IS NOT NULL");

            migrationBuilder.CreateIndex(
                name: "IX_ROUTE_UNIT_LINK_RouteAssignmentId_RequirementUnitId",
                table: "ROUTE_UNIT_LINK",
                columns: new[] { "RouteAssignmentId", "RequirementUnitId" },
                unique: true,
                filter: "[RequirementUnitId] IS NOT NULL");

            migrationBuilder.CreateIndex(
                name: "IX_ROUTE_UNIT_LINK_RouteAssignmentId_StudentId_RouteVersionId",
                table: "ROUTE_UNIT_LINK",
                columns: new[] { "RouteAssignmentId", "StudentId", "RouteVersionId" });
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropTable(
                name: "ROUTE_ACTIVITY_EXCLUSION");

            migrationBuilder.DropTable(
                name: "ROUTE_UNIT_LINK");

            migrationBuilder.DropTable(
                name: "ACTIVITY_ASSIGNMENT");

            migrationBuilder.DropTable(
                name: "ROUTE_ASSIGNMENT");

            migrationBuilder.DropUniqueConstraint(
                name: "AK_ROUTE_VERSION_REQUIREMENT_Id_RouteVersionId_ActivityTypeId",
                table: "ROUTE_VERSION_REQUIREMENT");

            migrationBuilder.DropUniqueConstraint(
                name: "AK_ROUTE_VERSION_ACTIVITY_Id_RouteVersionId_ActivityId",
                table: "ROUTE_VERSION_ACTIVITY");

            migrationBuilder.DropUniqueConstraint(
                name: "AK_CATALOG_ACTIVITY_Id_TypeId",
                table: "CATALOG_ACTIVITY");
        }
    }
}
