Extension { #name : #GtRemotePhlowRowValue }

{ #category : #'*GToolkit-Phlow-Export' }
GtRemotePhlowRowValue >> exportedCells [
	^columnValues asArray collect: [:each | each exportedCell]
]
