"
I am the final state of an execution whose block signalled an error. I keep a frozen copy of the error: its stack can be inspected, not debugged.
"
Class {
	#name : #GtPhlowPromiseExecutionFailedState,
	#superclass : #GtPhlowAbstractPromiseExecutionResultState,
	#instVars : [
		'error'
	],
	#category : #'GToolkit-Phlow-Execution'
}

{ #category : #accessing }
GtPhlowPromiseExecutionFailedState >> error [
	^ error
]

{ #category : #accessing }
GtPhlowPromiseExecutionFailedState >> error: anException [
	error := anException
]

{ #category : #accessing }
GtPhlowPromiseExecutionFailedState >> label [
	^ 'Failed'
]

{ #category : #accessing }
GtPhlowPromiseExecutionFailedState >> result [
	^ error
]

{ #category : #accessing }
GtPhlowPromiseExecutionFailedState >> resultDescription [
	^ error description
]
