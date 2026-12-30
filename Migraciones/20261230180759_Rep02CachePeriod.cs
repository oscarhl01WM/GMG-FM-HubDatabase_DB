using System;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Hub.Migrations.Migraciones
{
    /// <inheritdoc />
    public partial class Rep02CachePeriod : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.AddColumn<string>(
                name: "Period",
                table: "STUDENT_CRM_CACHE",
                type: "nvarchar(450)",
                maxLength: 450,
                nullable: true,
                collation: "Latin1_General_100_BIN2");

            migrationBuilder.AddColumn<string>(
                name: "PeriodFailureCategory",
                table: "STUDENT_CRM_CACHE",
                type: "nvarchar(64)",
                maxLength: 64,
                nullable: true);

            migrationBuilder.AddColumn<DateTimeOffset>(
                name: "PeriodFetchedAtUtc",
                table: "STUDENT_CRM_CACHE",
                type: "datetimeoffset",
                nullable: true);

            migrationBuilder.AddColumn<DateTimeOffset>(
                name: "PeriodLastFailureAtUtc",
                table: "STUDENT_CRM_CACHE",
                type: "datetimeoffset",
                nullable: true);

            migrationBuilder.AddColumn<bool>(
                name: "PeriodRead",
                table: "STUDENT_CRM_CACHE",
                type: "bit",
                nullable: false,
                defaultValue: false);
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropColumn(
                name: "Period",
                table: "STUDENT_CRM_CACHE");

            migrationBuilder.DropColumn(
                name: "PeriodFailureCategory",
                table: "STUDENT_CRM_CACHE");

            migrationBuilder.DropColumn(
                name: "PeriodFetchedAtUtc",
                table: "STUDENT_CRM_CACHE");

            migrationBuilder.DropColumn(
                name: "PeriodLastFailureAtUtc",
                table: "STUDENT_CRM_CACHE");

            migrationBuilder.DropColumn(
                name: "PeriodRead",
                table: "STUDENT_CRM_CACHE");
        }
    }
}
