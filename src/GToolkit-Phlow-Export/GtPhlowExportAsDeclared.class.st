"
I export each view with the strategy it declares in its view method (exportAsPicture, exportAsData, exportAsDataWithPictures); a view that declares nothing is exported as data.
"
Class {
	#name : #GtPhlowExportAsDeclared,
	#superclass : #GtPhlowExportStrategy,
	#category : #'GToolkit-Phlow-Export'
}

{ #category : #exporting }
GtPhlowExportAsDeclared >> exportedViewOf: aView builder: aBuilder [
	^aView exportedViewAsDeclaredWith: aBuilder
]
