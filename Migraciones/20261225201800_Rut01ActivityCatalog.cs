using System;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Hub.Migrations.Migraciones
{
    /// <inheritdoc />
    public partial class Rut01ActivityCatalog : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.AddColumn<long>(
                name: "ActivitySyncGeneration",
                table: "ACTIVITY_TYPE",
                type: "bigint",
                nullable: false,
                defaultValue: 0L);

            migrationBuilder.AddColumn<string>(
                name: "DefaultCompanyInternalName",
                table: "ACTIVITY_TYPE",
                type: "nvarchar(max)",
                nullable: true);

            migrationBuilder.AddColumn<string>(
                name: "DefaultCriteria",
                table: "ACTIVITY_TYPE",
                type: "nvarchar(max)",
                nullable: false,
                defaultValue: "[]");

            migrationBuilder.CreateTable(
                name: "CATALOG_ACTIVITY",
                columns: table => new
                {
                    Id = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    TypeId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    SourceValue = table.Column<string>(type: "nvarchar(max)", nullable: false),
                    SourceValueHash = table.Column<byte[]>(type: "binary(32)", nullable: false),
                    Name = table.Column<string>(type: "nvarchar(max)", nullable: false),
                    AvailableForSelection = table.Column<bool>(type: "bit", nullable: false),
                    SpecialProperties = table.Column<string>(type: "nvarchar(max)", nullable: false),
                    Criteria = table.Column<string>(type: "nvarchar(max)", nullable: false),
                    CompanyInternalName = table.Column<string>(type: "nvarchar(max)", nullable: true),
                    CreatedBy = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    CreatedAt = table.Column<DateTimeOffset>(type: "datetimeoffset", nullable: false),
                    LastEditedBy = table.Column<Guid>(type: "uniqueidentifier", nullable: true),
                    LastEditedAt = table.Column<DateTimeOffset>(type: "datetimeoffset", nullable: true),
                    Version = table.Column<byte[]>(type: "rowversion", rowVersion: true, nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_CATALOG_ACTIVITY", x => x.Id);
                    table.CheckConstraint("CK_CATALOG_ACTIVITY_Criteria_Json", "ISJSON([Criteria]) = 1");
                    table.CheckConstraint("CK_CATALOG_ACTIVITY_SpecialProperties_Json", "ISJSON([SpecialProperties]) = 1");
                    table.ForeignKey(
                        name: "FK_CATALOG_ACTIVITY_ACTIVITY_TYPE_TypeId",
                        column: x => x.TypeId,
                        principalTable: "ACTIVITY_TYPE",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Restrict);
                    table.ForeignKey(
                        name: "FK_CATALOG_ACTIVITY_APP_USER_CreatedBy",
                        column: x => x.CreatedBy,
                        principalTable: "APP_USER",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Restrict);
                    table.ForeignKey(
                        name: "FK_CATALOG_ACTIVITY_APP_USER_LastEditedBy",
                        column: x => x.LastEditedBy,
                        principalTable: "APP_USER",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Restrict);
                });

            migrationBuilder.AddCheckConstraint(
                name: "CK_ACTIVITY_TYPE_DefaultCriteria_Json",
                table: "ACTIVITY_TYPE",
                sql: "ISJSON([DefaultCriteria]) = 1");

            migrationBuilder.CreateIndex(
                name: "IX_CATALOG_ACTIVITY_CreatedBy",
                table: "CATALOG_ACTIVITY",
                column: "CreatedBy");

            migrationBuilder.CreateIndex(
                name: "IX_CATALOG_ACTIVITY_LastEditedBy",
                table: "CATALOG_ACTIVITY",
                column: "LastEditedBy");

            migrationBuilder.CreateIndex(
                name: "UX_CATALOG_ACTIVITY_Type_SourceHash",
                table: "CATALOG_ACTIVITY",
                columns: new[] { "TypeId", "SourceValueHash" },
                unique: true);
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropTable(
                name: "CATALOG_ACTIVITY");

            migrationBuilder.DropCheckConstraint(
                name: "CK_ACTIVITY_TYPE_DefaultCriteria_Json",
                table: "ACTIVITY_TYPE");

            migrationBuilder.DropColumn(
                name: "ActivitySyncGeneration",
                table: "ACTIVITY_TYPE");

            migrationBuilder.DropColumn(
                name: "DefaultCompanyInternalName",
                table: "ACTIVITY_TYPE");

            migrationBuilder.DropColumn(
                name: "DefaultCriteria",
                table: "ACTIVITY_TYPE");
        }
    }
}
