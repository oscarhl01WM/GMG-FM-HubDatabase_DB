using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Hub.Migrations.Migraciones
{
    /// <inheritdoc />
    public partial class Seg01InitializeSyncCapability : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.Sql("""
                IF NOT EXISTS (SELECT 1 FROM [ACTIVITY_SYNC_CAPABILITY] WITH (UPDLOCK, HOLDLOCK) WHERE [Id] = 1)
                    INSERT INTO [ACTIVITY_SYNC_CAPABILITY] ([Id], [State]) VALUES (1, 1);
                """);
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            // No eliminar una fila que puede contener estado y evidencia posteriores.
        }
    }
}
