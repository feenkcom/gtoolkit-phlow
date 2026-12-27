"
I am a cell of a columned list column whose cells are elements; I build the element of the cell as the list builds it, so that an exporter can render it as a picture.
"
Class {
	#name : #GtPhlowExportedPictureCell,
	#superclass : #GtPhlowExportedCell,
	#instVars : [
		'column',
		'rowObject',
		'rowIndex',
		'columnIndex'
	],
	#category : #'GToolkit-Phlow-Export'
}

{ #category : #'instance creation' }
GtPhlowExportedPictureCell class >> column: aPhlowColumn rowObject: anObject rowIndex: aRowIndex columnIndex: aColumnIndex [
	^self new
		setColumn: aPhlowColumn
		rowObject: anObject
		rowIndex: aRowIndex
		columnIndex: aColumnIndex
]

{ #category : #visiting }
GtPhlowExportedPictureCell >> acceptVisitor: aVisitor [
	^aVisitor visitExportedPictureCell: self
]

{ #category : #converting }
GtPhlowExportedPictureCell >> asElement [
	"The cell is built as a columned list builds it, inside a container as wide as the column"
	| brickColumn cell |
	brickColumn := BrColumn new.
	column configureColumn: brickColumn.
	cell := (brickColumn cellStencil)
				itemType: nil;
				column: brickColumn;
				columnIndex: columnIndex;
				asElement.
	brickColumn columnWidth applyOn: cell.
	(brickColumn dataBinder)
		cellElement: cell;
		itemObject: rowObject;
		rowObject: rowObject;
		rowIndex: rowIndex;
		rowHolder: nil;
		columnIndex: columnIndex;
		build.
	^(BlElement new)
		layout: BlLinearLayout horizontal;
		constraintsDo: 
				[:c |
				c horizontal exact: self width.
				c vertical fitContent];
		background: Color white;
		addChild: cell;
		yourself
]

{ #category : #views }
GtPhlowExportedPictureCell >> gtPictureFor: aView [
	<gtView>
	^(aView explicit)
		title: 'Picture';
		question: 'Which picture does this cell export?';
		priority: 10;
		stencil: [self asElement]
]

{ #category : #testing }
GtPhlowExportedPictureCell >> isPicture [
	^true
]

{ #category : #printing }
GtPhlowExportedPictureCell >> printOn: aStream [
	aStream nextPutAll: 'picture'
]

{ #category : #accessing }
GtPhlowExportedPictureCell >> rowObject [
	^rowObject
]

{ #category : #initialization }
GtPhlowExportedPictureCell >> setColumn: aPhlowColumn rowObject: anObject rowIndex: aRowIndex columnIndex: aColumnIndex [
	column := aPhlowColumn.
	rowObject := anObject.
	rowIndex := aRowIndex.
	columnIndex := aColumnIndex
]

{ #category : #accessing }
GtPhlowExportedPictureCell >> width [
	^column cellWidth exportCellWidth
]
