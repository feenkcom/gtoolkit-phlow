"
I am a final state of a {{gtClass:GtPhlowPromiseExecution}}: a finished execution does not change its state again. Without a result, its pane shows an inspector on it, named Execution ({{gtMethod:GtPhlowAbstractPromiseExecutionFinishedState>>executionInspectorToolFor:}}).
"
Class {
	#name : #GtPhlowAbstractPromiseExecutionFinishedState,
	#superclass : #GtPhlowAbstractPromiseExecutionState,
	#category : #'GToolkit-Phlow-Execution'
}

{ #category : #tools }
GtPhlowAbstractPromiseExecutionFinishedState >> compositeToolFor: anExecution [
	^ GtPhlowCompositeTool new
		addTool: (self executionInspectorToolFor: anExecution);
		yourself
]

{ #category : #tools }
GtPhlowAbstractPromiseExecutionFinishedState >> executionInspectorToolFor: anExecution [
	"A finished execution does not change any more: an inspector shows it, as the other objects"
	^ (GtPhlowTool default object: anExecution)
		name: 'Execution';
		withLabelAndIconAptitude;
		yourself
]

{ #category : #testing }
GtPhlowAbstractPromiseExecutionFinishedState >> isFinished [
	^ true
]
