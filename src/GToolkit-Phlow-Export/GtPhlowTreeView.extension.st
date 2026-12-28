Extension { #name : #GtPhlowTreeView }

{ #category : #'*GToolkit-Phlow-Export' }
GtPhlowTreeView >> exportedDataWith: anExportStrategy builder: aBuilder [
	^aBuilder exportedTreeOf: self
]
