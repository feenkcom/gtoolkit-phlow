"
I am installed on the tab of a {{gtClass:GtPhlowPromiseExecutionTool}}. When the execution finishes, I fire a {{gtClass:GtPhlowToolUpdateWish}} from a task of the tab, once, so that the pane is built again for the final state. I watch the tab, not its content: tabs stay in the scene graph whichever tab is selected.
"
Class {
	#name : #GtPhlowPromiseExecutionToolUpdater,
	#superclass : #BlCustomEventHandler,
	#instVars : [
		'execution',
		'element',
		'hasRequestedToolUpdate'
	],
	#category : #'GToolkit-Phlow-Execution'
}

{ #category : #'instance creation' }
GtPhlowPromiseExecutionToolUpdater class >> execution: anExecution [
	^ self new execution: anExecution
]

{ #category : #'api - event managing' }
GtPhlowPromiseExecutionToolUpdater >> elementAddedToSceneGraphEvent: anEvent [
	"Bloc is still adding the children of the tab: building the pane again now would remove them while they are added"
	self enqueueToolUpdateRequest
]

{ #category : #private }
GtPhlowPromiseExecutionToolUpdater >> enqueueToolUpdateRequest [
	"The task runs in the UI process, once the tab is in a space"
	element ifNotNil: [ :aTab |
		aTab enqueueTask: (BlTaskAction new action: [ self requestToolUpdateWhenFinished ]) ]
]

{ #category : #'api - accessing' }
GtPhlowPromiseExecutionToolUpdater >> eventsToHandle [
	^ {BlElementAddedToSceneGraphEvent}
]

{ #category : #accessing }
GtPhlowPromiseExecutionToolUpdater >> execution: anExecution [
	execution := anExecution
]

{ #category : #initialization }
GtPhlowPromiseExecutionToolUpdater >> initialize [
	super initialize.
	hasRequestedToolUpdate := false
]

{ #category : #'api - hooks' }
GtPhlowPromiseExecutionToolUpdater >> onInstalledIn: anElement [
	super onInstalledIn: anElement.
	element := anElement.
	execution announcer weak
		when: GtPhlowPromiseExecutionStateChanged
		send: #onStateChanged:
		to: self
]

{ #category : #'private - announcement handling' }
GtPhlowPromiseExecutionToolUpdater >> onStateChanged: anAnnouncement [
	"The announcement comes in the process that changes the state"
	anAnnouncement state isFinished ifTrue: [ self enqueueToolUpdateRequest ]
]

{ #category : #'api - hooks' }
GtPhlowPromiseExecutionToolUpdater >> onUninstalledIn: anElement [
	execution announcer unsubscribe: self.
	element := nil.
	super onUninstalledIn: anElement
]

{ #category : #private }
GtPhlowPromiseExecutionToolUpdater >> requestToolUpdateWhenFinished [
	hasRequestedToolUpdate ifTrue: [ ^ self ].
	element ifNil: [ ^ self ].
	execution isFinished ifFalse: [ ^ self ].
	hasRequestedToolUpdate := true.
	element phlow fireToolUpdateWish
]
