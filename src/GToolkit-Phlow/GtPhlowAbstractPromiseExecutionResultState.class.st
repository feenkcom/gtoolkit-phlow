"
I am the final state of an execution with a result, a value or an error. Its pane shows the tools of the result, followed by the inspector on the execution.
"
Class {
	#name : #GtPhlowAbstractPromiseExecutionResultState,
	#superclass : #GtPhlowAbstractPromiseExecutionFinishedState,
	#category : #'GToolkit-Phlow-Execution'
}

{ #category : #tools }
GtPhlowAbstractPromiseExecutionResultState >> compositeToolFor: anExecution [
	| aCompositeTool |
	aCompositeTool := GtPhlowCompositeTool new.
	self result gtDefaultInspectorTool
		simpleToolsDo: [ :eachTool | aCompositeTool addTool: eachTool ].
	(self showsExecutionToolFor: anExecution)
		ifTrue: [ aCompositeTool addTool: (self executionInspectorToolFor: anExecution) ].
	^ aCompositeTool
]

{ #category : #accessing }
GtPhlowAbstractPromiseExecutionResultState >> result [
	^ self subclassResponsibility
]

{ #category : #private }
GtPhlowAbstractPromiseExecutionResultState >> showsExecutionToolFor: anExecution [
	^ true
]
