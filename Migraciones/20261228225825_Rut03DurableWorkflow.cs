using System;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Hub.Migrations.Migraciones
{
    /// <inheritdoc />
    public partial class Rut03DurableWorkflow : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.CreateTable(
                name: "ROUTE_ASSIGNMENT_PREVIEW",
                columns: table => new
                {
                    Id = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    ActorId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    RouteVersionId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    CreatedAtUtc = table.Column<DateTimeOffset>(type: "datetimeoffset", nullable: false),
                    IsInvalidated = table.Column<bool>(type: "bit", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_ROUTE_ASSIGNMENT_PREVIEW", x => x.Id);
                    table.UniqueConstraint("AK_ROUTE_ASSIGNMENT_PREVIEW_Id_ActorId", x => new { x.Id, x.ActorId });
                    table.ForeignKey(
                        name: "FK_ROUTE_ASSIGNMENT_PREVIEW_APP_USER_ActorId",
                        column: x => x.ActorId,
                        principalTable: "APP_USER",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Restrict);
                    table.ForeignKey(
                        name: "FK_ROUTE_ASSIGNMENT_PREVIEW_ROUTE_VERSION_RouteVersionId",
                        column: x => x.RouteVersionId,
                        principalTable: "ROUTE_VERSION",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Restrict);
                });

            migrationBuilder.CreateTable(
                name: "ROUTE_ASSIGNMENT_OPERATION",
                columns: table => new
                {
                    Id = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    PreviewId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    ActorId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    KeyHash = table.Column<byte[]>(type: "binary(32)", nullable: false),
                    IdempotencyKey = table.Column<string>(type: "nvarchar(max)", nullable: false),
                    RequestFingerprint = table.Column<string>(type: "nvarchar(max)", nullable: false),
                    Status = table.Column<int>(type: "int", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_ROUTE_ASSIGNMENT_OPERATION", x => x.Id);
                    table.UniqueConstraint("AK_ROUTE_ASSIGNMENT_OPERATION_Id_PreviewId", x => new { x.Id, x.PreviewId });
                    table.CheckConstraint("CK_ROUTE_ASSIGNMENT_OPERATION_Status", "[Status] IN (0, 1)");
                    table.ForeignKey(
                        name: "FK_ROUTE_ASSIGNMENT_OPERATION_ROUTE_ASSIGNMENT_PREVIEW_PreviewId_ActorId",
                        columns: x => new { x.PreviewId, x.ActorId },
                        principalTable: "ROUTE_ASSIGNMENT_PREVIEW",
                        principalColumns: new[] { "Id", "ActorId" },
                        onDelete: ReferentialAction.Restrict);
                });

            migrationBuilder.CreateTable(
                name: "ROUTE_ASSIGNMENT_PREVIEW_BUSINESS",
                columns: table => new
                {
                    PreviewId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    StudentId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    DraftJson = table.Column<string>(type: "nvarchar(max)", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_ROUTE_ASSIGNMENT_PREVIEW_BUSINESS", x => new { x.PreviewId, x.StudentId });
                    table.CheckConstraint("CK_ROUTE_PREVIEW_BUSINESS_Json", "ISJSON([DraftJson]) = 1");
                    table.ForeignKey(
                        name: "FK_ROUTE_ASSIGNMENT_PREVIEW_BUSINESS_ROUTE_ASSIGNMENT_PREVIEW_PreviewId",
                        column: x => x.PreviewId,
                        principalTable: "ROUTE_ASSIGNMENT_PREVIEW",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Restrict);
                    table.ForeignKey(
                        name: "FK_ROUTE_ASSIGNMENT_PREVIEW_BUSINESS_STUDENT_StudentId",
                        column: x => x.StudentId,
                        principalTable: "STUDENT",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Restrict);
                });

            migrationBuilder.CreateTable(
                name: "ROUTE_ASSIGNMENT_OPERATION_ITEM",
                columns: table => new
                {
                    OperationId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    StudentId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    PreviewId = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    Status = table.Column<int>(type: "int", nullable: false),
                    Code = table.Column<string>(type: "nvarchar(max)", nullable: true),
                    Message = table.Column<string>(type: "nvarchar(max)", nullable: true)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_ROUTE_ASSIGNMENT_OPERATION_ITEM", x => new { x.OperationId, x.StudentId });
                    table.CheckConstraint("CK_ROUTE_OPERATION_ITEM_Result", "([Status] = 0 AND [Code] IS NULL AND [Message] IS NULL) OR ([Status] <> 0 AND [Code] IS NOT NULL AND [Message] IS NOT NULL)");
                    table.CheckConstraint("CK_ROUTE_OPERATION_ITEM_Status", "[Status] IN (0, 1, 2, 3, 4)");
                    table.ForeignKey(
                        name: "FK_ROUTE_ASSIGNMENT_OPERATION_ITEM_ROUTE_ASSIGNMENT_OPERATION_OperationId_PreviewId",
                        columns: x => new { x.OperationId, x.PreviewId },
                        principalTable: "ROUTE_ASSIGNMENT_OPERATION",
                        principalColumns: new[] { "Id", "PreviewId" },
                        onDelete: ReferentialAction.Restrict);
                    table.ForeignKey(
                        name: "FK_ROUTE_ASSIGNMENT_OPERATION_ITEM_ROUTE_ASSIGNMENT_PREVIEW_BUSINESS_PreviewId_StudentId",
                        columns: x => new { x.PreviewId, x.StudentId },
                        principalTable: "ROUTE_ASSIGNMENT_PREVIEW_BUSINESS",
                        principalColumns: new[] { "PreviewId", "StudentId" },
                        onDelete: ReferentialAction.Restrict);
                });

            migrationBuilder.CreateIndex(
                name: "IX_ROUTE_ASSIGNMENT_OPERATION_PreviewId_ActorId",
                table: "ROUTE_ASSIGNMENT_OPERATION",
                columns: new[] { "PreviewId", "ActorId" });

            migrationBuilder.CreateIndex(
                name: "IX_ROUTE_OPERATION_Actor_KeyHash",
                table: "ROUTE_ASSIGNMENT_OPERATION",
                columns: new[] { "ActorId", "KeyHash" });

            migrationBuilder.CreateIndex(
                name: "IX_ROUTE_ASSIGNMENT_OPERATION_ITEM_OperationId_PreviewId",
                table: "ROUTE_ASSIGNMENT_OPERATION_ITEM",
                columns: new[] { "OperationId", "PreviewId" });

            migrationBuilder.CreateIndex(
                name: "IX_ROUTE_ASSIGNMENT_OPERATION_ITEM_PreviewId_StudentId",
                table: "ROUTE_ASSIGNMENT_OPERATION_ITEM",
                columns: new[] { "PreviewId", "StudentId" });

            migrationBuilder.CreateIndex(
                name: "IX_ROUTE_ASSIGNMENT_PREVIEW_ActorId",
                table: "ROUTE_ASSIGNMENT_PREVIEW",
                column: "ActorId");

            migrationBuilder.CreateIndex(
                name: "IX_ROUTE_ASSIGNMENT_PREVIEW_RouteVersionId",
                table: "ROUTE_ASSIGNMENT_PREVIEW",
                column: "RouteVersionId");

            migrationBuilder.CreateIndex(
                name: "IX_ROUTE_ASSIGNMENT_PREVIEW_BUSINESS_StudentId",
                table: "ROUTE_ASSIGNMENT_PREVIEW_BUSINESS",
                column: "StudentId");
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropTable(
                name: "ROUTE_ASSIGNMENT_OPERATION_ITEM");

            migrationBuilder.DropTable(
                name: "ROUTE_ASSIGNMENT_OPERATION");

            migrationBuilder.DropTable(
                name: "ROUTE_ASSIGNMENT_PREVIEW_BUSINESS");

            migrationBuilder.DropTable(
                name: "ROUTE_ASSIGNMENT_PREVIEW");
        }
    }
}
