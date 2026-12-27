"
I visit exported views, so that an exporter writes each kind of view in its own format. An exporter is a subclass of me; one that has no own format for a kind of view inherits the format of a more general kind.
"
Class {
	#name : #GtPhlowExportedViewVisitor,
	#superclass : #Object,
	#category : #'GToolkit-Phlow-Export'
}

{ #category : #visiting }
GtPhlowExportedViewVisitor >> visit: anExportedView [
	^anExportedView acceptVisitor: self
]

{ #category : #visiting }
GtPhlowExportedViewVisitor >> visitExportedColumnedTree: anExportedColumnedTree [
	"A visitor that has no own form for columns writes a columned tree as a tree"
	^self visitExportedTree: anExportedColumnedTree
]

{ #category : #visiting }
GtPhlowExportedViewVisitor >> visitExportedFailure: anExportedFailure [
	^self visitExportedPicture: anExportedFailure
]

{ #category : #visiting }
GtPhlowExportedViewVisitor >> visitExportedList: anExportedList [
	^self subclassResponsibility
]

{ #category : #visiting }
GtPhlowExportedViewVisitor >> visitExportedPicture: anExportedPicture [
	^self subclassResponsibility
]

{ #category : #visiting }
GtPhlowExportedViewVisitor >> visitExportedTable: anExportedTable [
	^self subclassResponsibility
]

{ #category : #visiting }
GtPhlowExportedViewVisitor >> visitExportedText: anExportedText [
	^self subclassResponsibility
]

{ #category : #visiting }
GtPhlowExportedViewVisitor >> visitExportedTree: anExportedTree [
	^self subclassResponsibility
]
