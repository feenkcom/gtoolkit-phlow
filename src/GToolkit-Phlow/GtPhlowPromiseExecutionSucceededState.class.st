"
I am the final state of an execution whose block answered a value.
"
Class {
	#name : #GtPhlowPromiseExecutionSucceededState,
	#superclass : #GtPhlowAbstractPromiseExecutionResultState,
	#instVars : [
		'value'
	],
	#category : #'GToolkit-Phlow-Execution'
}

{ #category : #accessing }
GtPhlowPromiseExecutionSucceededState >> label [
	^ 'Succeeded'
]

{ #category : #accessing }
GtPhlowPromiseExecutionSucceededState >> result [
	^ value
]

{ #category : #accessing }
GtPhlowPromiseExecutionSucceededState >> resultDescription [
	"The value comes from any computation: a failing print must not break the views that show it"
	^ [ value gtDisplayString ]
		on: Error
		do: [ :anError | 'Cannot print the value: ' , anError description ]
]

{ #category : #private }
GtPhlowPromiseExecutionSucceededState >> showsExecutionToolFor: anExecution [
	^ anExecution showsExecutionToolWithValue
]

{ #category : #accessing }
GtPhlowPromiseExecutionSucceededState >> value [
	^ value
]

{ #category : #accessing }
GtPhlowPromiseExecutionSucceededState >> value: anObject [
	value := anObject
]
