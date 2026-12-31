"
I mark the existing text covered by one pending proposal. My identity keeps my highlight independent of existing text styles and other proposal highlights.
"
Class {
	#name : #GtEditorDiffProposalRemovalAttribute,
	#superclass : #BlTextUnderlayAttribute,
	#category : #'GToolkit-Phlow-Diff-UI'
}

{ #category : #comparing }
GtEditorDiffProposalRemovalAttribute >> equals: anotherAttribute [
	^ self == anotherAttribute
]

{ #category : #testing }
GtEditorDiffProposalRemovalAttribute >> mayHaveExternalReferences [
	^ true
]

{ #category : #comparing }
GtEditorDiffProposalRemovalAttribute >> type [
	^ self
]
