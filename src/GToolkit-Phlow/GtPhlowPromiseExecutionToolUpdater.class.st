"
I am installed on the tab of a {{gtClass:GtPhlowPromiseExecutionTool}}. When the tab is added to the scene graph and when the state of the execution changes, I name the pane after the tool of the current state ({{gtMethod:GtPhlowPromiseExecution>>currentTool}}) with a {{gtClass:GtPhlowChangeTitleIconAndLabelWish}}, so that a world tab follows the execution: its label and state while it runs, then the first tool of its result. When the execution finishes, I also fire a {{gtClass:GtPhlowToolUpdateWish}}, once, so that the pane is built again for the final state. Both come from a task of the tab, the title first, as building the pane again removes the tab. I watch the tab, not its content: tabs stay in the scene graph whichever tab is selected.

{{gtExample:GtPhlowPromiseExecutionExamples>>#tabTitleFollowsTheExecution|codeExpanded=false}}

While the execution is pending, I also tell the pane about its promise, once, with a {{gtClass:BrAsyncElementFutureScheduledEvent}}: the pane keeps the promise and cancels it when it is closed.

{{gtExample:GtPhlowPromiseExecutionExamples>>#closingThePaneTerminatesTheRunningExecution|codeExpanded=false}}
"
Class {
	#name : #GtPhlowPromiseExecutionToolUpdater,
	#superclass : #BlCustomEventHandler,
	#instVars : [
		'execution',
		'element',
		'hasRequestedToolUpdate',
		'registeredPromise'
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

	self enqueueUpdate
]

{ #category : #private }
GtPhlowPromiseExecutionToolUpdater >> enqueueUpdate [
	"The task runs in the UI process, once the tab is in a space"

	element
		ifNotNil: [ :aTab | aTab enqueueTask: (BlTaskAction new action: [ self update ]) ]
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

{ #category : #private }
GtPhlowPromiseExecutionToolUpdater >> notifyTitle [
	"The world tab of the pane is named after the tool of the current state: the execution while it runs, the tools of its result once it has one"

	| aTool |
	aTool := execution currentTool.
	element
		fireEvent: (GtPhlowChangeTitleIconAndLabelWish new
				label: (GtPhlowTitleLabelBuilder longLabel: [ aTool title ]) build;
				icon: aTool icon)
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

	self enqueueUpdate
]

{ #category : #'api - hooks' }
GtPhlowPromiseExecutionToolUpdater >> onUninstalledIn: anElement [
	execution announcer unsubscribe: self.
	element := nil.
	super onUninstalledIn: anElement
]

{ #category : #private }
GtPhlowPromiseExecutionToolUpdater >> registerPendingPromise [
	"Once, while the execution is pending: the pane around my tab keeps its promise and cancels it when the pane is closed"

	| aPromise |
	execution isFinished ifTrue: [ ^ self ].
	aPromise := execution promise ifNil: [ ^ self ].
	registeredPromise == aPromise ifTrue: [ ^ self ].
	registeredPromise := aPromise.
	element
		fireEvent: (BrAsyncElementFutureScheduledEvent new futurePromise: aPromise)
]

{ #category : #private }
GtPhlowPromiseExecutionToolUpdater >> requestToolUpdateWhenFinished [
	hasRequestedToolUpdate ifTrue: [ ^ self ].
	element ifNil: [ ^ self ].
	execution isFinished ifFalse: [ ^ self ].
	hasRequestedToolUpdate := true.
	element phlow fireToolUpdateWish
]

{ #category : #private }
GtPhlowPromiseExecutionToolUpdater >> update [
	"The title goes first: building the pane again removes my tab"

	element ifNil: [ ^ self ].
	self notifyTitle.
	self registerPendingPromise.
	self requestToolUpdateWhenFinished
]
