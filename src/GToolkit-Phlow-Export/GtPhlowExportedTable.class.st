"
I am the exported rows of a columned list, each a GtPhlowExportedRow, with the column titles and the number of rows the view has.
"
Class {
	#name : #GtPhlowExportedTable,
	#superclass : #GtPhlowExportedView,
	#instVars : [
		'columnTitles',
		'rows',
		'totalCount'
	],
	#category : #'GToolkit-Phlow-Export'
}

{ #category : #'instance creation' }
GtPhlowExportedTable class >> columnTitles: aCollection rows: aRowCollection totalCount: anInteger [
	^self new
		setColumnTitles: aCollection
		rows: aRowCollection
		totalCount: anInteger
]

{ #category : #visiting }
GtPhlowExportedTable >> acceptVisitor: aVisitor [
	^aVisitor visitExportedTable: self
]

{ #category : #accessing }
GtPhlowExportedTable >> columnTitles [
	^columnTitles
]

{ #category : #accessing }
GtPhlowExportedTable >> description [
	^(self hasPictureCells
		ifTrue: ['table with pictures of ']
		ifFalse: ['table of ']) , rows size printString
		, ' of ' , totalCount printString
		, ' rows'
]

{ #category : #views }
GtPhlowExportedTable >> gtContentFor: aView [
	<gtView>
	| table |
	table := (aView columnedList)
				title: 'Content';
				question: 'Which rows of the view are exported?';
				priority: 10;
				items: [rows].
	columnTitles doWithIndex: 
			[:each :index |
			table column: each text: [:row | (row cells at: index) printString]].
	^table
]

{ #category : #views }
GtPhlowExportedTable >> gtRowsFor: aView [
	<gtView>
	^(aView columnedList)
		title: 'Rows';
		question: 'Which rows are exported, each as a row object with its cells?';
		priority: 20;
		items: [rows withIndexCollect: [:row :index | index -> row]];
		column: 'Row'
			text: [:each | each key]
			width: 50;
		column: 'Cells' text: [:each | each value printString];
		send: [:each | each value]
]

{ #category : #testing }
GtPhlowExportedTable >> hasPictureCells [
	^rows anySatisfy: [:each | each hasPictureCells]
]

{ #category : #testing }
GtPhlowExportedTable >> isTruncated [
	^rows size < totalCount
]

{ #category : #accessing }
GtPhlowExportedTable >> rows [
	"One row per exported row of the view"
	^rows
]

{ #category : #initialization }
GtPhlowExportedTable >> setColumnTitles: aCollection rows: aRowCollection totalCount: anInteger [
	columnTitles := aCollection asArray.
	rows := aRowCollection asArray.
	totalCount := anInteger
]

{ #category : #accessing }
GtPhlowExportedTable >> totalCount [
	"The number of rows of the view, of which the first ones are exported"
	^totalCount
]
