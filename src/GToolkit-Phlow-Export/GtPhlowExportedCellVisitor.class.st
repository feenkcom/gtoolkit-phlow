"
I visit the cells of exported views, so that an exporter writes each kind of cell in its own format.
"
Class {
	#name : #GtPhlowExportedCellVisitor,
	#superclass : #Object,
	#category : #'GToolkit-Phlow-Export'
}

{ #category : #visiting }
GtPhlowExportedCellVisitor >> visit: anExportedCell [
	^anExportedCell acceptVisitor: self
]

{ #category : #visiting }
GtPhlowExportedCellVisitor >> visitExportedErrorCell: anExportedErrorCell [
	^self subclassResponsibility
]

{ #category : #visiting }
GtPhlowExportedCellVisitor >> visitExportedPictureCell: anExportedPictureCell [
	^self subclassResponsibility
]

{ #category : #visiting }
GtPhlowExportedCellVisitor >> visitExportedTextCell: anExportedTextCell [
	^self subclassResponsibility
]
