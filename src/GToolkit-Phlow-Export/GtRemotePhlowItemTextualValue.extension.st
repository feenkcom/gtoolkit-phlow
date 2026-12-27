Extension { #name : #GtRemotePhlowItemTextualValue }

{ #category : #'*GToolkit-Phlow-Export' }
GtRemotePhlowItemTextualValue >> exportedCell [
	^GtPhlowExportedTextCell string: itemText asString
]

{ #category : #'*GToolkit-Phlow-Export' }
GtRemotePhlowItemTextualValue >> exportedCells [
	^{self exportedCell}
]
