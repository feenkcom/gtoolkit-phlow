"
I show the status of a {{gtClass:GtPhlowPromiseExecution}} in its Execution tool, framed at the top center: its state, start, duration, end and result. I update myself from {{gtClass:GtPhlowPromiseExecutionStateChanged}} in the UI process, and the duration every second until the execution finished. Once it finished, its pane shows an inspector on it instead, with a Summary ({{gtMethod:GtPhlowPromiseExecution>>gtSummaryFor:}}).
"
Class {
	#name : #GtPhlowPromiseExecutionElement,
	#superclass : #BrVerticalPane,
	#instVars : [
		'execution',
		'updater',
		'stateLabel',
		'startLabel',
		'durationLabel',
		'endLabel',
		'resultLabel'
	],
	#category : #'GToolkit-Phlow-Execution'
}

{ #category : #accessing }
GtPhlowPromiseExecutionElement >> execution [
	^ execution
]

{ #category : #accessing }
GtPhlowPromiseExecutionElement >> execution: anExecution [
	execution ifNotNil: [ execution announcer unsubscribe: self ].
	execution := anExecution.
	execution announcer weak
		when: GtPhlowPromiseExecutionStateChanged
		send: #onStateChanged:
		to: self.
	self updateContent
]

{ #category : #initialization }
GtPhlowPromiseExecutionElement >> initialize [
	super initialize.
	self
		matchParent;
		alignTopCenter;
		padding: (BlInsets all: 10).
	stateLabel := self newValueLabel id: #state.
	startLabel := self newValueLabel id: #started.
	durationLabel := self newValueLabel id: #duration.
	endLabel := self newValueLabel id: #ended.
	resultLabel := self newValueLabel id: #result.
	self
		addChild: (BrVerticalPane new
				fitContent;
				border: (BlBorder paint: Color gray);
				geometry: (BlRoundedRectangleGeometry cornerRadius: 10);
				padding: (BlInsets all: 15);
				addChild: (self newRowNamed: 'State' showing: stateLabel);
				addChild: (self newRowNamed: 'Started' showing: startLabel);
				addChild: (self newRowNamed: 'Duration' showing: durationLabel);
				addChild: (self newRowNamed: 'Ended' showing: endLabel);
				addChild: (self newRowNamed: 'Result' showing: resultLabel)).
	updater := BrElementUpdater new element: self selector: #updateContent.
	self
		enqueueTask: (BlRepeatedTaskAction new
				delay: 1 second;
				action: [ :aTask | self updateDurationStopping: aTask ])
]

{ #category : #'private - instance creation' }
GtPhlowPromiseExecutionElement >> newRowNamed: aString showing: aValueLabel [
	^ BrHorizontalPane new
		fitContent;
		margin: (BlInsets top: 4);
		addChild: (BrLabel new
				aptitude: (BrGlamorousLabelAptitude new foreground: Color gray);
				text: aString;
				hExact: 80);
		addChild: aValueLabel
]

{ #category : #'private - instance creation' }
GtPhlowPromiseExecutionElement >> newValueLabel [
	^ BrLabel new
		aptitude: BrGlamorousLabelAptitude new;
		fitContent;
		text: '-'
]

{ #category : #'private - announcement handling' }
GtPhlowPromiseExecutionElement >> onStateChanged: anAnnouncement [
	updater requestUpdate
]

{ #category : #'private - updating' }
GtPhlowPromiseExecutionElement >> updateContent [
	stateLabel text: execution state label.
	startLabel text: execution startDescription.
	endLabel text: execution endDescription.
	resultLabel text: execution resultDescription.
	self updateDuration
]

{ #category : #'private - updating' }
GtPhlowPromiseExecutionElement >> updateDuration [
	durationLabel text: execution durationDescription
]

{ #category : #'private - updating' }
GtPhlowPromiseExecutionElement >> updateDurationStopping: aRepeatedTask [
	"The duration of a finished execution does not change any more"
	self updateDuration.
	execution isFinished ifTrue: [ aRepeatedTask stop ]
]
