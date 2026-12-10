Class {
	#name : #GtPhlowExceptionFreezer,
	#superclass : #Object,
	#category : #'GToolkit-Phlow-Convenience and Utilities'
}

{ #category : #exceptions }
GtPhlowExceptionFreezer class >> freeze: anException [
	^ self new freeze: anException
]

{ #category : #exceptions }
GtPhlowExceptionFreezer >> freeze: anException [
	| anExceptionCopy |
	anExceptionCopy := anException copy.

	anExceptionCopy signalContext ifNotNil: [ anExceptionCopy freeze ].
	^ anExceptionCopy
]
