using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Hub.Migrations.Migraciones
{
    /// <inheritdoc />
    public partial class Seg01ClosedSyncCapability : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.CreateTable(
                name: "ACTIVITY_SYNC_CAPABILITY",
                columns: table => new
                {
                    Id = table.Column<int>(type: "int", nullable: false),
                    State = table.Column<int>(type: "int", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_ACTIVITY_SYNC_CAPABILITY", x => x.Id);
                    table.CheckConstraint("CK_ACTIVITY_SYNC_CAPABILITY_Singleton", "[Id] = 1");
                    table.CheckConstraint("CK_ACTIVITY_SYNC_CAPABILITY_State", "[State] IN (0, 1, 2, 3)");
                });
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropTable(
                name: "ACTIVITY_SYNC_CAPABILITY");
        }
    }
}
