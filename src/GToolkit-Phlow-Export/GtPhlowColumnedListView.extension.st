Extension { #name : #GtPhlowColumnedListView }

{ #category : #'*GToolkit-Phlow-Export' }
GtPhlowColumnedListView >> exportedDataWith: anExportStrategy builder: aBuilder [
	^self columns
		ifEmpty: [aBuilder exportedPictureOf: self reason: 'it has no columns']
		ifNotEmpty: [anExportStrategy exportedTableOf: self builder: aBuilder]
]
