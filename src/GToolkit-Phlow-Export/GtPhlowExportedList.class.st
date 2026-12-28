"
I am the exported items of a list view, one cell each, and the number of items the view has.
"
Class {
	#name : #GtPhlowExportedList,
	#superclass : #GtPhlowExportedView,
	#instVars : [
		'cells',
		'totalCount'
	],
	#category : #'GToolkit-Phlow-Export'
}

{ #category : #'instance creation' }
GtPhlowExportedList class >> cells: aCollection totalCount: anInteger [
	^self new setCells: aCollection totalCount: anInteger
]

{ #category : #visiting }
GtPhlowExportedList >> acceptVisitor: aVisitor [
	^aVisitor visitExportedList: self
]

{ #category : #accessing }
GtPhlowExportedList >> cells [
	^cells
]

{ #category : #accessing }
GtPhlowExportedList >> description [
	^'list of ' , cells size printString , ' of ' , totalCount printString
		, ' items'
]

{ #category : #views }
GtPhlowExportedList >> gtContentFor: aView [
	<gtView>
	^(aView list)
		title: 'Content';
		question: 'Which items of the view are exported?';
		priority: 10;
		items: [cells];
		itemText: [:each | each printString]
]

{ #category : #testing }
GtPhlowExportedList >> isTruncated [
	^cells size < totalCount
]

{ #category : #initialization }
GtPhlowExportedList >> setCells: aCollection totalCount: anInteger [
	cells := aCollection asArray.
	totalCount := anInteger
]

{ #category : #accessing }
GtPhlowExportedList >> totalCount [
	"The number of items of the view, of which the first ones are exported"
	^totalCount
]
