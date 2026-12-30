"
I am the state of a {{gtClass:GtPhlowPromiseExecution}} whose block runs in a worker.
"
Class {
	#name : #GtPhlowPromiseExecutionRunningState,
	#superclass : #GtPhlowAbstractPromiseExecutionState,
	#category : #'GToolkit-Phlow-Execution'
}

{ #category : #testing }
GtPhlowPromiseExecutionRunningState >> isRunning [
	^ true
]

{ #category : #accessing }
GtPhlowPromiseExecutionRunningState >> label [
	^ 'Running'
]
