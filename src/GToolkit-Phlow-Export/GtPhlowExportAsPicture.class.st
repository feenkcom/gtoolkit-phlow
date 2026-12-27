"
I export every view as a picture, as exporters do by default.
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
