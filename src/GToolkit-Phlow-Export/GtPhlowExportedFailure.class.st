"
I am a view that failed, while it was built or while it was exported, with the error message as my reason. I am shown as a picture, which shows the error as GT does, and an exporter can report me.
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
