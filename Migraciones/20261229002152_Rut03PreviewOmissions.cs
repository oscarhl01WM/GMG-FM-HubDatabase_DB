using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Hub.Migrations.Migraciones
{
    /// <inheritdoc />
    public partial class Rut03PreviewOmissions : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.AddColumn<string>(
                name: "OmissionCode",
                table: "ROUTE_ASSIGNMENT_PREVIEW_BUSINESS",
                type: "nvarchar(80)",
                maxLength: 80,
                nullable: true);
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropColumn(
                name: "OmissionCode",
                table: "ROUTE_ASSIGNMENT_PREVIEW_BUSINESS");
        }
    }
}
