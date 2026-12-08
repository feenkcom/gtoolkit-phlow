Class {
	#name : #GtPhlowErrorFreezer,
	#superclass : #Object,
	#category : #'GToolkit-Phlow-Convenience and Utilities'
}

{ #category : #exceptions }
GtPhlowErrorFreezer class >> freeze: anException [
	^ self new freeze: anException
]

{ #category : #exceptions }
GtPhlowErrorFreezer >> freeze: anException [
	| anExceptionCopy |
	anExceptionCopy := anException copy.

	anExceptionCopy signalContext ifNotNil: [ anExceptionCopy freeze ].
	^ anExceptionCopy
]
