class TableFragment {
   elements = {
      table: () => cy.get('table'),
      row: (rowIndex: number) => this.elements.table().find('tr').eq(rowIndex),
      cell: (rowIndex: number, colIndex: number) => this.elements.row(rowIndex).find('td').eq(colIndex),
   };
}

export const table = new TableFragment();
