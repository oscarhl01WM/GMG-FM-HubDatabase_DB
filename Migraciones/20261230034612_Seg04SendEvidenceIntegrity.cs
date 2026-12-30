using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Hub.Migrations.Migraciones
{
    /// <inheritdoc />
    public partial class Seg04SendEvidenceIntegrity : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropForeignKey(
                name: "FK_ACTIVITY_SEND_ASSIGNMENT_BARRIER_ACTIVITY_SEND_REQUEST_OperationId",
                table: "ACTIVITY_SEND_ASSIGNMENT_BARRIER");

            migrationBuilder.DropForeignKey(
                name: "FK_ACTIVITY_SEND_EVIDENCE_ACTIVITY_SEND_REQUEST_OperationId",
                table: "ACTIVITY_SEND_EVIDENCE");

            migrationBuilder.AddUniqueConstraint(
                name: "AK_ACTIVITY_SEND_REQUEST_OperationId_AssignmentId",
                table: "ACTIVITY_SEND_REQUEST",
                columns: new[] { "OperationId", "AssignmentId" });

            migrationBuilder.AddUniqueConstraint(
                name: "AK_ACTIVITY_SEND_REQUEST_OperationId_AssignmentId_ResultVersion",
                table: "ACTIVITY_SEND_REQUEST",
                columns: new[] { "OperationId", "AssignmentId", "ResultVersion" });

            migrationBuilder.CreateIndex(
                name: "IX_ACTIVITY_SEND_EVIDENCE_OperationId_AssignmentId_ResultVersion",
                table: "ACTIVITY_SEND_EVIDENCE",
                columns: new[] { "OperationId", "AssignmentId", "ResultVersion" });

            migrationBuilder.CreateIndex(
                name: "IX_ACTIVITY_SEND_ASSIGNMENT_BARRIER_OperationId_AssignmentId",
                table: "ACTIVITY_SEND_ASSIGNMENT_BARRIER",
                columns: new[] { "OperationId", "AssignmentId" });

            migrationBuilder.AddForeignKey(
                name: "FK_ACTIVITY_SEND_ASSIGNMENT_BARRIER_ACTIVITY_SEND_REQUEST_OperationId_AssignmentId",
                table: "ACTIVITY_SEND_ASSIGNMENT_BARRIER",
                columns: new[] { "OperationId", "AssignmentId" },
                principalTable: "ACTIVITY_SEND_REQUEST",
                principalColumns: new[] { "OperationId", "AssignmentId" },
                onDelete: ReferentialAction.Restrict);

            migrationBuilder.AddForeignKey(
                name: "FK_ACTIVITY_SEND_EVIDENCE_ACTIVITY_SEND_REQUEST_OperationId_AssignmentId_ResultVersion",
                table: "ACTIVITY_SEND_EVIDENCE",
                columns: new[] { "OperationId", "AssignmentId", "ResultVersion" },
                principalTable: "ACTIVITY_SEND_REQUEST",
                principalColumns: new[] { "OperationId", "AssignmentId", "ResultVersion" },
                onDelete: ReferentialAction.Restrict);
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropForeignKey(
                name: "FK_ACTIVITY_SEND_ASSIGNMENT_BARRIER_ACTIVITY_SEND_REQUEST_OperationId_AssignmentId",
                table: "ACTIVITY_SEND_ASSIGNMENT_BARRIER");

            migrationBuilder.DropForeignKey(
                name: "FK_ACTIVITY_SEND_EVIDENCE_ACTIVITY_SEND_REQUEST_OperationId_AssignmentId_ResultVersion",
                table: "ACTIVITY_SEND_EVIDENCE");

            migrationBuilder.DropUniqueConstraint(
                name: "AK_ACTIVITY_SEND_REQUEST_OperationId_AssignmentId",
                table: "ACTIVITY_SEND_REQUEST");

            migrationBuilder.DropUniqueConstraint(
                name: "AK_ACTIVITY_SEND_REQUEST_OperationId_AssignmentId_ResultVersion",
                table: "ACTIVITY_SEND_REQUEST");

            migrationBuilder.DropIndex(
                name: "IX_ACTIVITY_SEND_EVIDENCE_OperationId_AssignmentId_ResultVersion",
                table: "ACTIVITY_SEND_EVIDENCE");

            migrationBuilder.DropIndex(
                name: "IX_ACTIVITY_SEND_ASSIGNMENT_BARRIER_OperationId_AssignmentId",
                table: "ACTIVITY_SEND_ASSIGNMENT_BARRIER");

            migrationBuilder.AddForeignKey(
                name: "FK_ACTIVITY_SEND_ASSIGNMENT_BARRIER_ACTIVITY_SEND_REQUEST_OperationId",
                table: "ACTIVITY_SEND_ASSIGNMENT_BARRIER",
                column: "OperationId",
                principalTable: "ACTIVITY_SEND_REQUEST",
                principalColumn: "OperationId",
                onDelete: ReferentialAction.Restrict);

            migrationBuilder.AddForeignKey(
                name: "FK_ACTIVITY_SEND_EVIDENCE_ACTIVITY_SEND_REQUEST_OperationId",
                table: "ACTIVITY_SEND_EVIDENCE",
                column: "OperationId",
                principalTable: "ACTIVITY_SEND_REQUEST",
                principalColumn: "OperationId",
                onDelete: ReferentialAction.Restrict);
        }
    }
}
