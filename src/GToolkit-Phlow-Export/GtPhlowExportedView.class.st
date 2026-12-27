"
I am the content of a Phlow view, independent of any output format, so that exporters can write it as Markdown, HTML or other formats through a GtPhlowExportedViewVisitor.
"
Class {
	#name : #GtPhlowExportedView,
	#superclass : #Object,
	#category : #'GToolkit-Phlow-Export'
}

{ #category : #visiting }
GtPhlowExportedView >> acceptVisitor: aVisitor [
	^self subclassResponsibility
]

{ #category : #accessing }
GtPhlowExportedView >> description [
	"What the view is exported as, for people reading views and reports"
	^self subclassResponsibility
]

{ #category : #testing }
GtPhlowExportedView >> isPicture [
	^false
]

{ #category : #printing }
GtPhlowExportedView >> printOn: aStream [
	aStream nextPutAll: self description
]
