Extension { #name : #GtPhlowExplicitView }

{ #category : #'*GToolkit-Phlow-Export' }
GtPhlowExplicitView >> exportedDataWith: anExportStrategy builder: aBuilder [
	"What my stencil shows decides how I am exported"
	^stencilBuilder exportedDataOf: self builder: aBuilder
]
