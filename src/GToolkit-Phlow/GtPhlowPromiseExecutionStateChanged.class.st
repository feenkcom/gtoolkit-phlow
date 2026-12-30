"
I am announced by a {{gtClass:GtPhlowPromiseExecution}} when its state changes, in the process that changes it.
"
Class {
	#name : #GtPhlowPromiseExecutionStateChanged,
	#superclass : #Announcement,
	#instVars : [
		'execution',
		'state'
	],
	#category : #'GToolkit-Phlow-Execution'
}

{ #category : #accessing }
GtPhlowPromiseExecutionStateChanged >> execution [
	^ execution
]

{ #category : #accessing }
GtPhlowPromiseExecutionStateChanged >> execution: anExecution [
	execution := anExecution
]

{ #category : #accessing }
GtPhlowPromiseExecutionStateChanged >> state [
	^ state
]

{ #category : #accessing }
GtPhlowPromiseExecutionStateChanged >> state: aState [
	state := aState
]
