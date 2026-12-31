"
I record the exact text and current cursor range of a proposed edit. My start is a zero-based editor cursor position.
"
Class {
	#name : #GtEditorDiffChunk,
	#superclass : #Object,
	#instVars : [
		'start',
		'removedText',
		'proposedText'
	],
	#category : #'GToolkit-Phlow-Diff-UI'
}

{ #category : #'instance creation' }
GtEditorDiffChunk class >> fromChange: aChange [
	| deletion insertion |
	deletion := aChange deletionChange.
	insertion := aChange insertionChange.
	^ self new
		initializeAt: (deletion
				ifNil: [ insertion originalIndex - 1 ]
				ifNotNil: [ deletion startIndex - 1 ])
		removedText: (deletion ifNil: [ '' ] ifNotNil: [ deletion objects ])
		proposedText: (insertion ifNil: [ '' ] ifNotNil: [ insertion objects ])
]

{ #category : #initialization }
GtEditorDiffChunk >> initializeAt: aStart removedText: anOriginalString proposedText: aNewString [
	start := aStart.
	removedText := anOriginalString.
	proposedText := aNewString
]

{ #category : #testing }
GtEditorDiffChunk >> isEmpty [
	^ removedText isEmpty and: [ proposedText isEmpty ]
]

{ #category : #accessing }
GtEditorDiffChunk >> proposedText [
	^ proposedText
]

{ #category : #editing }
GtEditorDiffChunk >> rebaseAfterDeletionAt: anIndex length: aLength [
	anIndex + aLength <= start
		ifTrue: [ self shiftBy: aLength negated.
			^ true ].
	^ anIndex >= self stop
]

{ #category : #editing }
GtEditorDiffChunk >> rebaseAfterInsertionAt: anIndex length: aLength [
	(removedText isEmpty and: [ anIndex = start ]) ifTrue: [ ^ false ].
	anIndex <= start
		ifTrue: [ self shiftBy: aLength.
			^ true ].
	^ anIndex >= self stop
]

{ #category : #accessing }
GtEditorDiffChunk >> removedText [
	^ removedText
]

{ #category : #accessing }
GtEditorDiffChunk >> shiftBy: anOffset [
	start := start + anOffset
]

{ #category : #accessing }
GtEditorDiffChunk >> start [
	^ start
]

{ #category : #accessing }
GtEditorDiffChunk >> stop [
	^ start + removedText size
]
