Extension { #name : #GtPhlowColumn }

{ #category : #'*GToolkit-Phlow-Export' }
GtPhlowColumn >> exportsTextCells [
	"A column that GT can show declaratively computes text, any other column elements"
	^self canBeForGtDeclarativeView
]
