Extension { #name : #GtRemotePhlowItemErrorValue }

{ #category : #'*GToolkit-Phlow-Export' }
GtRemotePhlowItemErrorValue >> exportedCell [
	^GtPhlowExportedErrorCell string: itemText asString
]
