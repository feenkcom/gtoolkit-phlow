"
I am the state of a {{gtClass:GtPhlowPromiseExecution}} that was not started yet.
"
Class {
	#name : #GtPhlowPromiseExecutionNotStartedState,
	#superclass : #GtPhlowAbstractPromiseExecutionState,
	#category : #'GToolkit-Phlow-Execution'
}

{ #category : #testing }
GtPhlowPromiseExecutionNotStartedState >> isNotStarted [
	^ true
]

{ #category : #accessing }
GtPhlowPromiseExecutionNotStartedState >> label [
	^ 'Not started'
]
