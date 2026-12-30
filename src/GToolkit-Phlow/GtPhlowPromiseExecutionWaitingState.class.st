"
I am the state of a {{gtClass:GtPhlowPromiseExecution}} whose future waits for a worker.
"
Class {
	#name : #GtPhlowPromiseExecutionWaitingState,
	#superclass : #GtPhlowAbstractPromiseExecutionState,
	#category : #'GToolkit-Phlow-Execution'
}

{ #category : #accessing }
GtPhlowPromiseExecutionWaitingState >> label [
	^ 'Waiting for a worker'
]
