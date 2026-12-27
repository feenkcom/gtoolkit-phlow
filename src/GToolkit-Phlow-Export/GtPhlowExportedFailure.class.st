"
I am a view that failed while it was exported. I am shown as a picture, which shows the error as GT does, and an exporter can report me.
"
Class {
	#name : #GtPhlowExportedFailure,
	#superclass : #GtPhlowExportedPicture,
	#category : #'GToolkit-Phlow-Export'
}

{ #category : #visiting }
GtPhlowExportedFailure >> acceptVisitor: aVisitor [
	^aVisitor visitExportedFailure: self
]
