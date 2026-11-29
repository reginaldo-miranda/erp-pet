using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace ERP.Infrastructure.Data.Migrations
{
    /// <inheritdoc />
    public partial class AddNotaFiscalVendaPdvId : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.AddColumn<int>(
                name: "VendaPdvId",
                table: "NotasFiscais",
                type: "integer",
                nullable: true);

            migrationBuilder.CreateIndex(
                name: "IX_NotasFiscais_VendaPdvId",
                table: "NotasFiscais",
                column: "VendaPdvId");
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropIndex(
                name: "IX_NotasFiscais_VendaPdvId",
                table: "NotasFiscais");

            migrationBuilder.DropColumn(
                name: "VendaPdvId",
                table: "NotasFiscais");
        }
    }
}
