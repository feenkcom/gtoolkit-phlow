"
I export a list, columned list, tree, columned tree or text view as its data when its items are text, and any other view as a picture.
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
