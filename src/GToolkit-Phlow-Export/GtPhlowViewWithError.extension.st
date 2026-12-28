Extension { #name : #GtPhlowViewWithError }

{ #category : #'*GToolkit-Phlow-Export' }
GtPhlowViewWithError >> exportedDataWith: anExportStrategy builder: aBuilder [
	^aBuilder exportedFailureOf: self error: self exception
]
