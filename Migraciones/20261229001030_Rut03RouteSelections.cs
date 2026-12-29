using System;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Hub.Migrations.Migraciones
{
    /// <inheritdoc />
    public partial class Rut03RouteSelections : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.CreateTable(
                name: "ROUTE_ASSIGNMENT_SELECTION",
                columns: table => new
                {
                    Id = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    ActorId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    Revision = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    ManualJson = table.Column<string>(type: "nvarchar(max)", nullable: false),
                    FilteredJson = table.Column<string>(type: "nvarchar(max)", nullable: false),
                    ExcludedJson = table.Column<string>(type: "nvarchar(max)", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_ROUTE_ASSIGNMENT_SELECTION", x => x.Id);
                    table.CheckConstraint("CK_ROUTE_SELECTION_Excluded_Json", "ISJSON([ExcludedJson]) = 1");
                    table.CheckConstraint("CK_ROUTE_SELECTION_Filtered_Json", "ISJSON([FilteredJson]) = 1");
                    table.CheckConstraint("CK_ROUTE_SELECTION_Manual_Json", "ISJSON([ManualJson]) = 1");
                    table.ForeignKey(
                        name: "FK_ROUTE_ASSIGNMENT_SELECTION_APP_USER_ActorId",
                        column: x => x.ActorId,
                        principalTable: "APP_USER",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Restrict);
                });

            migrationBuilder.CreateIndex(
                name: "IX_ROUTE_ASSIGNMENT_SELECTION_ActorId_Id",
                table: "ROUTE_ASSIGNMENT_SELECTION",
                columns: new[] { "ActorId", "Id" });
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropTable(
                name: "ROUTE_ASSIGNMENT_SELECTION");
        }
    }
}
