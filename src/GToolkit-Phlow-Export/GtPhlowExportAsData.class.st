"
I export a view as its data when that data is text: the items of a list, columned list, tree or columned tree, or the text of a text view or of a web browser view; I export any other view as a picture.
"
Class {
	#name : #GtPhlowExportAsData,
	#superclass : #GtPhlowExportStrategy,
	#category : #'GToolkit-Phlow-Export'
}

{ #category : #exporting }
GtPhlowExportAsData >> exportedTableOf: aView builder: aBuilder [
	^aBuilder exportedTextTableOf: aView
]

{ #category : #exporting }
GtPhlowExportAsData >> exportedViewOf: aView builder: aBuilder [
	^aView exportTarget exportedDataWith: self builder: aBuilder
]
