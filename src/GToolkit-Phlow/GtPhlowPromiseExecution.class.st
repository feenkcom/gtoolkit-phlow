"
I run a block in a future, by default at {{gtMethod:AsyncFutureExecutionConfiguration>>userBackgroundPriority}}, and keep track of it: its state, start, end and duration.
{{gtMethod:GtPhlowPromiseExecution>>start}} answers me, so that I can be spawned at once. While the block runs, my Execution tool shows my status, with a Terminate action in its header. When the block answers a value or signals an error, the same pane switches to the tools of that result, followed by an inspector on me, named Execution:

	anElement phlow spawnObject: ((GtPhlowPromiseExecution block: [ 3 seconds wait. 42 ])
		label: 'Three seconds';
		start)

{{gtMethod:GtPhlowPromiseExecution>>withoutExecutionToolWithValue}} leaves the inspector on me out after a value, so that the pane shows the value as if it were spawned itself; an error is still followed by it ({{gtMethod:GtPhlowPromiseExecutionExamples>>toolsOfValueWithoutExecutionTool}}).

{{gtMethod:GtPhlowPromiseExecution>>terminate}} cancels the future: {{gtClass:AsyncFutureCancelled}} is signalled in the block, where it runs. A block that catches every error swallows it and goes on. I keep errors, I do not debug them: to debug, run the block with {{gtClass:GtBackgroundProcessExecution}}.
"
Class {
	#name : #GtPhlowPromiseExecution,
	#superclass : #Object,
	#instVars : [
		'block',
		'label',
		'configuration',
		'promise',
		'process',
		'startTimestamp',
		'endTimestamp',
		'state',
		'announcer',
		'showsExecutionToolWithValue'
	],
	#category : #'GToolkit-Phlow-Execution'
}

{ #category : #'instance creation' }
GtPhlowPromiseExecution class >> block: aBlock [
	^ self new block: aBlock
]

{ #category : #accessing }
GtPhlowPromiseExecution >> announcer [
	^ announcer
]

{ #category : #accessing }
GtPhlowPromiseExecution >> block [
	^ block
]

{ #category : #accessing }
GtPhlowPromiseExecution >> block: aBlock [
	block := aBlock
]

{ #category : #private }
GtPhlowPromiseExecution >> changeStateTo: aState [
	state isFinished ifTrue: [ ^ self ].
	state := aState.
	announcer
		announce: (GtPhlowPromiseExecutionStateChanged new
				execution: self;
				state: aState)
]

{ #category : #accessing }
GtPhlowPromiseExecution >> configuration [
	^ configuration
]

{ #category : #accessing }
GtPhlowPromiseExecution >> configuration: anAsyncFutureExecutionConfiguration [
	"Set the configuration of my future; by default the user background priority"
	configuration := anAsyncFutureExecutionConfiguration
]

{ #category : #accessing }
GtPhlowPromiseExecution >> currentTool [
	"The tool my pane shows in my current state, also what its tab is named after"

	^ state compositeToolFor: self
]

{ #category : #private }
GtPhlowPromiseExecution >> descriptionOf: aDateAndTime [
	^ aDateAndTime
		ifNil: [ '-' ]
		ifNotNil: [ :aTimestamp | aTimestamp asTime print24 ]
]

{ #category : #private }
GtPhlowPromiseExecution >> descriptionOfObject: anObject [
	^ anObject
		ifNil: [ '-' ]
		ifNotNil: [ :aNonNilObject | aNonNilObject gtDisplayString ]
]

{ #category : #accessing }
GtPhlowPromiseExecution >> duration [
	"Answer how long my block ran, or runs until now, or nil before it started"
	<return: #Duration or: nil>
	^ startTimestamp ifNotNil: [ :aStart | (endTimestamp ifNil: [ DateAndTime now ]) - aStart ]
]

{ #category : #accessing }
GtPhlowPromiseExecution >> durationDescription [
	^ self duration
		ifNil: [ '-' ]
		ifNotNil: [ :aDuration | (aDuration roundTo: 1 second) humanReadablePrintString ]
]

{ #category : #accessing }
GtPhlowPromiseExecution >> endDescription [
	^ self descriptionOf: endTimestamp
]

{ #category : #accessing }
GtPhlowPromiseExecution >> endTimestamp [
	^ endTimestamp
]

{ #category : #private }
GtPhlowPromiseExecution >> finishWith: aState [
	self isFinished ifTrue: [ ^ self ].
	endTimestamp := DateAndTime now.
	self changeStateTo: aState
]

{ #category : #private }
GtPhlowPromiseExecution >> finishWithError: anError [
	"A frozen copy of the error keeps its stack, also after its handler finished"
	self
		finishWith: (promise isCancelled
				ifTrue: [ GtPhlowPromiseExecutionTerminatedState new ]
				ifFalse: [ GtPhlowPromiseExecutionFailedState new error: anError copy freeze ])
]

{ #category : #'gt-extensions' }
GtPhlowPromiseExecution >> gtActionTerminateFor: anAction [
	<gtToolAction>
	^ self isFinished
		ifTrue: [ anAction noAction ]
		ifFalse: [ anAction button
				id: #terminate;
				icon: BrGlamorousVectorIcons cancel;
				label: 'Terminate';
				tooltip: 'Terminate the execution';
				action: [ self terminate ] ]
]

{ #category : #'gt-extensions' }
GtPhlowPromiseExecution >> gtDefaultInspectorTool [
	^ GtPhlowExplicitCompositeTool new toolStencil: [ self currentTool ]
]

{ #category : #'gt-extensions' }
GtPhlowPromiseExecution >> gtStatusFor: aView [
	<gtToolView>
	^ aView explicit
		title: 'Status';
		priority: 1;
		stencil: [ GtPhlowPromiseExecutionElement new execution: self ]
]

{ #category : #'gt-extensions' }
GtPhlowPromiseExecution >> gtSummaryFor: aView [
	"A click on a row spawns the object it describes"
	<gtView>
	^ aView columnedList
		title: 'Summary';
		priority: 1;
		items: [ self summaryRows ];
		column: 'Property' text: [ :aRow | aRow first ] width: 100;
		column: 'Value' text: [ :aRow | aRow second ];
		send: [ :aRow | aRow third ];
		actionUpdateButton
]

{ #category : #initialization }
GtPhlowPromiseExecution >> initialize [
	super initialize.
	label := 'Execution'.
	configuration := AsyncFutureExecutionConfiguration new
			userBackgroundPriority;
			yourself.
	state := GtPhlowPromiseExecutionNotStartedState new.
	announcer := Announcer new.
	showsExecutionToolWithValue := true
]

{ #category : #testing }
GtPhlowPromiseExecution >> isFinished [
	^ state isFinished
]

{ #category : #accessing }
GtPhlowPromiseExecution >> label [
	^ label
]

{ #category : #accessing }
GtPhlowPromiseExecution >> label: aString [
	label := aString
]

{ #category : #printing }
GtPhlowPromiseExecution >> printOn: aStream [
	aStream
		nextPutAll: label;
		nextPutAll: ' (';
		print: state;
		nextPut: $)
]

{ #category : #accessing }
GtPhlowPromiseExecution >> process [
	"Answer the task process that runs my block, once it started; the worker of the thread pool runs each future in a task process of its own"
	^ process
]

{ #category : #accessing }
GtPhlowPromiseExecution >> promise [
	^ promise
]

{ #category : #accessing }
GtPhlowPromiseExecution >> resultDescription [
	"Answer the first line of the description of my result that is not empty, cut: a long or multi-line one would widen the rows that show it beyond their pane. The whole value is in its own tools"
	^ (state resultDescription lines detect: [ :eachLine | eachLine notEmpty ] ifNone: [ '' ])
		truncateWithElipsisTo: 100
]

{ #category : #private }
GtPhlowPromiseExecution >> runBlock [
	"I run in the worker. A future terminated while it waited to be scheduled may still start: my block does not run then.
	A task process terminated by someone else, or by my block, does not settle my promise: I finish as terminated"
	self isFinished ifTrue: [ ^ nil ].
	^ [ process := Processor activeProcess.
		startTimestamp := DateAndTime now.
		self changeStateTo: GtPhlowPromiseExecutionRunningState new.
		block value ]
		ifCurtailed: [ Processor activeProcess isTerminating
				ifTrue: [ self finishWith: GtPhlowPromiseExecutionTerminatedState new ] ]
]

{ #category : #testing }
GtPhlowPromiseExecution >> showsExecutionToolWithValue [
	^ showsExecutionToolWithValue
]

{ #category : #actions }
GtPhlowPromiseExecution >> start [
	"Schedule my block in a future, once; answer myself, so that I can be spawned at once. When I am terminated before the future runs, my block does not run"
	state isNotStarted ifFalse: [ ^ self ].
	self changeStateTo: GtPhlowPromiseExecutionWaitingState new.
	promise := [ self runBlock ] asAsyncFuture await: configuration.
	promise
		then: [ :aValue | self finishWith: (GtPhlowPromiseExecutionSucceededState new value: aValue) ]
		otherwise: [ :anError | self finishWithError: anError ]
]

{ #category : #accessing }
GtPhlowPromiseExecution >> startDescription [
	^ self descriptionOf: startTimestamp
]

{ #category : #accessing }
GtPhlowPromiseExecution >> startTimestamp [
	^ startTimestamp
]

{ #category : #accessing }
GtPhlowPromiseExecution >> state [
	<return: #GtPhlowAbstractPromiseExecutionState>
	^ state
]

{ #category : #private }
GtPhlowPromiseExecution >> summaryRows [
	"Each row has a name, a description and the object it describes"
	^ {{'Label'. label. label}.
		{'State'. state label. state}.
		{'Started'. self startDescription. startTimestamp}.
		{'Duration'. self durationDescription. self duration}.
		{'Ended'. self endDescription. endTimestamp}.
		{'Result'. self resultDescription. state result}.
		{'Task process'. self descriptionOfObject: process. process}.
		{'Promise'. self descriptionOfObject: promise. promise}}
]

{ #category : #actions }
GtPhlowPromiseExecution >> terminate [
	"Cancel my future, also while it runs: the worker is interrupted where it is"
	self isFinished ifTrue: [ ^ self ].
	promise ifNil: [ ^ self finishWith: GtPhlowPromiseExecutionTerminatedState new ].
	promise cancelHard
]

{ #category : #accessing }
GtPhlowPromiseExecution >> withoutExecutionToolWithValue [
	"Once my block answers a value, my pane shows only the tools of the value, as if the value were spawned itself. An error is still followed by the inspector on me"

	showsExecutionToolWithValue := false
]
