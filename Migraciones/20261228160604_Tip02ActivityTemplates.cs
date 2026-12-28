using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Hub.Migrations.Migraciones
{
    /// <inheritdoc />
    public partial class Tip02ActivityTemplates : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropCheckConstraint(
                name: "CK_CATALOG_ACTIVITY_SpecialProperties_Json",
                table: "CATALOG_ACTIVITY");

            migrationBuilder.DropCheckConstraint(
                name: "CK_ACTIVITY_TYPE_SpecialProperties_Json",
                table: "ACTIVITY_TYPE");

            migrationBuilder.DropColumn(
                name: "CompanyInternalName",
                table: "CATALOG_ACTIVITY");

            migrationBuilder.DropColumn(
                name: "DefaultCompanyInternalName",
                table: "ACTIVITY_TYPE");

            migrationBuilder.RenameColumn(
                name: "SpecialProperties",
                table: "CATALOG_ACTIVITY",
                newName: "ActivityTemplate");

            migrationBuilder.RenameColumn(
                name: "SpecialProperties",
                table: "ACTIVITY_TYPE",
                newName: "TypeTemplate");

            // La migración conserva cada propiedad existente y rechaza configuraciones no convertibles.
            var convertTemplates = """
                IF EXISTS (SELECT 1 FROM [ACTIVITY_TYPE] WHERE ISJSON([TypeTemplate]) <> 1 OR LEFT(LTRIM([TypeTemplate]), 1) <> '[')
                   OR EXISTS (SELECT 1 FROM [CATALOG_ACTIVITY] WHERE ISJSON([ActivityTemplate]) <> 1 OR LEFT(LTRIM([ActivityTemplate]), 1) <> '[')
                    THROW 51000, 'Hay plantillas de propiedades que no son arreglos JSON válidos.', 1;
                UPDATE [ACTIVITY_TYPE]
                  SET [TypeTemplate] = N'{"schemaVersion":1,"specialProperties":' + [TypeTemplate] + N'}';
                UPDATE [CATALOG_ACTIVITY]
                  SET [ActivityTemplate] = N'{"schemaVersion":1,"specialProperties":' + [ActivityTemplate] + N',"modules":[],"localFields":[]}';
                """;
            migrationBuilder.Sql("EXEC(N'" + convertTemplates.Replace("'", "''") + "')");
            // Los criterios incompatibles quedan vacíos para su corrección; no se elige uno arbitrariamente.
            foreach (var (table, column) in new[] { ("ACTIVITY_TYPE", "DefaultCriteria"), ("CATALOG_ACTIVITY", "Criteria") })
            {
                migrationBuilder.Sql($$"""
                    UPDATE [{{table}}] SET [{{column}}] = N'[]'
                    WHERE ISJSON([{{column}}]) <> 1 OR LEFT(LTRIM([{{column}}]), 1) <> '['
                       OR (SELECT COUNT(*) FROM OPENJSON([{{column}}])) > 1
                       OR EXISTS (SELECT 1 FROM OPENJSON([{{column}}]) AS c
                         WHERE c.[type] <> 5 OR JSON_VALUE(CASE WHEN c.[type] = 5 THEN c.[value] ELSE N'{}' END, '$.kind') NOT IN ('minimumGrade','attendance','passFail','modules')
                            OR JSON_VALUE(CASE WHEN c.[type] = 5 THEN c.[value] ELSE N'{}' END, '$.kind') IS NULL
                            OR (JSON_VALUE(CASE WHEN c.[type] = 5 THEN c.[value] ELSE N'{}' END, '$.kind') = 'minimumGrade' AND
                                (NOT EXISTS (SELECT 1 FROM OPENJSON(CASE WHEN c.[type] = 5 THEN c.[value] ELSE N'{}' END) AS m WHERE m.[key] = 'minimum' AND m.[type] = 2)
                                 OR TRY_CONVERT(decimal(38,18), JSON_VALUE(CASE WHEN c.[type] = 5 THEN c.[value] ELSE N'{}' END, '$.minimum')) IS NULL
                                 OR TRY_CONVERT(decimal(38,18), JSON_VALUE(CASE WHEN c.[type] = 5 THEN c.[value] ELSE N'{}' END, '$.minimum')) NOT BETWEEN 0 AND 100
                                 OR TRY_CONVERT(decimal(38,18), JSON_VALUE(CASE WHEN c.[type] = 5 THEN c.[value] ELSE N'{}' END, '$.minimum')) <> ROUND(TRY_CONVERT(decimal(38,18), JSON_VALUE(CASE WHEN c.[type] = 5 THEN c.[value] ELSE N'{}' END, '$.minimum')), 2)))
                            OR (JSON_VALUE(CASE WHEN c.[type] = 5 THEN c.[value] ELSE N'{}' END, '$.kind') <> 'minimumGrade' AND JSON_VALUE(CASE WHEN c.[type] = 5 THEN c.[value] ELSE N'{}' END, '$.minimum') IS NOT NULL));
                    """);
            }

            migrationBuilder.AddColumn<bool>(
                name: "IsPlaceholder",
                table: "ACTIVITY_TYPE",
                type: "bit",
                nullable: false,
                defaultValue: false);

            migrationBuilder.AddCheckConstraint(
                name: "CK_CATALOG_ACTIVITY_ActivityTemplate_Json",
                table: "CATALOG_ACTIVITY",
                sql: "ISJSON([ActivityTemplate]) = 1");

            migrationBuilder.AddCheckConstraint(
                name: "CK_ACTIVITY_TYPE_TypeTemplate_Json",
                table: "ACTIVITY_TYPE",
                sql: "ISJSON([TypeTemplate]) = 1");
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropCheckConstraint(
                name: "CK_CATALOG_ACTIVITY_ActivityTemplate_Json",
                table: "CATALOG_ACTIVITY");

            migrationBuilder.DropCheckConstraint(
                name: "CK_ACTIVITY_TYPE_TypeTemplate_Json",
                table: "ACTIVITY_TYPE");

            migrationBuilder.DropColumn(
                name: "IsPlaceholder",
                table: "ACTIVITY_TYPE");

            migrationBuilder.Sql("""
                UPDATE [ACTIVITY_TYPE] SET [TypeTemplate] = JSON_QUERY([TypeTemplate], '$.specialProperties');
                UPDATE [CATALOG_ACTIVITY] SET [ActivityTemplate] = JSON_QUERY([ActivityTemplate], '$.specialProperties');
                """);

            migrationBuilder.RenameColumn(
                name: "ActivityTemplate",
                table: "CATALOG_ACTIVITY",
                newName: "SpecialProperties");

            migrationBuilder.RenameColumn(
                name: "TypeTemplate",
                table: "ACTIVITY_TYPE",
                newName: "SpecialProperties");

            migrationBuilder.AddColumn<string>(
                name: "CompanyInternalName",
                table: "CATALOG_ACTIVITY",
                type: "nvarchar(max)",
                nullable: true);

            migrationBuilder.AddColumn<string>(
                name: "DefaultCompanyInternalName",
                table: "ACTIVITY_TYPE",
                type: "nvarchar(max)",
                nullable: true);

            migrationBuilder.AddCheckConstraint(
                name: "CK_CATALOG_ACTIVITY_SpecialProperties_Json",
                table: "CATALOG_ACTIVITY",
                sql: "ISJSON([SpecialProperties]) = 1");

            migrationBuilder.AddCheckConstraint(
                name: "CK_ACTIVITY_TYPE_SpecialProperties_Json",
                table: "ACTIVITY_TYPE",
                sql: "ISJSON([SpecialProperties]) = 1");
        }
    }
}
