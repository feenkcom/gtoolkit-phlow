"
I show a {{gtClass:GtPhlowPromiseExecution}}: its states, termination, its Execution tool, and the pane that switches to the tools of the result.
"
Class {
	#name : #GtPhlowPromiseExecutionExamples,
	#superclass : #Object,
	#category : #'GToolkit-Phlow-Examples-Execution'
}

{ #category : #'examples - tool' }
GtPhlowPromiseExecutionExamples >> closingThePaneTerminatesTheRunningExecution [
	"The tab of a running execution tells the pane around it about its promise, once: the pane keeps it while it runs and cancels it when the pane is closed"

	<gtExample>
	<return: #GtPhlowPromiseExecution>
	| aSemaphore anExecution aTab aPane aHandler aSpace |
	aSemaphore := Semaphore new.
	anExecution := (GtPhlowPromiseExecution
			block: [ aSemaphore wait.
				42 ])
			label: 'Gated';
			yourself.
	aTab := self tabOf: anExecution.
	aPane := BlElement new.
	BrAsyncElementFutureScheduledEventHandler ensureEventHandlerIn: aPane.
	aHandler := aPane eventDispatcher handlers
			detect: [ :each | each isKindOf: BrAsyncElementFutureScheduledEventHandler ].
	aPane addChild: aTab.
	^ [ anExecution start.
	self waitUntil: [ anExecution state isRunning ].
	aSpace := BlSpace new.
	aSpace root addChild: aPane.
	aSpace pulse.
	aSpace pulse.
	self
		assert: aHandler pendingFuturePromises asArray
		equals: {anExecution promise}.
	aPane removeFromParent.
	BrWidgetPermanentlyRemovedEvent notifyWithAllChildren: aPane.
	self waitUntilFinished: anExecution.
	self
		assert: anExecution state class
		equals: GtPhlowPromiseExecutionTerminatedState.
	self assert: aHandler pendingFuturePromises isEmpty.
	anExecution ] ensure: [ aSemaphore signal ]
]

{ #category : #'examples - element' }
GtPhlowPromiseExecutionExamples >> elementOfFinishedExecution [
	"The element shows the end of the execution until the pane is built again"
	<gtExample>
	<return: #GtPhlowPromiseExecutionElement>
	| anExecution anElement |
	anExecution := self failedExecution.
	anElement := GtPhlowPromiseExecutionElement new execution: anExecution.
	self assert: (self labelOf: #state in: anElement) equals: 'Failed'.
	self assert: (self labelOf: #result in: anElement) equals: anExecution resultDescription.
	^ anElement
]

{ #category : #'examples - element' }
GtPhlowPromiseExecutionExamples >> elementOfRunningExecution [
	"The element updates itself from the announcements of the execution, in the UI process of its space"
	<gtExample>
	<return: #GtPhlowPromiseExecutionElement>
	| aSemaphore anExecution anElement aSpace |
	aSemaphore := Semaphore new.
	^ [ anExecution := self runningExecutionWaitingOn: aSemaphore.
		anElement := GtPhlowPromiseExecutionElement new execution: anExecution.
		aSpace := BlSpace new.
		aSpace root addChild: anElement.
		self assert: (self labelOf: #state in: anElement) equals: 'Running'.
		self assert: (self labelOf: #ended in: anElement) equals: '-'.
		aSemaphore signal.
		self waitUntil: [ aSpace pulse. (self labelOf: #state in: anElement) = 'Succeeded' ].
		self assert: (self labelOf: #result in: anElement) equals: '(3@4)'.
		anElement ] ensure: [ aSemaphore signal ]
]

{ #category : #private }
GtPhlowPromiseExecutionExamples >> elementOfView: aView [
	| anElement aSpace |
	aView asElementDo: [ :eachElement | anElement := eachElement ].
	aSpace := BlSpace new.
	aSpace root addChild: anElement.
	aSpace pulse.
	^ anElement
]

{ #category : #'examples - termination' }
GtPhlowPromiseExecutionExamples >> executionCatchingTheCancellation [
	"Terminate interrupts the worker with AsyncFutureCancelled where it is; a block that catches every error goes on and answers"
	<gtExample>
	<return: #GtPhlowPromiseExecution>
	| anExecution hasEntered hasCaught |
	hasEntered := Semaphore new.
	hasCaught := false.
	anExecution := (GtPhlowPromiseExecution
			block: [ [ hasEntered signal.
				Semaphore new wait ] on: Error do: [ :anError | hasCaught := true ].
				#finished ]) start.
	^ [ self waitFor: hasEntered.
		anExecution terminate.
		self waitUntilFinished: anExecution.
		self assert: hasCaught.
		self assert: anExecution state value equals: #finished.
		anExecution ] ensure: [ anExecution terminate ]
]

{ #category : #'examples - tool update' }
GtPhlowPromiseExecutionExamples >> executionToolOfFinishedExecutionIsAnInspector [
	"After the end, the Execution tool is an inspector on the execution, of another class than the tool shown before: the composite tool built again does not select its tab again"
	<gtExample>
	<return: #Array>
	| anExecution theRunningTools theResultTools |
	anExecution := GtPhlowPromiseExecution block: [ 42 ].
	theRunningTools := self toolsOf: anExecution gtDefaultInspectorTool.
	anExecution start.
	self waitUntilFinished: anExecution.
	theResultTools := self toolsOf: anExecution gtDefaultInspectorTool.
	self assert: theRunningTools first class equals: GtPhlowPromiseExecutionTool.
	self assert: theResultTools last class equals: GtInspectorTool.
	self assert: theResultTools last object equals: anExecution.
	self assert: theResultTools last name equals: theRunningTools first name.
	self assert: theResultTools last toolTabIdentifier ~= theRunningTools first toolTabIdentifier.
	^ theResultTools
]

{ #category : #'examples - tool' }
GtPhlowPromiseExecutionExamples >> executionToolOfRunningExecution [
	"The header shows the label of the execution and its Terminate action, above the Status view"
	<gtExample>
	<return: #BlElement>
	| aSemaphore anExecution aToolElement |
	aSemaphore := Semaphore new.
	^ [ anExecution := self runningExecutionWaitingOn: aSemaphore.
		aToolElement := self toolElementOf: (GtPhlowPromiseExecutionTool execution: anExecution).
		self assert: (((aToolElement query // BrLabel) all collect: [ :each | each text asString ]) includes: 'Wait').
		self assert: (aToolElement query // #terminate) all size equals: 1.
		self assert: (self viewTabLabelsIn: aToolElement) equals: #('Status').
		aToolElement ] ensure: [ aSemaphore signal ]
]

{ #category : #'examples - states' }
GtPhlowPromiseExecutionExamples >> failedExecution [
	"The error keeps a frozen copy of its stack, down to the worker that ran the block"
	<gtExample>
	<return: #GtPhlowPromiseExecution>
	| anExecution theMethods anError |
	anExecution := (GtPhlowPromiseExecution block: [ 1 / 0 ]) start.
	self waitUntilFinished: anExecution.
	anError := anExecution state error.
	self assert: anExecution state class equals: GtPhlowPromiseExecutionFailedState.
	self assert: anError class equals: ZeroDivide.
	theMethods := anError signalerContext stack collect: [ :eachContext | eachContext method method ].
	self assert: (theMethods includes: GtPhlowPromiseExecution >> #runBlock).
	self assert: anExecution state resultDescription equals: anError description.
	self
		assert: (self toolNamesOf: anExecution gtDefaultInspectorTool)
		equals: (self toolNamesOf: anError gtDefaultInspectorTool) , #('Execution').
	self assert: (self toolsOf: anExecution gtDefaultInspectorTool) first object equals: anError.
	^ anExecution
]

{ #category : #private }
GtPhlowPromiseExecutionExamples >> labelOf: anId in: anElement [
	^ (anElement query // anId) anyOne text asString
]

{ #category : #private }
GtPhlowPromiseExecutionExamples >> labelsIn: anElement [
	^ ((anElement query // BrLabel) all collect: [ :eachLabel | eachLabel text asString ]) asArray
]

{ #category : #'examples - states' }
GtPhlowPromiseExecutionExamples >> notStartedExecution [
	<gtExample>
	<return: #GtPhlowPromiseExecution>
	| anExecution |
	anExecution := (GtPhlowPromiseExecution block: [ 42 ]) label: 'Answer 42'.
	self assert: anExecution state isNotStarted.
	self assert: anExecution isFinished not.
	self assert: anExecution promise isNil.
	self assert: anExecution durationDescription equals: '-'.
	self assert: anExecution printString equals: 'Answer 42 (Not started)'.
	self assert: (self toolNamesOf: anExecution gtDefaultInspectorTool) equals: #('Execution' 'inspector').
	self assert: (self toolsOf: anExecution gtDefaultInspectorTool) first class equals: GtPhlowPromiseExecutionTool.
	^ anExecution
]

{ #category : #private }
GtPhlowPromiseExecutionExamples >> oneWorkerConfiguration [
	"A group of its own, so that the blocked worker does not affect the other futures of the image"
	^ AsyncFutureExecutionConfiguration new
		userBackgroundPriority;
		customGroup: #GtPhlowPromiseExecutionExamples;
		maxAmountOfWorkers: 1;
		yourself
]

{ #category : #'examples - tool update' }
GtPhlowPromiseExecutionExamples >> paneInAHiddenTabSwitchesWhenItsTabIsSelected [
	"The execution finishes while another tab of a tab group is selected, as when another tab of the world is selected: the pane switches to the tools of the value once its tab is selected again"
	<gtExample>
	<return: #BrTabGroup>
	| aSemaphore anExecution aPaneTab anOtherTab aTabGroup aSpace theValueTabs |
	aSemaphore := Semaphore new.
	theValueTabs := (self toolNamesOf: (3 @ 4) gtDefaultInspectorTool) , #('Execution').
	^ [ anExecution := self runningExecutionWaitingOn: aSemaphore.
		aPaneTab := BrTab new
				aptitude: BrGlamorousTabAptitude;
				label: 'Pane';
				stencil: [ | aContainer |
					aContainer := BrFrame new matchParent.
					anExecution gtDefaultInspectorTool
						asToolElementDo: [ :anElement | aContainer addChild: anElement ].
					aContainer ].
		anOtherTab := BrTab new
				aptitude: BrGlamorousTabAptitude;
				label: 'Other';
				stencil: [ BlElement new ].
		aTabGroup := BrTabGroup new
				aptitude: BrGlamorousTabGroupAptitude;
				matchParent;
				addTab: aPaneTab;
				addTab: anOtherTab;
				yourself.
		aSpace := BlSpace new.
		aSpace root addChild: aTabGroup.
		aSpace pulse.
		self assert: (self tabLabelsIn: aTabGroup) equals: #('Execution' 'inspector').
		anOtherTab viewModel select.
		aSpace pulse.
		aSemaphore signal.
		self waitUntilFinished: anExecution.
		aSpace pulse.
		aPaneTab viewModel select.
		self waitUntil: [ aSpace pulse. (self tabLabelsIn: aTabGroup) = theValueTabs ].
		aTabGroup ] ensure: [ aSemaphore signal ]
]

{ #category : #'examples - tool update' }
GtPhlowPromiseExecutionExamples >> paneSwitchesToToolsOfValue [
	"The element of the inspector tool of a running execution is replaced, once the value comes, by the tools of the value followed by the Execution tool; the first tool of the value is selected. The value, a class, has several tools. The new pane is not built again"
	<gtExample>
	<return: #BlElement>
	| aSemaphore aValue anExecution aContainer aSpace theValueTabs anExecutionTab |
	aSemaphore := Semaphore new.
	aValue := GtPhlowPromiseExecutionStateChanged.
	theValueTabs := (self toolNamesOf: aValue gtDefaultInspectorTool) , #('Execution').
	self assert: theValueTabs size > 2.
	^ [ anExecution := (GtPhlowPromiseExecution block: [ aSemaphore wait. aValue ]) start.
		self waitUntil: [ anExecution state isRunning ].
		aContainer := BlElement new.
		anExecution gtDefaultInspectorTool asToolElementDo: [ :anElement | aContainer addChild: anElement ].
		aSpace := BlSpace new.
		aSpace root addChild: aContainer.
		aSpace pulse.
		self assert: (self tabLabelsIn: aContainer) equals: #('Execution' 'inspector').
		self assert: (self selectedTabLabelIn: aContainer) equals: 'Execution'.
		aSemaphore signal.
		self waitUntil: [ aSpace pulse. (self tabLabelsIn: aContainer) = theValueTabs ].
		self assert: (self selectedTabLabelIn: aContainer) equals: theValueTabs first.
		anExecutionTab := self tabNamed: 'Execution' in: aContainer.
		10 timesRepeat: [ aSpace pulse ].
		self assert: (self tabNamed: 'Execution' in: aContainer) equals: anExecutionTab.
		aContainer ] ensure: [ aSemaphore signal ]
]

{ #category : #private }
GtPhlowPromiseExecutionExamples >> runningExecutionWaitingOn: aSemaphore [
	| anExecution |
	anExecution := ((GtPhlowPromiseExecution block: [ aSemaphore wait. 3 @ 4 ]) label: 'Wait') start.
	self waitUntil: [ anExecution state isRunning ].
	^ anExecution
]

{ #category : #private }
GtPhlowPromiseExecutionExamples >> selectedTabLabelIn: anElement [
	^ (self tabsIn: anElement) detect: [ :eachTab | eachTab viewModel isSelected ] ifFound: [ :aTab | aTab label asString ] ifNone: [ nil ]
]

{ #category : #'examples - states' }
GtPhlowPromiseExecutionExamples >> startedOnce [
	<gtExample>
	<return: #GtPhlowPromiseExecution>
	| anExecution aCount aPromise |
	aCount := 0.
	anExecution := GtPhlowPromiseExecution block: [ aCount := aCount + 1 ].
	anExecution start.
	aPromise := anExecution promise.
	anExecution start.
	self waitUntilFinished: anExecution.
	anExecution start.
	self assert: anExecution promise equals: aPromise.
	self assert: aCount equals: 1.
	^ anExecution
]

{ #category : #'examples - states' }
GtPhlowPromiseExecutionExamples >> stateChangesOfSucceededExecution [
	"The states are announced in the worker; the last announcement may come a moment after the state was set"
	<gtExample>
	<return: #GtPhlowPromiseExecution>
	| anExecution theStates |
	anExecution := GtPhlowPromiseExecution block: [ 42 ].
	theStates := OrderedCollection new.
	anExecution announcer
		when: GtPhlowPromiseExecutionStateChanged
		do: [ :anAnnouncement | theStates add: anAnnouncement state label ]
		for: self.
	anExecution start.
	self waitUntil: [ theStates size = 3 ].
	self assert: theStates asArray equals: #('Waiting for a worker' 'Running' 'Succeeded').
	^ anExecution
]

{ #category : #'examples - tool' }
GtPhlowPromiseExecutionExamples >> statusOfRunningExecution [
	"The status of a running execution changes: an element that updates itself shows it"
	<gtExample>
	<return: #GtPhlowExplicitView>
	| aSemaphore anExecution aView anElement |
	aSemaphore := Semaphore new.
	^ [ anExecution := self runningExecutionWaitingOn: aSemaphore.
		aView := anExecution gtStatusFor: GtPhlowView empty.
		anElement := self elementOfView: aView.
		self assert: anElement class equals: GtPhlowPromiseExecutionElement.
		self assert: anElement execution equals: anExecution.
		aView ] ensure: [ aSemaphore signal ]
]

{ #category : #'examples - states' }
GtPhlowPromiseExecutionExamples >> succeededExecution [
	<gtExample>
	<return: #GtPhlowPromiseExecution>
	| anExecution |
	anExecution := self notStartedExecution.
	self assert: anExecution start equals: anExecution.
	self waitUntilFinished: anExecution.
	self assert: anExecution state class equals: GtPhlowPromiseExecutionSucceededState.
	self assert: anExecution state value equals: 42.
	self assert: anExecution process notNil.
	self assert: anExecution startTimestamp <= anExecution endTimestamp.
	self
		assert: (self toolNamesOf: anExecution gtDefaultInspectorTool)
		equals: (self toolNamesOf: 42 gtDefaultInspectorTool) , #('Execution').
	self assert: (self toolsOf: anExecution gtDefaultInspectorTool) first object equals: 42.
	^ anExecution
]

{ #category : #'examples - tool' }
GtPhlowPromiseExecutionExamples >> summaryOfFailedExecution [
	"The result of a failed execution is its error"
	<gtExample>
	<return: #GtPhlowColumnedListView>
	| anExecution aView |
	anExecution := self failedExecution.
	aView := anExecution gtSummaryFor: GtPhlowView empty.
	self
		assert: (self valueOf: 'Result' in: (self labelsIn: (self elementOfView: aView)))
		equals: anExecution state error description.
	^ aView
]

{ #category : #'examples - tool' }
GtPhlowPromiseExecutionExamples >> summaryOfFinishedExecution [
	"The inspector of the execution shows its Summary: a description of each object it uses. A click on a row spawns the object"
	<gtExample>
	<return: #GtPhlowColumnedListView>
	| anExecution aView theLabels |
	anExecution := self succeededExecution.
	aView := anExecution gtSummaryFor: GtPhlowView empty.
	theLabels := self labelsIn: (self elementOfView: aView).
	self assert: (theLabels first: 2) equals: #('Property' 'Value').
	self
		assert: ((3 to: 17 by: 2) collect: [ :anIndex | theLabels at: anIndex ])
		equals: #('Label' 'State' 'Started' 'Duration' 'Ended' 'Result' 'Task process' 'Promise').
	self assert: (self valueOf: 'State' in: theLabels) equals: 'Succeeded'.
	self assert: (self valueOf: 'Started' in: theLabels) equals: anExecution startDescription.
	self assert: (self valueOf: 'Result' in: theLabels) equals: '42'.
	self
		assert: (aView itemsProviderComputation value
				collect: [ :eachRow | aView transformation transformedValueFrom: eachRow selection: #() ])
		equals: {anExecution label.
				anExecution state.
				anExecution startTimestamp.
				anExecution duration.
				anExecution endTimestamp.
				42.
				anExecution process.
				anExecution promise}.
	^ aView
]

{ #category : #'examples - tool' }
GtPhlowPromiseExecutionExamples >> summaryOfLongMultiLineResult [
	"The result row shows the first line of the value that is not empty, cut, so that the row stays readable"
	<gtExample>
	<return: #GtPhlowColumnedListView>
	| anExecution aView |
	anExecution := (GtPhlowPromiseExecution
			block: [ String cr , (String new: 150 withAll: $a) , String cr , 'last line' ]) start.
	self waitUntilFinished: anExecution.
	aView := anExecution gtSummaryFor: GtPhlowView empty.
	self
		assert: (self valueOf: 'Result' in: (self labelsIn: (self elementOfView: aView)))
		equals: (String new: 97 withAll: $a) , '...'.
	^ aView
]

{ #category : #'examples - tool' }
GtPhlowPromiseExecutionExamples >> summaryOfNotStartedExecution [
	"Before the execution started, the objects it will use are missing"
	<gtExample>
	<return: #GtPhlowColumnedListView>
	| aView theLabels |
	aView := self notStartedExecution gtSummaryFor: GtPhlowView empty.
	theLabels := self labelsIn: (self elementOfView: aView).
	self
		assert: (#('Started' 'Duration' 'Ended' 'Result' 'Task process' 'Promise')
				collect: [ :eachProperty | self valueOf: eachProperty in: theLabels ])
		equals: #('-' '-' '-' '-' '-' '-').
	^ aView
]

{ #category : #'examples - tool update' }
GtPhlowPromiseExecutionExamples >> tabAddedAfterExecutionSucceededAsksForToolUpdate [
	"The result may come between building the composite tool and adding its tabs to the scene graph. The wish is fired from a task of the tab, not while the tab is added"
	<gtExample>
	<return: #BrTab>
	| anExecution aTab aSpace theWishes |
	anExecution := GtPhlowPromiseExecution block: [ 42 ].
	aTab := self tabOf: anExecution.
	theWishes := self wishesFiredBy: aTab.
	anExecution start.
	self waitUntilFinished: anExecution.
	aSpace := BlSpace new.
	aSpace root addChild: aTab.
	self assert: theWishes isEmpty.
	aSpace pulse.
	self assert: theWishes size equals: 1.
	^ aTab
]

{ #category : #'examples - tool update' }
GtPhlowPromiseExecutionExamples >> tabAsksForToolUpdateWhenExecutionFails [
	"An error is a result too: the pane shows its tools"
	<gtExample>
	<return: #BrTab>
	| anExecution aTab aSpace theWishes |
	anExecution := GtPhlowPromiseExecution block: [ 1 / 0 ].
	aTab := self tabOf: anExecution.
	theWishes := self wishesFiredBy: aTab.
	anExecution start.
	self waitUntilFinished: anExecution.
	aSpace := BlSpace new.
	aSpace root addChild: aTab.
	self assert: theWishes isEmpty.
	aSpace pulse.
	self assert: theWishes size equals: 1.
	^ aTab
]

{ #category : #'examples - tool update' }
GtPhlowPromiseExecutionExamples >> tabAsksForToolUpdateWhenExecutionIsTerminated [
	"Terminate asks, once, for the pane to be built again, for the finished execution"
	<gtExample>
	<return: #BrTab>
	| aSemaphore anExecution aTab aSpace theWishes |
	aSemaphore := Semaphore new.
	^ [ anExecution := self runningExecutionWaitingOn: aSemaphore.
		aTab := self tabOf: anExecution.
		theWishes := self wishesFiredBy: aTab.
		aSpace := BlSpace new.
		aSpace root addChild: aTab.
		anExecution terminate.
		self waitUntil: [ aSpace pulse. theWishes notEmpty ].
		aSpace pulse.
		self assert: theWishes size equals: 1.
		aTab ] ensure: [ aSemaphore signal ]
]

{ #category : #'examples - tool update' }
GtPhlowPromiseExecutionExamples >> tabAsksForToolUpdateWhenExecutionSucceeds [
	"The tab of the Execution tool stays in the scene graph whichever tab is selected; it fires the tool update wish, once"
	<gtExample>
	<return: #BrTab>
	| aSemaphore anExecution aTab aSpace theWishes |
	aSemaphore := Semaphore new.
	^ [ anExecution := self runningExecutionWaitingOn: aSemaphore.
		aTab := self tabOf: anExecution.
		theWishes := self wishesFiredBy: aTab.
		aSpace := BlSpace new.
		aSpace root addChild: aTab.
		aSpace pulse.
		self assert: theWishes isEmpty.
		aSemaphore signal.
		self waitUntil: [ aSpace pulse. theWishes notEmpty ].
		aSpace pulse.
		self assert: theWishes size equals: 1.
		aTab ] ensure: [ aSemaphore signal ]
]

{ #category : #private }
GtPhlowPromiseExecutionExamples >> tabLabelsIn: anElement [
	^ ((self tabsIn: anElement) collect: [ :eachTab | eachTab label asString ]) asArray
]

{ #category : #private }
GtPhlowPromiseExecutionExamples >> tabNamed: aString in: anElement [
	^ (self tabsIn: anElement) detect: [ :eachTab | eachTab label asString = aString ]
]

{ #category : #private }
GtPhlowPromiseExecutionExamples >> tabOf: anExecution [
	| aTab |
	(GtPhlowPromiseExecutionTool execution: anExecution) asTabDo: [ :eachTab | aTab := eachTab ].
	^ aTab
]

{ #category : #'examples - tool' }
GtPhlowPromiseExecutionExamples >> tabTitleFollowsTheExecution [
	"The tab names its pane after the tool of the current state, in the tab's own process: the execution with its state while it runs, then the first tool of its value. The title goes before the request to build the pane again, which removes the tab"

	<gtExample>
	<return: #OrderedCollection>
	| aSemaphore anExecution aTab aSpace theWishes |
	aSemaphore := Semaphore new.
	anExecution := (GtPhlowPromiseExecution
			block: [ aSemaphore wait.
				42 ])
			label: 'Gated';
			yourself.
	aTab := self tabOf: anExecution.
	theWishes := OrderedCollection new.
	aTab
		when: GtPhlowChangeTitleWish
		do: [ :aWish | theWishes add: aWish label asString ].
	aTab when: GtPhlowToolUpdateWish do: [ :aWish | theWishes add: #toolUpdate ].
	^ [ anExecution start.
	self waitUntil: [ anExecution state isRunning ].
	self assert: theWishes isEmpty.
	aSpace := BlSpace new.
	aSpace root addChild: aTab.
	aSpace pulse.
	self assert: theWishes notEmpty.
	self assert: (theWishes allSatisfy: [ :each | each = 'Gated (Running)' ]).
	theWishes removeAll.
	aSemaphore signal.
	self waitUntilFinished: anExecution.
	aSpace pulse.
	self
		assert: theWishes asArray
		equals: {42 gtDefaultInspectorTool title.
				#toolUpdate}.
	theWishes ] ensure: [ aSemaphore signal ]
]

{ #category : #'examples - tool' }
GtPhlowPromiseExecutionExamples >> tabTitleOfFailedExecution [
	"An error is a result too: the tab names its pane after the first tool of the error"

	<gtExample>
	<return: #OrderedCollection>
	| anExecution aTab aSpace theTitles |
	anExecution := (GtPhlowPromiseExecution block: [ 1 / 0 ])
			label: 'Divide';
			yourself.
	aTab := self tabOf: anExecution.
	theTitles := OrderedCollection new.
	aTab
		when: GtPhlowChangeTitleWish
		do: [ :aWish | theTitles add: aWish label asString ].
	anExecution start.
	self waitUntilFinished: anExecution.
	aSpace := BlSpace new.
	aSpace root addChild: aTab.
	aSpace pulse.
	self assert: theTitles notEmpty.
	self
		assert: (theTitles
				allSatisfy: [ :each | each = anExecution state result gtDefaultInspectorTool title ]).
	self assert: (theTitles first includesSubstring: 'ZeroDivide').
	^ theTitles
]

{ #category : #private }
GtPhlowPromiseExecutionExamples >> tabsIn: anElement [
	^ (anElement query // BrTab) all select: [ :eachTab | eachTab phlow isToolLabel ]
]

{ #category : #'examples - tool' }
GtPhlowPromiseExecutionExamples >> terminateActionTerminatesTheExecution [
	<gtExample>
	<return: #GtPhlowPromiseExecution>
	| aSemaphore anExecution aButton |
	aSemaphore := Semaphore new.
	^ [ anExecution := self runningExecutionWaitingOn: aSemaphore.
		aButton := (self toolElementOf: (GtPhlowPromiseExecutionTool execution: anExecution)) query // #terminate.
		aButton anyOne viewModel clickEvent: BlClickEvent new.
		self waitUntilFinished: anExecution.
		self assert: anExecution state label equals: 'Terminated'.
		anExecution ] ensure: [ aSemaphore signal ]
]

{ #category : #'examples - termination' }
GtPhlowPromiseExecutionExamples >> terminatedNotStartedExecution [
	<gtExample>
	<return: #GtPhlowPromiseExecution>
	| anExecution hasRun |
	hasRun := false.
	anExecution := GtPhlowPromiseExecution block: [ hasRun := true ].
	anExecution terminate.
	self assert: anExecution state class equals: GtPhlowPromiseExecutionTerminatedState.
	anExecution start.
	self assert: anExecution promise isNil.
	self assert: anExecution state class equals: GtPhlowPromiseExecutionTerminatedState.
	self assert: hasRun not.
	^ anExecution
]

{ #category : #'examples - termination' }
GtPhlowPromiseExecutionExamples >> terminatedRunningExecution [
	<gtExample>
	<return: #GtPhlowPromiseExecution>
	| anExecution hasEntered hasUnwound |
	hasEntered := Semaphore new.
	hasUnwound := false.
	anExecution := (GtPhlowPromiseExecution
			block: [ [ hasEntered signal.
				Semaphore new wait ] ensure: [ hasUnwound := true ] ]) start.
	^ [ self waitFor: hasEntered.
		anExecution terminate.
		self waitUntilFinished: anExecution.
		self assert: anExecution state class equals: GtPhlowPromiseExecutionTerminatedState.
		self waitUntil: [ hasUnwound ].
		self assert: anExecution endTimestamp notNil.
		anExecution terminate.
		self assert: anExecution state class equals: GtPhlowPromiseExecutionTerminatedState.
		anExecution ] ensure: [ anExecution terminate ]
]

{ #category : #'examples - termination' }
GtPhlowPromiseExecutionExamples >> terminatedTaskProcess [
	"A task process terminated by someone else does not settle the promise: the execution finishes as terminated. The worker notices the dead task only after its timeout of 60 seconds: the example uses a group of its own, with several workers"
	<gtExample>
	<return: #GtPhlowPromiseExecution>
	| anExecution hasEntered |
	hasEntered := Semaphore new.
	anExecution := (GtPhlowPromiseExecution block: [ hasEntered signal. Semaphore new wait ])
			configuration: (AsyncFutureExecutionConfiguration new
					userBackgroundPriority;
					customGroup: #GtPhlowPromiseExecutionExamplesTerminatedTaskProcess;
					yourself);
			start.
	^ [ self waitFor: hasEntered.
		anExecution process terminate.
		self waitUntilFinished: anExecution.
		self assert: anExecution state class equals: GtPhlowPromiseExecutionTerminatedState.
		anExecution ] ensure: [ anExecution terminate ]
]

{ #category : #'examples - termination' }
GtPhlowPromiseExecutionExamples >> terminatedWaitingExecution [
	"Terminated while it waits for a worker, the execution does not run its block"
	<gtExample>
	<return: #GtPhlowPromiseExecution>
	| aSemaphore aFirstExecution aSecondExecution hasRun |
	aSemaphore := Semaphore new.
	hasRun := false.
	aFirstExecution := (GtPhlowPromiseExecution block: [ aSemaphore wait. 1 ])
			configuration: self oneWorkerConfiguration;
			start.
	^ [ self waitUntil: [ aFirstExecution state isRunning ].
		aSecondExecution := (GtPhlowPromiseExecution block: [ hasRun := true ])
				configuration: self oneWorkerConfiguration;
				start.
		aSecondExecution terminate.
		self waitUntilFinished: aSecondExecution.
		self assert: aSecondExecution state class equals: GtPhlowPromiseExecutionTerminatedState.
		aSemaphore signal.
		self waitUntilFinished: aFirstExecution.
		(Delay forMilliseconds: 50) wait.
		self assert: hasRun not.
		aSecondExecution ] ensure: [ aSemaphore signal ]
]

{ #category : #'examples - termination' }
GtPhlowPromiseExecutionExamples >> terminatedWhileStarting [
	"Terminated before its future was created, the execution stays terminated and its block does not run"
	<gtExample>
	<return: #GtPhlowPromiseExecution>
	| anExecution hasRun theStates |
	hasRun := false.
	theStates := OrderedCollection new.
	anExecution := GtPhlowPromiseExecution block: [ hasRun := true ].
	anExecution announcer
		when: GtPhlowPromiseExecutionStateChanged
		do: [ :anAnnouncement |
			theStates add: anAnnouncement state label.
			anAnnouncement state class = GtPhlowPromiseExecutionWaitingState
				ifTrue: [ anExecution terminate ] ]
		for: self.
	anExecution start.
	self waitUntil: [ anExecution promise isSettled ].
	self assert: theStates asArray equals: #('Waiting for a worker' 'Terminated').
	self assert: hasRun not.
	^ anExecution
]

{ #category : #private }
GtPhlowPromiseExecutionExamples >> toolElementOf: aTool [
	| aToolElement |
	aTool asElementDo: [ :anElement | aToolElement := anElement ].
	BlSpace new root addChild: aToolElement.
	^ aToolElement
]

{ #category : #private }
GtPhlowPromiseExecutionExamples >> toolNamesOf: aTool [
	^ (self toolsOf: aTool) collect: [ :eachTool | eachTool name asString ]
]

{ #category : #private }
GtPhlowPromiseExecutionExamples >> toolsOf: aTool [
	| theTools |
	theTools := OrderedCollection new.
	aTool simpleToolsDo: [ :eachTool | theTools add: eachTool ].
	^ theTools asArray
]

{ #category : #'examples - tool update' }
GtPhlowPromiseExecutionExamples >> toolsOfTerminatedExecution [
	"Without a result, a finished execution shows only the inspector on it, named Execution"
	<gtExample>
	<return: #Array>
	| anExecution theTools |
	anExecution := self terminatedNotStartedExecution.
	theTools := self toolsOf: anExecution gtDefaultInspectorTool.
	self assert: (theTools collect: [ :eachTool | eachTool name asString ]) equals: #('Execution').
	self assert: theTools first class equals: GtInspectorTool.
	self assert: theTools first object equals: anExecution.
	^ theTools
]

{ #category : #'examples - tool' }
GtPhlowPromiseExecutionExamples >> toolsOfValueWithoutExecutionTool [
	"Without the Execution tool for a value, the pane of a succeeded execution has only the tools of its value, as when the value itself is spawned. An error is still followed by the Execution tool"

	<gtExample>
	<return: #GtPhlowPromiseExecution>
	| aValue anExecution aFailedExecution |
	aValue := GtPhlowPromiseExecutionStateChanged.
	anExecution := (GtPhlowPromiseExecution block: [ aValue ])
			withoutExecutionToolWithValue;
			start.
	aFailedExecution := (GtPhlowPromiseExecution block: [ 1 / 0 ])
			withoutExecutionToolWithValue;
			start.
	self waitUntilFinished: anExecution.
	self waitUntilFinished: aFailedExecution.
	self
		assert: (self toolNamesOf: anExecution currentTool)
		equals: (self toolNamesOf: aValue gtDefaultInspectorTool).
	self
		assert: ((self toolNamesOf: anExecution currentTool) includes: 'Execution') not.
	self
		assert: (self toolNamesOf: aFailedExecution currentTool) last
		equals: 'Execution'.
	^ anExecution
]

{ #category : #private }
GtPhlowPromiseExecutionExamples >> valueOf: aProperty in: theLabels [
	"Answer the label that follows the label of a property: its value, in the labels of a table of properties"
	^ theLabels at: (theLabels indexOf: aProperty) + 1
]

{ #category : #private }
GtPhlowPromiseExecutionExamples >> viewTabLabelsIn: anElement [
	^ (((anElement query // BrTab) all reject: [ :eachTab | eachTab phlow isToolLabel ])
		collect: [ :eachTab | eachTab label asString ]) asArray
]

{ #category : #private }
GtPhlowPromiseExecutionExamples >> waitFor: aSemaphore [
	self assert: (aSemaphore waitTimeoutSeconds: 5) not
]

{ #category : #private }
GtPhlowPromiseExecutionExamples >> waitUntil: aBlock [
	| aCount |
	aCount := 0.
	[ aBlock value or: [ aCount > 500 ] ]
		whileFalse: [ aCount := aCount + 1.
			(Delay forMilliseconds: 10) wait ].
	self assert: aBlock value
]

{ #category : #private }
GtPhlowPromiseExecutionExamples >> waitUntilFinished: anExecution [
	self waitUntil: [ anExecution isFinished ]
]

{ #category : #'examples - states' }
GtPhlowPromiseExecutionExamples >> waitingExecution [
	"With one worker, a second execution waits until the first one ends"
	<gtExample>
	<return: #GtPhlowPromiseExecution>
	| aSemaphore aFirstExecution aSecondExecution |
	aSemaphore := Semaphore new.
	aFirstExecution := (GtPhlowPromiseExecution block: [ aSemaphore wait. 1 ])
			configuration: self oneWorkerConfiguration;
			start.
	^ [ self waitUntil: [ aFirstExecution state isRunning ].
		aSecondExecution := (GtPhlowPromiseExecution block: [ 2 ])
				configuration: self oneWorkerConfiguration;
				start.
		(Delay forMilliseconds: 50) wait.
		self assert: aSecondExecution state class equals: GtPhlowPromiseExecutionWaitingState.
		self assert: aSecondExecution startTimestamp isNil.
		aSemaphore signal.
		self waitUntilFinished: aSecondExecution.
		self assert: aFirstExecution state value equals: 1.
		self assert: aSecondExecution state value equals: 2.
		aSecondExecution ] ensure: [ aSemaphore signal ]
]

{ #category : #private }
GtPhlowPromiseExecutionExamples >> wishesFiredBy: anElement [
	| theWishes |
	theWishes := OrderedCollection new.
	anElement when: GtPhlowToolUpdateWish do: [ :aWish | theWishes add: aWish ].
	^ theWishes
]
