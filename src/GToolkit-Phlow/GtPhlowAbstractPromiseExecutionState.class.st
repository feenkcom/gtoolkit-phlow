"
I am the state of a {{gtClass:GtPhlowPromiseExecution}}. I answer the tools of its pane ({{gtMethod:GtPhlowAbstractPromiseExecutionState>>compositeToolFor:}}): before it finished, a {{gtClass:GtPhlowPromiseExecutionTool}} and an inspector.
"
Class {
	#name : #GtPhlowAbstractPromiseExecutionState,
	#superclass : #Object,
	#category : #'GToolkit-Phlow-Execution'
}

{ #category : #tools }
GtPhlowAbstractPromiseExecutionState >> compositeToolFor: anExecution [
	^ GtPhlowCompositeTool new
		addTool: (GtPhlowPromiseExecutionTool execution: anExecution);
		addTool: (GtPhlowTool default object: anExecution);
		yourself
]

{ #category : #testing }
GtPhlowAbstractPromiseExecutionState >> isFinished [
	^ false
]

{ #category : #testing }
GtPhlowAbstractPromiseExecutionState >> isNotStarted [
	^ false
]

{ #category : #testing }
GtPhlowAbstractPromiseExecutionState >> isRunning [
	^ false
]

{ #category : #accessing }
GtPhlowAbstractPromiseExecutionState >> label [
	^ self subclassResponsibility
]

{ #category : #printing }
GtPhlowAbstractPromiseExecutionState >> printOn: aStream [
	aStream nextPutAll: self label
]

{ #category : #accessing }
GtPhlowAbstractPromiseExecutionState >> result [
	"Answer the value or the error of the execution, or nil while it has none"
	^ nil
]

{ #category : #accessing }
GtPhlowAbstractPromiseExecutionState >> resultDescription [
	^ '-'
]
