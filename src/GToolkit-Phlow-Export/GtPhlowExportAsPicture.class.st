"
I export every view as a picture, also a view that has data.
"
Class {
	#name : #GtPhlowExportAsPicture,
	#superclass : #GtPhlowExportStrategy,
	#category : #'GToolkit-Phlow-Export'
}

{ #category : #exporting }
GtPhlowExportAsPicture >> exportedViewOf: aView builder: aBuilder [
	^aBuilder exportedPictureOf: aView reason: 'exported as a picture'
]
