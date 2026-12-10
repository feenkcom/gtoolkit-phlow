"
I copy an exception and freeze its context stack, so that it stays usable outside the handler block. I exist so that `GToolkit-Phlow-Filters` does not depend on `GToolkit-Utility-System`.
"
Class {
	#name : #GtFilterExceptionFreezer,
	#superclass : #Object,
	#category : #'GToolkit-Phlow-Filters-Support'
}

{ #category : #freezing }
GtFilterExceptionFreezer class >> freeze: anException [
	^ self new freeze: anException
]

{ #category : #freezing }
GtFilterExceptionFreezer >> freeze: anException [
	| anExceptionCopy |
	anExceptionCopy := anException copy.

	anExceptionCopy signalContext ifNotNil: [ anExceptionCopy freeze ].
	^ anExceptionCopy
]
