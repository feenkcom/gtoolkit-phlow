Extension { #name : #GtPhlowTextEditorView }

{ #category : #'*GToolkit-Phlow-Export' }
GtPhlowTextEditorView >> exportedDataWith: anExportStrategy builder: aBuilder [
	^aBuilder exportedTextOf: self
]
