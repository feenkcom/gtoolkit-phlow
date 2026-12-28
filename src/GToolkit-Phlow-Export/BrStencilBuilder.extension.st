Extension { #name : #BrStencilBuilder }

{ #category : #'*GToolkit-Phlow-Export' }
BrStencilBuilder >> exportedDataOf: aView builder: aBuilder [
	"A stencil that builds elements has no data to export"
	^aBuilder exportedPictureOfViewWithoutData: aView
]
