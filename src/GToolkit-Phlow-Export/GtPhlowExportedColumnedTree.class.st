"
I am the exported nodes of a columned tree view, with its column titles, so that an exporter can show the columns of my nodes in line.
"
Class {
	#name : #GtPhlowExportedColumnedTree,
	#superclass : #GtPhlowExportedTree,
	#instVars : [
		'columnTitles'
	],
	#category : #'GToolkit-Phlow-Export'
}

{ #category : #'instance creation' }
GtPhlowExportedColumnedTree class >> columnTitles: aCollection [
	^self new setColumnTitles: aCollection
]

{ #category : #visiting }
GtPhlowExportedColumnedTree >> acceptVisitor: aVisitor [
	^aVisitor visitExportedColumnedTree: self
]

{ #category : #accessing }
GtPhlowExportedColumnedTree >> columnTitles [
	^columnTitles
]

{ #category : #initialization }
GtPhlowExportedColumnedTree >> setColumnTitles: aCollection [
	columnTitles := aCollection asArray
]
