Extension { #name : #GtPhlowTextView }

{ #category : #'*GToolkit-Phlow-Export' }
GtPhlowTextView >> exportedDataWith: anExportStrategy builder: aBuilder [
	^aBuilder exportedTextOf: self
]
