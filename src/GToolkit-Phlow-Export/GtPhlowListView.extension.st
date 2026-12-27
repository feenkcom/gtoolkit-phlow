Extension { #name : #GtPhlowListView }

{ #category : #'*GToolkit-Phlow-Export' }
GtPhlowListView >> exportedDataWith: anExportStrategy builder: aBuilder [
	^aBuilder exportedListOf: self
]
