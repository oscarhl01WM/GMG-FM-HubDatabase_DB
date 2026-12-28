using System;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Hub.Migrations.Migraciones
{
    /// <inheritdoc />
    public partial class Rut02Routes : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.CreateTable(
                name: "ROUTE",
                columns: table => new
                {
                    Id = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    CreatedByUserId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    CreatedAt = table.Column<DateTimeOffset>(type: "datetimeoffset", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_ROUTE", x => x.Id);
                    table.ForeignKey(
                        name: "FK_ROUTE_APP_USER_CreatedByUserId",
                        column: x => x.CreatedByUserId,
                        principalTable: "APP_USER",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Restrict);
                });

            migrationBuilder.CreateTable(
                name: "ROUTE_NAME_RESERVATION",
                columns: table => new
                {
                    Id = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    RouteId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    ComparisonKey = table.Column<string>(type: "nvarchar(max)", nullable: false),
                    KeyHash = table.Column<byte[]>(type: "binary(32)", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_ROUTE_NAME_RESERVATION", x => x.Id);
                    table.ForeignKey(
                        name: "FK_ROUTE_NAME_RESERVATION_ROUTE_RouteId",
                        column: x => x.RouteId,
                        principalTable: "ROUTE",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Restrict);
                });

            migrationBuilder.CreateTable(
                name: "ROUTE_VERSION",
                columns: table => new
                {
                    Id = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    RouteId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    VersionNumber = table.Column<int>(type: "int", nullable: false),
                    Name = table.Column<string>(type: "nvarchar(max)", nullable: false),
                    IsActive = table.Column<bool>(type: "bit", nullable: false),
                    BasedOnVersionId = table.Column<Guid>(type: "uniqueidentifier", nullable: true),
                    CreatedByUserId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    CreatedAt = table.Column<DateTimeOffset>(type: "datetimeoffset", nullable: false),
                    Version = table.Column<byte[]>(type: "rowversion", rowVersion: true, nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_ROUTE_VERSION", x => x.Id);
                    table.UniqueConstraint("AK_ROUTE_VERSION_RouteId_Id", x => new { x.RouteId, x.Id });
                    table.CheckConstraint("CK_ROUTE_VERSION_Number", "[VersionNumber] > 0");
                    table.ForeignKey(
                        name: "FK_ROUTE_VERSION_APP_USER_CreatedByUserId",
                        column: x => x.CreatedByUserId,
                        principalTable: "APP_USER",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Restrict);
                    table.ForeignKey(
                        name: "FK_ROUTE_VERSION_ROUTE_RouteId",
                        column: x => x.RouteId,
                        principalTable: "ROUTE",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Restrict);
                    table.ForeignKey(
                        name: "FK_ROUTE_VERSION_ROUTE_VERSION_RouteId_BasedOnVersionId",
                        columns: x => new { x.RouteId, x.BasedOnVersionId },
                        principalTable: "ROUTE_VERSION",
                        principalColumns: new[] { "RouteId", "Id" },
                        onDelete: ReferentialAction.Restrict);
                });

            migrationBuilder.CreateTable(
                name: "ROUTE_VERSION_ACTIVITY",
                columns: table => new
                {
                    Id = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    RouteVersionId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    ActivityId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    Position = table.Column<int>(type: "int", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_ROUTE_VERSION_ACTIVITY", x => x.Id);
                    table.CheckConstraint("CK_ROUTE_VERSION_ACTIVITY_Position", "[Position] > 0");
                    table.ForeignKey(
                        name: "FK_ROUTE_VERSION_ACTIVITY_CATALOG_ACTIVITY_ActivityId",
                        column: x => x.ActivityId,
                        principalTable: "CATALOG_ACTIVITY",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Restrict);
                    table.ForeignKey(
                        name: "FK_ROUTE_VERSION_ACTIVITY_ROUTE_VERSION_RouteVersionId",
                        column: x => x.RouteVersionId,
                        principalTable: "ROUTE_VERSION",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Restrict);
                });

            migrationBuilder.CreateTable(
                name: "ROUTE_VERSION_REQUIREMENT",
                columns: table => new
                {
                    Id = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    RouteVersionId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    ActivityTypeId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    Position = table.Column<int>(type: "int", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_ROUTE_VERSION_REQUIREMENT", x => x.Id);
                    table.CheckConstraint("CK_ROUTE_VERSION_REQUIREMENT_Position", "[Position] > 0");
                    table.ForeignKey(
                        name: "FK_ROUTE_VERSION_REQUIREMENT_ACTIVITY_TYPE_ActivityTypeId",
                        column: x => x.ActivityTypeId,
                        principalTable: "ACTIVITY_TYPE",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Restrict);
                    table.ForeignKey(
                        name: "FK_ROUTE_VERSION_REQUIREMENT_ROUTE_VERSION_RouteVersionId",
                        column: x => x.RouteVersionId,
                        principalTable: "ROUTE_VERSION",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Restrict);
                });

            migrationBuilder.CreateIndex(
                name: "IX_ROUTE_CreatedByUserId",
                table: "ROUTE",
                column: "CreatedByUserId");

            migrationBuilder.CreateIndex(
                name: "IX_ROUTE_NAME_RESERVATION_KeyHash",
                table: "ROUTE_NAME_RESERVATION",
                column: "KeyHash");

            migrationBuilder.CreateIndex(
                name: "IX_ROUTE_NAME_RESERVATION_RouteId",
                table: "ROUTE_NAME_RESERVATION",
                column: "RouteId");

            migrationBuilder.CreateIndex(
                name: "IX_ROUTE_VERSION_CreatedByUserId",
                table: "ROUTE_VERSION",
                column: "CreatedByUserId");

            migrationBuilder.CreateIndex(
                name: "IX_ROUTE_VERSION_RouteId_BasedOnVersionId",
                table: "ROUTE_VERSION",
                columns: new[] { "RouteId", "BasedOnVersionId" });

            migrationBuilder.CreateIndex(
                name: "IX_ROUTE_VERSION_RouteId_VersionNumber",
                table: "ROUTE_VERSION",
                columns: new[] { "RouteId", "VersionNumber" },
                unique: true);

            migrationBuilder.CreateIndex(
                name: "IX_ROUTE_VERSION_ACTIVITY_ActivityId",
                table: "ROUTE_VERSION_ACTIVITY",
                column: "ActivityId");

            migrationBuilder.CreateIndex(
                name: "IX_ROUTE_VERSION_ACTIVITY_RouteVersionId_Position",
                table: "ROUTE_VERSION_ACTIVITY",
                columns: new[] { "RouteVersionId", "Position" },
                unique: true);

            migrationBuilder.CreateIndex(
                name: "IX_ROUTE_VERSION_REQUIREMENT_ActivityTypeId",
                table: "ROUTE_VERSION_REQUIREMENT",
                column: "ActivityTypeId");

            migrationBuilder.CreateIndex(
                name: "IX_ROUTE_VERSION_REQUIREMENT_RouteVersionId_Position",
                table: "ROUTE_VERSION_REQUIREMENT",
                columns: new[] { "RouteVersionId", "Position" },
                unique: true);
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropTable(
                name: "ROUTE_NAME_RESERVATION");

            migrationBuilder.DropTable(
                name: "ROUTE_VERSION_ACTIVITY");

            migrationBuilder.DropTable(
                name: "ROUTE_VERSION_REQUIREMENT");

            migrationBuilder.DropTable(
                name: "ROUTE_VERSION");

            migrationBuilder.DropTable(
                name: "ROUTE");
        }
    }
}
