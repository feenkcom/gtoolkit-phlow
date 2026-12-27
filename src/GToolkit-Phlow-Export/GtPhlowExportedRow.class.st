"
I am one exported row of a columned list: one cell per column, with the titles of the columns, so that a row can be inspected on its own.
"
Class {
	#name : #GtPhlowExportedRow,
	#superclass : #Object,
	#instVars : [
		'columnTitles',
		'cells'
	],
	#category : #'GToolkit-Phlow-Export'
}

{ #category : #'instance creation' }
GtPhlowExportedRow class >> columnTitles: aTitleCollection cells: aCellCollection [
	^self new setColumnTitles: aTitleCollection cells: aCellCollection
]

{ #category : #accessing }
GtPhlowExportedRow >> cells [
	"One cell per column"
	^cells
]

{ #category : #accessing }
GtPhlowExportedRow >> columnTitles [
	^columnTitles
]

{ #category : #views }
GtPhlowExportedRow >> gtCellsFor: aView [
	<gtView>
	^(aView columnedList)
		title: 'Cells';
		question: 'Which cell does each column of this row export?';
		priority: 10;
		items: [columnTitles with: cells collect: [:title :cell | title -> cell]];
		column: 'Column'
			text: [:each | each key]
			width: 160;
		column: 'Cell' text: [:each | each value printString];
		send: [:each | each value]
]

{ #category : #testing }
GtPhlowExportedRow >> hasPictureCells [
	^cells anySatisfy: [:each | each isPicture]
]

{ #category : #printing }
GtPhlowExportedRow >> printOn: aStream [
	cells do: [:each | aStream print: each]
		separatedBy: [aStream nextPutAll: ' · ']
]

{ #category : #initialization }
GtPhlowExportedRow >> setColumnTitles: aTitleCollection cells: aCellCollection [
	columnTitles := aTitleCollection asArray.
	cells := aCellCollection asArray
]
