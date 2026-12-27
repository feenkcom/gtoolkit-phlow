"
I am one cell of an exported list, table or tree; a GtPhlowExportedCellVisitor writes me in its format.
"
Class {
	#name : #GtPhlowExportedCell,
	#superclass : #Object,
	#category : #'GToolkit-Phlow-Export'
}

{ #category : #visiting }
GtPhlowExportedCell >> acceptVisitor: aVisitor [
	^self subclassResponsibility
]

{ #category : #testing }
GtPhlowExportedCell >> isPicture [
	^false
]
