"
I exemplify {{gtClass:GtPhlowColumnedListView}}. 


"
Class {
	#name : #GtPhlowColumnedListViewExamples,
	#superclass : #GtPhlowViewExamples,
	#traits : 'TGtPhlowSendTransformationExamples',
	#classTraits : 'TGtPhlowSendTransformationExamples classTrait',
	#instVars : [
		'futuresCount',
		'pendingsCount',
		'successesCount'
	],
	#category : #'GToolkit-Phlow-Examples-Views'
}

{ #category : #'examples - text future' }
GtPhlowColumnedListViewExamples >> assert: aScripter labelTextAndUserData: aLabelText [
	aScripter assert
		label: ('Assert cell text is "{1}"' format: { aLabelText });
		value: [ :aLabel | aLabel text asString ] equals: aLabelText;
		// GtPhlowCellElement;
		@ 2;
		/ BrLabel;
		play.

	aScripter assert
		label: 'Assert cell userData with GtPhlowTextFutureColumnContext object';
		satisfies: [ :aLabel | aLabel userData includesKey: GtPhlowTextFutureColumn name ]
			description: [ :aLabel | 'Cell label does not' ];
		// GtPhlowCellElement;
		@ 2;
		/ BrLabel;
		play
]

{ #category : #'examples - text future' }
GtPhlowColumnedListViewExamples >> assertFuturesCount: anInteger pendingsCount: anInteger1 successesCount: anInteger2 [
	self
		assert: futuresCount = anInteger
		description: [ 'Assertion failed. Got futures count {1} instead of {2}'
				format: {futuresCount.
						anInteger} ].
	self
		assert: pendingsCount = anInteger1
		description: [ 'Assertion failed. Got pendings count {1} instead of {2}'
				format: {pendingsCount.
						anInteger1} ].
	self
		assert: successesCount = anInteger2
		description: [ 'Assertion failed. Got successes count {1} instead of {2}'
				format: {successesCount.
						anInteger2} ]
]

{ #category : #examples }
GtPhlowColumnedListViewExamples >> autoUpdatedView [
	<gtExample>
	| aView anElement aCollection anAnnouncer |
	aCollection := OrderedCollection withAll: (1 to: 10).
	anAnnouncer := Announcer new.
	aView := self viewWithItems items: aCollection.
	aView updateWhen: Announcement in: [ anAnnouncer ].
	self assert: anAnnouncer numberOfSubscriptions equals: 0.
	anElement := aView asElement.
	self assert: (self listElementFor: anElement) items size equals: 10.
	self assert: anAnnouncer numberOfSubscriptions equals: 1.
	aCollection := aCollection copy addFirst: 100; yourself.
	anAnnouncer announce: Announcement new.
	self assert: (self listElementFor: anElement) items size equals: 10.
	self assert: anAnnouncer numberOfSubscriptions equals: 1.
	^ aView
]

{ #category : #helpers }
GtPhlowColumnedListViewExamples >> autoUpdatedViewInSpaceWithCondition: condition [
	| view parent element collection announcer space |
	collection := OrderedCollection withAll: (1 to: 10).
	announcer := Announcer new.
	space := BlSpace new.
	parent := BrHorizontalPane new matchParent.
	space addChild: parent.
	view := self viewWithItems items: [ collection ].
	view updateWhen: Announcement if: condition in: [ announcer ].
	self assert: announcer numberOfSubscriptions equals: 0.
	element := view asElement.
	self assert: (self listElementFor: element) items size equals: 10.
	self assert: announcer numberOfSubscriptions equals: 1.
	parent addChild: element.
	self assert: announcer numberOfSubscriptions equals: 1.
	collection := collection copy addFirst: 100; yourself.
	BlUseAsyncFeatures disableDuring: [ announcer announce: Announcement new ].
	self assert: parent childrenCount equals: 1.
	self assert: parent children first == element.
	self assert: (self listElementFor: parent children first) items size equals: 10.
	self assert: announcer numberOfSubscriptions equals: 1.
	^ view
]

{ #category : #examples }
GtPhlowColumnedListViewExamples >> autoUpdatedViewUpdatesItems [
	<gtExample>
	| aView anElement aCollection anAnnouncer |
	aCollection := OrderedCollection withAll: (1 to: 10).
	anAnnouncer := Announcer new.
	aView := self viewWithItems items: aCollection.
	aView updateWhen: Announcement in: [ anAnnouncer ].
	anElement := aView asElement.
	self assert: (self listElementFor: anElement) items size equals: 10.
	aCollection add: 11.
	anAnnouncer announce: Announcement new.
	self assert: (self listElementFor: anElement) items size equals: 11.
	^ aView
]

{ #category : #examples }
GtPhlowColumnedListViewExamples >> autoUpdatedViewWithCondition_False [
	<gtExample>
	| aView anElement aCollection anAnnouncer |
	aCollection := OrderedCollection withAll: (1 to: 10).
	anAnnouncer := Announcer new.
	aView := self viewWithItems items: aCollection.
	aView updateWhen: Announcement if: [ :announcement | false ] in: [ anAnnouncer ].
	self assert: anAnnouncer numberOfSubscriptions equals: 0.
	anElement := aView asElement.
	self assert: (self listElementFor: anElement) items size equals: 10.
	self assert: anAnnouncer numberOfSubscriptions equals: 1.
	aCollection := aCollection copy addFirst: 100; yourself.
	anAnnouncer announce: Announcement new.
	self assert: (self listElementFor: anElement) items size equals: 10.
	self assert: anAnnouncer numberOfSubscriptions equals: 1.
	^ aView
]

{ #category : #examples }
GtPhlowColumnedListViewExamples >> autoUpdatedViewWithCondition_False_InSpace [
	<gtExample>
	^ self autoUpdatedViewInSpaceWithCondition: [ :announcement | false ]
]

{ #category : #examples }
GtPhlowColumnedListViewExamples >> autoUpdatedViewWithCondition_False_WithParent [
	<gtExample>
	| aView aParent anElement aCollection anAnnouncer |
	aCollection := OrderedCollection withAll: (1 to: 10).
	anAnnouncer := Announcer new.
	aParent := BrHorizontalPane new matchParent.
	aView := self viewWithItems items: aCollection.
	aView updateWhen: Announcement if: [ :announcement | false ] in: [ anAnnouncer ].
	self assert: anAnnouncer numberOfSubscriptions equals: 0.
	anElement := aView asElement.
	self assert: (self listElementFor: anElement) items size equals: 10.
	self assert: anAnnouncer numberOfSubscriptions equals: 1.
	aParent addChild: anElement.
	aCollection := aCollection copy addFirst: 100; yourself.
	BlUseAsyncFeatures disableDuring: [ anAnnouncer announce: Announcement new ].
	self assert: (self listElementFor: anElement) items size equals: 10.
	self assert: anAnnouncer numberOfSubscriptions equals: 1.
	self assert: aParent childrenCount equals: 1.
	self assert: aParent children first == anElement.
	^ aView
]

{ #category : #examples }
GtPhlowColumnedListViewExamples >> autoUpdatedViewWithCondition_True [
	<gtExample>
	| aView anElement aCollection anAnnouncer |
	aCollection := OrderedCollection withAll: (1 to: 10).
	anAnnouncer := Announcer new.
	aView := self viewWithItems items: aCollection.
	aView updateWhen: Announcement if: [ :announcement | true ] in: [ anAnnouncer ].
	self assert: anAnnouncer numberOfSubscriptions equals: 0.
	anElement := aView asElement.
	self assert: (self listElementFor: anElement) items size equals: 10.
	self assert: anAnnouncer numberOfSubscriptions equals: 1.
	aCollection := aCollection copy addFirst: 100; yourself.
	anAnnouncer announce: Announcement new.
	self assert: (self listElementFor: anElement) items size equals: 10.
	self assert: anAnnouncer numberOfSubscriptions equals: 1.
	^ aView
]

{ #category : #examples }
GtPhlowColumnedListViewExamples >> autoUpdatedViewWithCondition_True_InSpace [
	<gtExample>
	^ self autoUpdatedViewInSpaceWithCondition: [ :announcement | true ]
]

{ #category : #examples }
GtPhlowColumnedListViewExamples >> autoUpdatedViewWithCondition_True_WithParent [
	<gtExample>
	| aView aParent anElement aCollection anAnnouncer |
	aCollection := OrderedCollection withAll: (1 to: 10).
	anAnnouncer := Announcer new.
	aParent := BrHorizontalPane new matchParent.
	aView := self viewWithItems items: aCollection.
	aView updateWhen: Announcement if: [ :announcement | true ] in: [ anAnnouncer ].
	self assert: anAnnouncer numberOfSubscriptions equals: 0.
	anElement := aView asElement.
	self assert: (self listElementFor: anElement) items size equals: 10.
	self assert: anAnnouncer numberOfSubscriptions equals: 1.
	aParent addChild: anElement.
	aCollection := aCollection copy addFirst: 100; yourself.
	BlUseAsyncFeatures disableDuring: [ anAnnouncer announce: Announcement new ].
	self assert: (self listElementFor: anElement) items size equals: 10.
	self assert: anAnnouncer numberOfSubscriptions equals: 1.
	self assert: aParent childrenCount equals: 1.
	self assert: aParent children first == anElement.
	^ aView
]

{ #category : #examples }
GtPhlowColumnedListViewExamples >> autoUpdatedView_InSpace [
	<gtExample>
	^ self autoUpdatedViewInSpaceWithCondition: [ :announcement | true ]
]

{ #category : #examples }
GtPhlowColumnedListViewExamples >> autoUpdatedView_WithParent [
	<gtExample>
	| aView aParent anElement aCollection anAnnouncer |
	aCollection := OrderedCollection withAll: (1 to: 10).
	anAnnouncer := Announcer new.
	aParent := BrHorizontalPane new matchParent.
	aView := self viewWithItems items: aCollection.
	aView updateWhen: Announcement in: [ anAnnouncer ].
	self assert: anAnnouncer numberOfSubscriptions equals: 0.
	anElement := aView asElement.
	self assert: (self listElementFor: anElement) items size equals: 10.
	self assert: anAnnouncer numberOfSubscriptions equals: 1.
	aParent addChild: anElement.
	aCollection := aCollection copy addFirst: 100; yourself.
	BlUseAsyncFeatures disableDuring: [ anAnnouncer announce: Announcement new ].
	self assert: (self listElementFor: anElement) items size equals: 10.
	self assert: anAnnouncer numberOfSubscriptions equals: 1.
	self assert: aParent childrenCount equals: 1.
	self assert: aParent children first == anElement.
	^ aView
]

{ #category : #examples }
GtPhlowColumnedListViewExamples >> columnItemIconView [
	<gtExample>
	| aView anElement aColumnedList aCellElement |
	aView := GtPhlowView empty on: self perform: #gtFourItemsWithColumnIconFor:.
	BlUseAsyncFeatures disableDuring: [ anElement := aView asElement ].
	self assertViewElement: anElement ofClass: self expectedElementClass inView: aView.
	aColumnedList := (anElement query // BrColumnedList) anyOne.
	self assert: aColumnedList class equals: BrColumnedList.
	self assert: aColumnedList items size equals: 4.
	anElement forceLayout.
	self assert: aColumnedList aptitude listElement childrenCount equals: 4.
	aCellElement := (aColumnedList aptitude listElement childAt: 1) childAt: 1.
	self assert: aCellElement class equals: GtPhlowCellElement.
	self assert: aCellElement content class equals: BrHorizontalPane.
	^ aView
]

{ #category : #examples }
GtPhlowColumnedListViewExamples >> columnItemView [
	<gtExample>
	| aView anElement aColumnedList aCellElement |
	aView := GtPhlowView empty on: self perform: #gtTenItemsWithColumnItemsFor:.
	BlUseAsyncFeatures disableDuring: [ anElement := aView asElement ].
	self assertViewElement: anElement ofClass: self expectedElementClass inView: aView.
	aColumnedList := (anElement query // BrColumnedList) anyOne.
	self assert: aColumnedList class equals: BrColumnedList.
	self assert: aColumnedList items size equals: 10.
	anElement forceLayout.
	self assert: aColumnedList aptitude listElement childrenCount equals: 10.
	aCellElement := (aColumnedList aptitude listElement childAt: 1) childAt: 1.
	self assert: aCellElement class equals: GtPhlowCellElement.
	self assert: aCellElement content class equals: BrLabel.
	self assert: aCellElement content text asString equals: '1'.
	^ aView
]

{ #category : #'examples - text future' }
GtPhlowColumnedListViewExamples >> columnTextFutureScripter [
	<gtExample>
	| aView anElement aScripter |
	aView := self columnTextFutureViewForScripter.
	anElement := aView asElementDo: [ :theElement | theElement ].
	self
		assertViewElement: anElement
		ofClass: self expectedElementClass
		inView: aView.
	aScripter := BlScripter new
			model: aView;
			element: anElement.
	aScripter assert
		label: 'Assert no selected items';
		value: [ :aList | aList selectedItems size ] equals: 0;
		// GtPhlowColumnedListId;
		play.
	self assert: aScripter labelTextAndUserData: '1'.
	self
		assertFuturesCount: 1
		pendingsCount: 1
		successesCount: 1.
	^ aScripter
]

{ #category : #'examples - text future' }
GtPhlowColumnedListViewExamples >> columnTextFutureScripter_selectRow [
	<gtExample>
	| aScripter |
	aScripter := self columnTextFutureScripter.
	self resetFutureCounts.

	aScripter
		substeps: 'Select row'
		do: [ :aStep | 
			aStep click
				label: 'Select row item';
				// GtPhlowCellElement;
				@ 2;
				play.

			aStep assert
				label: 'Assert one selected item';
				value: [ :aList | aList selectedItems size ] equals: 1;
				// GtPhlowColumnedListId;
				play.
			self assert: aStep labelTextAndUserData: '1' ].

	self
		assertFuturesCount: 0
		pendingsCount: 0
		successesCount: 0.
	^ aScripter
]

{ #category : #'examples - text future' }
GtPhlowColumnedListViewExamples >> columnTextFutureScripter_selectRow_deselectRow [
	<gtExample>
	| aScripter |
	aScripter := self columnTextFutureScripter_selectRow.
	self resetFutureCounts.

	aScripter
		substeps: 'Deselect row'
		do: [ :aStep | 
			aStep do
				label: 'Deselect row item';
				block: [ :aList | aList deselectAll ];
				// GtPhlowColumnedListId;
				play.

			aStep assert
				label: 'Assert no selected items';
				value: [ :aList | aList selectedItems size ] equals: 0;
				// GtPhlowColumnedListId;
				play.

			self assert: aStep labelTextAndUserData: '1' ].
	self
		assertFuturesCount: 0
		pendingsCount: 0
		successesCount: 0.
	^ aScripter
]

{ #category : #'examples - text future' }
GtPhlowColumnedListViewExamples >> columnTextFutureScripter_updatePhlowContent [
	<gtExample>
	| aScripter |
	aScripter := self columnTextFutureScripter.
	self resetFutureCounts.

	aScripter do
		label: 'Update list phlow content';
		block: [ :aList | aList phlow update ];
		play.

	self assert: aScripter labelTextAndUserData: '1'.
	self
		assertFuturesCount: 1
		pendingsCount: 1
		successesCount: 1.
	^ aScripter
]

{ #category : #'examples - text future' }
GtPhlowColumnedListViewExamples >> columnTextFutureScripter_updatePhlowContent_selectRow [
	<gtExample>
	| aScripter |
	aScripter := self columnTextFutureScripter_updatePhlowContent.
	self resetFutureCounts.

	aScripter
		substeps: 'Select row'
		do: [ :aStep | 
			aStep click
				label: 'Select row item';
				// GtPhlowCellElement;
				@ 2;
				play.

			aStep assert
				label: 'Assert one selected item';
				value: [ :aList | aList selectedItems size ] equals: 1;
				// GtPhlowColumnedListId;
				play.

			self assert: aStep labelTextAndUserData: '1' ].
	self
		assertFuturesCount: 0
		pendingsCount: 0
		successesCount: 0.
	^ aScripter
]

{ #category : #'examples - text future' }
GtPhlowColumnedListViewExamples >> columnTextFutureScripter_updatePhlowContent_selectRow_deselectRow [
	<gtExample>
	| aScripter |
	aScripter := self columnTextFutureScripter_updatePhlowContent_selectRow.
	self resetFutureCounts.

	aScripter
		substeps: 'Deselect row'
		do: [ :aStep | 
			aStep do
				label: 'Deselect row item';
				block: [ :aList | aList deselectAll ];
				// GtPhlowColumnedListId;
				play.

			aStep assert
				label: 'Assert no selected items';
				value: [ :aList | aList selectedItems size ] equals: 0;
				// GtPhlowColumnedListId;
				play.

			self assert: aStep labelTextAndUserData: '1' ].
	self
		assertFuturesCount: 0
		pendingsCount: 0
		successesCount: 0.
	^ aScripter
]

{ #category : #'examples - text future' }
GtPhlowColumnedListViewExamples >> columnTextFutureView [
	<gtExample>
	| aView anElement |
	aView := GtPhlowView empty on: self perform: #gtTextFutureFor:.
	anElement := aView asElementDo: [ :theElement | theElement ].
	self
		assertViewElement: anElement
		ofClass: self expectedElementClass
		inView: aView.

	^ aView
]

{ #category : #'examples - text future' }
GtPhlowColumnedListViewExamples >> columnTextFutureViewForScripter [
	"The computation waits until the pending view is used. Otherwise it may finish before the cell asks for the pending view, and the pending view is not used at all"

	<gtExample>
	| aPendingGate |
	aPendingGate := Semaphore new.
	^ GtPhlowView empty columnedList
		title: 'column:textFuture: usage';
		items: [ 1 to: 1 ];
		column: 'x' number: [ :x | x ];
		column: 'x**x (future)'
			textFuture: [ :x :aRowIndex :aContext | 
				aPendingGate waitTimeoutMilliseconds: 10 seconds asMilliSeconds.
				futuresCount := futuresCount + 1.
				x ** x ]
			pending: [ :x :aRowIndex :aContext | 
				pendingsCount := pendingsCount + 1.
				aPendingGate signal.
				'...' asRopedText foreground: aContext theme button disabledTextColor ]
			success: [ :aResult :aContext | 
				successesCount := successesCount + 1.
				aResult ]
]

{ #category : #'examples - text future' }
GtPhlowColumnedListViewExamples >> columnTextFutureWithErrorInExecutionComputationScripter [
	<gtExample>
	| aView anElement aScripter |
	aView := self columnTextFutureWithErrorInExecutionConfigurationViewForScripter.
	anElement := aView asElementDo: [ :theElement | theElement ].
	self
		assertViewElement: anElement
		ofClass: self expectedElementClass
		inView: aView.
	aScripter := BlScripter new
			model: aView;
			element: anElement.

	aScripter assert
		label: 'Assert no selected items';
		value: [ :aList | aList selectedItems size ] equals: 0;
		// GtPhlowColumnedListId;
		play.

	aScripter assert
		label: 'Assert cell displays debug button';
		exists;
		// GtPhlowCellElement;
		@ 2;
		/ BrLabel;
		// #futureExcecutionConfigurationException;
		play.

	self assert: aScripter labelTextAndUserData: '1'.
	self
		assertFuturesCount: 1
		pendingsCount: 1
		successesCount: 1.
	^ aScripter
]

{ #category : #'examples - text future' }
GtPhlowColumnedListViewExamples >> columnTextFutureWithErrorInExecutionConfigurationViewForScripter [
	<gtExample>
	^ GtPhlowView empty columnedList
		title: 'column:textFuture: usage';
		items: [ 1 to: 1 ];
		column: 'x' number: [ :x | x ];
		column: 'x**x (future)'
			textFuture: [ :x :aRowIndex :aContext | 
				futuresCount := futuresCount + 1.
				x ** x ]
			executionConfiguration: [ :aConfig | 
				ZeroDivide new
					messageText: 'in execution configuration';
					signal.
				aConfig ]
			pending: [ :x :aRowIndex :aContext | 
				pendingsCount := pendingsCount + 1.
				'...' asRopedText foreground: aContext theme button disabledTextColor ]
			success: [ :aResult :aContext | 
				successesCount := successesCount + 1.
				aResult ]
]

{ #category : #'examples - text future' }
GtPhlowColumnedListViewExamples >> columnTextFutureWithErrorInFutureScripter [
	<gtExample>
	| aView anElement aScripter |
	aView := self columnTextFutureWithErrorInFutureViewForScripter.
	anElement := aView asElementDo: [ :theElement | theElement ].
	self
		assertViewElement: anElement
		ofClass: self expectedElementClass
		inView: aView.
	aScripter := BlScripter new
			model: aView;
			element: anElement.

	aScripter assert
		label: 'Assert no selected items';
		value: [ :aList | aList selectedItems size ] equals: 0;
		// GtPhlowColumnedListId;
		play.

	aScripter assert
		label: 'Assert cell displays debug button';
		exists;
		// GtPhlowCellElement;
		@ 2;
		/ BrLabel;
		// #futureException;
		play.

	self assert: aScripter labelTextAndUserData: ''.
	self
		assertFuturesCount: 1
		pendingsCount: 1
		successesCount: 0.
	^ aScripter
]

{ #category : #'examples - text future' }
GtPhlowColumnedListViewExamples >> columnTextFutureWithErrorInFutureScripter_selectRow [
	<gtExample>
	| aScripter |
	aScripter := self columnTextFutureWithErrorInFutureScripter.
	self resetFutureCounts.

	aScripter
		substeps: 'Select row'
		do: [ :aStep | 
			aStep click
				label: 'Select row item';
				// GtPhlowCellElement;
				@ 1;
				play.

			aStep assert
				label: 'Assert one selected item';
				value: [ :aList | aList selectedItems size ] equals: 1;
				// GtPhlowColumnedListId;
				play.

			aStep assert
				label: 'Assert cell displays debug button';
				exists;
				// GtPhlowCellElement;
				@ 2;
				/ BrLabel;
				// #futureException;
				play.

			self assert: aStep labelTextAndUserData: '' ].
	self
		assertFuturesCount: 0
		pendingsCount: 0
		successesCount: 0.
	^ aScripter
]

{ #category : #'examples - text future' }
GtPhlowColumnedListViewExamples >> columnTextFutureWithErrorInFutureScripter_selectRow_deselectRow [
	<gtExample>
	| aScripter |
	aScripter := self columnTextFutureWithErrorInFutureScripter_selectRow.
	self resetFutureCounts.

	aScripter
		substeps: 'Deselect row'
		do: [ :aStep | 
			aStep do
				label: 'Deselect row item';
				block: [ :aList | aList deselectAll ];
				// GtPhlowColumnedListId;
				play.

			aStep assert
				label: 'Assert no selected items';
				value: [ :aList | aList selectedItems size ] equals: 0;
				// GtPhlowColumnedListId;
				play.

			self assert: aStep labelTextAndUserData: '' ].
	self
		assertFuturesCount: 0
		pendingsCount: 0
		successesCount: 0.
	^ aScripter
]

{ #category : #'examples - text future' }
GtPhlowColumnedListViewExamples >> columnTextFutureWithErrorInFutureView [
	<gtExample>
	| aView anElement aScripter |
	aView := GtPhlowView empty on: self perform: #gtTextFutureErrorInFutureFor:.
	anElement := aView asElementDo: [ :theElement | theElement ].
	self
		assertViewElement: anElement
		ofClass: self expectedElementClass
		inView: aView.
	aScripter := BlScripter new
			model: aView;
			element: anElement.

	^ aView
]

{ #category : #'examples - text future' }
GtPhlowColumnedListViewExamples >> columnTextFutureWithErrorInFutureViewForScripter [
	<gtExample>
	^ GtPhlowView empty columnedList
		title: 'column:textFuture: usage';
		items: [ 1 to: 1 ];
		column: 'x' number: [ :x | x ];
		column: 'x**x (future)'
			textFuture: [ :x :aRowIndex :aContext | 
				futuresCount := futuresCount + 1.
				ZeroDivide new messageText: 'in text future'; signal.
				x ** x ]
			pending: [ :x :aRowIndex :aContext | 
				pendingsCount := pendingsCount + 1.
				'...' asRopedText foreground: aContext theme button disabledTextColor ]
			success: [ :aResult :aContext | 
				successesCount := successesCount + 1.
				aResult ]
]

{ #category : #'examples - text future' }
GtPhlowColumnedListViewExamples >> columnTextFutureWithErrorInPendingScripter [
	<gtExample>
	| aView anElement aScripter |
	aView := self columnTextFutureWithErrorInPendingViewForScripter.
	anElement := aView asElementDo: [ :theElement | theElement ].
	self
		assertViewElement: anElement
		ofClass: self expectedElementClass
		inView: aView.
	aScripter := BlScripter new
			model: aView;
			element: anElement.

	aScripter assert
		label: 'Assert no selected items';
		value: [ :aList | aList selectedItems size ] equals: 0;
		// GtPhlowColumnedListId;
		play.

	aScripter assert
		label: 'Assert cell displays debug button';
		exists;
		// GtPhlowCellElement;
		@ 2;
		/ BrLabel;
		// #futurePendingException;
		play.

	self assert: aScripter labelTextAndUserData: '1'.
	self
		assertFuturesCount: 1
		pendingsCount: 1
		successesCount: 1.
	^ aScripter
]

{ #category : #'examples - text future' }
GtPhlowColumnedListViewExamples >> columnTextFutureWithErrorInPendingScripter_selectRow [
	<gtExample>
	| aScripter |
	aScripter := self columnTextFutureWithErrorInPendingScripter.
	self resetFutureCounts.

	aScripter
		substeps: 'Select row'
		do: [ :aStep | 
			aStep click
				label: 'Select row item';
				// GtPhlowCellElement;
				@ 1;
				play.

			aStep assert
				label: 'Assert one selected item';
				value: [ :aList | aList selectedItems size ] equals: 1;
				// GtPhlowColumnedListId;
				play.

			aStep assert
				label: 'Assert cell displays debug button';
				exists;
				// GtPhlowCellElement;
				@ 2;
				/ BrLabel;
				// #futurePendingException;
				play.

			self assert: aStep labelTextAndUserData: '1' ].
	self
		assertFuturesCount: 0
		pendingsCount: 0
		successesCount: 0.
	^ aScripter
]

{ #category : #'examples - text future' }
GtPhlowColumnedListViewExamples >> columnTextFutureWithErrorInPendingScripter_selectRow_deselectRow [
	<gtExample>
	| aScripter |
	aScripter := self columnTextFutureWithErrorInPendingScripter_selectRow.
	self resetFutureCounts.

	aScripter
		substeps: 'Deselect row'
		do: [ :aStep | 
			aStep do
				label: 'Deselect row item';
				block: [ :aList | aList deselectAll ];
				// GtPhlowColumnedListId;
				play.

			aStep assert
				label: 'Assert no selected items';
				value: [ :aList | aList selectedItems size ] equals: 0;
				// GtPhlowColumnedListId;
				play.

			self assert: aStep labelTextAndUserData: '1' ].
	self
		assertFuturesCount: 0
		pendingsCount: 0
		successesCount: 0.
	^ aScripter
]

{ #category : #'examples - text future' }
GtPhlowColumnedListViewExamples >> columnTextFutureWithErrorInPendingView [
	<gtExample>
	| aView anElement aScripter |
	aView := GtPhlowView empty on: self perform: #gtTextFutureErrorInPendingFor:.
	anElement := aView asElementDo: [ :theElement | theElement ].
	self
		assertViewElement: anElement
		ofClass: self expectedElementClass
		inView: aView.
	aScripter := BlScripter new
			model: aView;
			element: anElement.

	^ aView
]

{ #category : #'examples - text future' }
GtPhlowColumnedListViewExamples >> columnTextFutureWithErrorInPendingViewForScripter [
	<gtExample>
	^ GtPhlowView empty columnedList
		title: 'column:textFuture: usage';
		items: [ 1 to: 1 ];
		column: 'x' number: [ :x | x ];
		column: 'x**x (future)'
			textFuture: [ :x :aRowIndex :aContext | 
				futuresCount := futuresCount + 1.
				x ** x ]
			pending: [ :x :aRowIndex :aContext | 
				pendingsCount := pendingsCount + 1.
				ZeroDivide new messageText: 'in pending'; signal.
				'...' asRopedText foreground: aContext theme button disabledTextColor ]
			success: [ :aResult :aContext | 
				successesCount := successesCount + 1.
				aResult ]
]

{ #category : #'examples - text future' }
GtPhlowColumnedListViewExamples >> columnTextFutureWithErrorInSuccessScripter [
	<gtExample>
	| aView anElement aScripter |
	aView := self columnTextFutureWithErrorInSuccessViewForScripter.
	anElement := aView asElementDo: [ :theElement | theElement ].
	self
		assertViewElement: anElement
		ofClass: self expectedElementClass
		inView: aView.
	aScripter := BlScripter new
			model: aView;
			element: anElement.

	aScripter assert
		label: 'Assert no selected items';
		value: [ :aList | aList selectedItems size ] equals: 0;
		// GtPhlowColumnedListId;
		play.

	aScripter assert
		label: 'Assert cell displays debug button';
		exists;
		// GtPhlowCellElement;
		@ 2;
		/ BrLabel;
		// #futureSuccessException;
		play.

	self assert: aScripter labelTextAndUserData: ''.
	self
		assertFuturesCount: 1
		pendingsCount: 1
		successesCount: 1.
	^ aScripter
]

{ #category : #'examples - text future' }
GtPhlowColumnedListViewExamples >> columnTextFutureWithErrorInSuccessScripter_selectRow [
	<gtExample>
	| aScripter |
	aScripter := self columnTextFutureWithErrorInSuccessScripter.
	self resetFutureCounts.

	aScripter
		substeps: 'Select row'
		do: [ :aStep | 
			aStep click
				label: 'Select row item';
				// GtPhlowCellElement;
				@ 1;
				play.

			aStep assert
				label: 'Assert one selected item';
				value: [ :aList | aList selectedItems size ] equals: 1;
				// GtPhlowColumnedListId;
				play.

			aStep assert
				label: 'Assert cell displays debug button';
				exists;
				// GtPhlowCellElement;
				@ 2;
				/ BrLabel;
				// #futureSuccessException;
				play.

			self assert: aStep labelTextAndUserData: '' ].
	self
		assertFuturesCount: 0
		pendingsCount: 0
		successesCount: 0.
	^ aScripter
]

{ #category : #'examples - text future' }
GtPhlowColumnedListViewExamples >> columnTextFutureWithErrorInSuccessScripter_selectRow_deselectRow [
	<gtExample>
	| aScripter |
	aScripter := self columnTextFutureWithErrorInSuccessScripter_selectRow.
	self resetFutureCounts.

	aScripter
		substeps: 'Deselect row'
		do: [ :aStep | 
			aStep do
				label: 'Deselect row item';
				block: [ :aList | aList deselectAll ];
				// GtPhlowColumnedListId;
				play.

			aStep assert
				label: 'Assert no selected items';
				value: [ :aList | aList selectedItems size ] equals: 0;
				// GtPhlowColumnedListId;
				play.

			self assert: aStep labelTextAndUserData: '' ].
	self
		assertFuturesCount: 0
		pendingsCount: 0
		successesCount: 0.
	^ aScripter
]

{ #category : #'examples - text future' }
GtPhlowColumnedListViewExamples >> columnTextFutureWithErrorInSuccessView [
	<gtExample>
	| aView anElement aScripter |
	aView := GtPhlowView empty on: self perform: #gtTextFutureErrorInSuccessFor:.
	anElement := aView asElementDo: [ :theElement | theElement ].
	self
		assertViewElement: anElement
		ofClass: self expectedElementClass
		inView: aView.
	aScripter := BlScripter new
			model: aView;
			element: anElement.

	^ aView
]

{ #category : #'examples - text future' }
GtPhlowColumnedListViewExamples >> columnTextFutureWithErrorInSuccessViewForScripter [
	<gtExample>
	^ GtPhlowView empty columnedList
		title: 'column:textFuture: usage';
		items: [ 1 to: 1 ];
		column: 'x' number: [ :x | x ];
		column: 'x**x (future)'
			textFuture: [ :x :aRowIndex :aContext | 
				futuresCount := futuresCount + 1.
				x ** x ]
			pending: [ :x :aRowIndex :aContext | 
				pendingsCount := pendingsCount + 1.
				'...' asRopedText foreground: aContext theme button disabledTextColor ]
			success: [ :aResult :aContext | 
				successesCount := successesCount + 1.
				ZeroDivide new messageText: 'in success'; signal.
				aResult ]
]

{ #category : #'examples - text future' }
GtPhlowColumnedListViewExamples >> columnTextFutureWithExecutionComputationScripter [
	<gtExample>
	| aView anElement aScripter |
	aView := self columnTextFutureWithExecutionConfigurationViewForScripter.
	anElement := aView asElementDo: [ :theElement | theElement ].
	self
		assertViewElement: anElement
		ofClass: self expectedElementClass
		inView: aView.
	aScripter := BlScripter new
			model: aView;
			element: anElement.

	aScripter assert
		label: 'Assert no selected items';
		value: [ :aList | aList selectedItems size ] equals: 0;
		// GtPhlowColumnedListId;
		play.

	aScripter assert
		label: 'Assert cell displays debug button';
		notExists;
		// GtPhlowCellElement;
		@ 2;
		/ BrLabel;
		// #futureExcecutionConfigurationException;
		play.

	self assert: aScripter labelTextAndUserData: '1'.
	self
		assertFuturesCount: 1
		pendingsCount: 1
		successesCount: 1.
	^ aScripter
]

{ #category : #'examples - text future' }
GtPhlowColumnedListViewExamples >> columnTextFutureWithExecutionConfigurationViewForScripter [
	"The computation waits until the pending view is used. Otherwise it may finish before the cell asks for the pending view, and the pending view is not used at all"

	<gtExample>
	| aPendingGate |
	aPendingGate := Semaphore new.
	^ GtPhlowView empty columnedList
		title: 'column:textFuture: usage';
		items: [ 1 to: 1 ];
		column: 'x' number: [ :x | x ];
		column: 'x**x (future)'
			textFuture: [ :x :aRowIndex :aContext | 
				aPendingGate waitTimeoutMilliseconds: 10 seconds asMilliSeconds.
				futuresCount := futuresCount + 1.
				x ** x ]
			executionConfiguration: [ :aConfig | AsyncFutureExecutionConfiguration new ]
			pending: [ :x :aRowIndex :aContext | 
				pendingsCount := pendingsCount + 1.
				aPendingGate signal.
				'...' asRopedText foreground: aContext theme button disabledTextColor ]
			success: [ :aResult :aContext | 
				successesCount := successesCount + 1.
				aResult ]
]

{ #category : #accessing }
GtPhlowColumnedListViewExamples >> columnedListViewColumnResizing [
	<gtExample>
	| scripter |
	scripter := BlScripter new.
	scripter element: self viewWithItems asElement.
	scripter
		assertStep: [ :s | 
			s
				label: 'Check initial column widths';
				satisfies: [ :list | 
					list columns
						allSatisfy: [ :each | each columnWidth isKindOf: BrColumnProportionalWidth ] ];
				// BrColumnedList ].
	scripter
		substep: 'Move first column resizer'
		do: [ :aStep | 
			aStep mouseMoveOver id: #'x-resizer'.
			aStep mouseDown.
			aStep mouseMove by: -50 @ 0.
			aStep mouseUp.
			aStep play ].
	scripter
		assertStep: [ :s | 
			s
				label: 'Check moved column widths';
				satisfies: [ :list | 
					(list columns first columnWidth isKindOf: BrColumnFixedWidth)
						and: [ list columns second columnWidth isKindOf: BrColumnProportionalWidth ] ];
				// BrColumnedList ].
	^ scripter
]

{ #category : #accessing }
GtPhlowColumnedListViewExamples >> columnedListViewContextMenuWithMultiSelection [
	<gtExample>
	| scripter view result |
	scripter := BlScripter new.
	view := self viewWithItems.
	view withMultipleSelection.
	view contextItemLabel: 'Itself' action: [ :element :each | result := each ].
	scripter element: view asElement.
	scripter click
		// BrLabel;
		@ [ :aLabel | aLabel text asString = '7' ];
		play.
		
	scripter menuStep
		openContextMenu;
		// GtPhlowColumnedListId;
		// GtPhlowCellElement;
		// BrLabel;
		@ [ :aLabel | aLabel text asString = '7' ];
		@ 1;
		play.
		
	scripter menuStep
		clickMenuItemWithId: [ :anElement | (anElement isKindOf: BrLabel) and: [ anElement text asString = 'Itself' ] ];
		onMenuContainer;
		play.
	
	self assert: result equals: {7}.
	
	^ scripter
]

{ #category : #accessing }
GtPhlowColumnedListViewExamples >> columnedListViewContextMenuWithMultiSelectionAndNoExplicitSelection [
	<gtExample>
	| scripter view result |
	scripter := BlScripter new.
	view := self viewWithItems.
	view withMultipleSelection.
	view contextItemLabel: 'Itself' action: [ :element :each | result := each ].
	scripter element: view asElement.

	"We do not select anything first"
	
	scripter menuStep
		openContextMenu;
		// GtPhlowColumnedListId;
		// GtPhlowCellElement;
		// BrLabel;
		@ [ :aLabel | aLabel text asString = '7' ];
		@ 1;
		play.
		
	scripter menuStep
		clickMenuItemWithId: [ :anElement | (anElement isKindOf: BrLabel) and: [ anElement text asString = 'Itself' ] ];
		onMenuContainer;
		play.
	
	"But we still get the target in the menu"
	self assert: result equals: {7}.
	
	^ scripter
]

{ #category : #accessing }
GtPhlowColumnedListViewExamples >> columnedListViewContextMenuWithSingleSelection [
	<gtExample>
	| scripter view result |
	scripter := BlScripter new.
	view := self viewWithItems.
	view contextItemLabel: 'Itself' action: [ :element :each | result := each ].
	scripter element: view asElement.
	scripter click
		// BrLabel;
		@ [ :aLabel | aLabel text asString = '7' ];
		play.
		
	scripter menuStep
		openContextMenu;
		// GtPhlowColumnedListId;
		// GtPhlowCellElement;
		// BrLabel;
		@ [ :aLabel | aLabel text asString = '7' ];
		@ 1;
		play.
		
	scripter menuStep
		clickMenuItemWithId: [ :anElement | (anElement isKindOf: BrLabel) and: [ anElement text asString = 'Itself' ] ];
		onMenuContainer;
		play.
	
	self assert: result equals: 7.
	
	^ scripter
]

{ #category : #accessing }
GtPhlowColumnedListViewExamples >> columnedListViewContextMenuWithSingleSelectionAndClickOnAnotherItem [
	<gtExample>
	| scripter view result |
	scripter := BlScripter new.
	view := self viewWithItems.
	view contextItemLabel: 'Itself' action: [ :element :each | result := each ].
	scripter element: view asElement.
	scripter click
		// BrLabel;
		@ [ :aLabel | aLabel text asString = '7' ];
		play.
		
	scripter menuStep
		openContextMenu;
		// GtPhlowColumnedListId;
		// GtPhlowCellElement;
		// BrLabel;
		@ [ :aLabel | aLabel text asString = '8' ];
		@ 2;
		play.
		
	scripter menuStep
		clickMenuItemWithId: [ :anElement | (anElement isKindOf: BrLabel) and: [ anElement text asString = 'Itself' ] ];
		onMenuContainer;
		play.
	
	"We do not want to explicitly select, to be able to open a context menu of another item"
	self assert: result equals: 8.
	
	^ scripter
]

{ #category : #accessing }
GtPhlowColumnedListViewExamples >> columnedListViewContextMenuWithSingleSelectionAndNoExplicitSelection [
	<gtExample>
	| scripter view result |
	scripter := BlScripter new.
	view := self viewWithItems.
	view contextItemLabel: 'Itself' action: [ :element :each | result := each ].
	scripter element: view asElement.
	
	"We do not select anything first"
	
	scripter menuStep
		openContextMenu;
		// GtPhlowColumnedListId;
		// GtPhlowCellElement;
		// BrLabel;
		@ [ :aLabel | aLabel text asString = '7' ];
		@ 1;
		play.
		
	scripter menuStep
		clickMenuItemWithId: [ :anElement | (anElement isKindOf: BrLabel) and: [ anElement text asString = 'Itself' ] ];
		onMenuContainer;
		play.
	
	"But we still get the target in the menu"
	self assert: result equals: 7.
	
	^ scripter
]

{ #category : #examples }
GtPhlowColumnedListViewExamples >> columnedListWithHorizontalScrolling [
	<gtExample>
	| aView anElement aColumnedList aCellElement |
	aView := GtPhlowView empty on: self perform: #gtItemsWithHorizontalScrollingFor:.
	BlUseAsyncFeatures disableDuring: [ anElement := aView asElement ].
	self assertViewElement: anElement ofClass: BrScrollPane inView: aView.
	aColumnedList := (anElement query // BrColumnedList) anyOne.
	self assert: aColumnedList class equals: BrColumnedList.
	self assert: aColumnedList items size equals: 5.
	anElement forceLayout.
	self assert: aColumnedList aptitude listElement childrenCount equals: 5.
	aCellElement := (aColumnedList aptitude listElement childAt: 1) childAt: 1.
	self assert: aCellElement class equals: GtPhlowCellElement.
	self assert: aCellElement content class equals: BrLabel.
	self assert: aCellElement content text asString equals: 'Bob'.
	^ aView
]

{ #category : #'examples - support' }
GtPhlowColumnedListViewExamples >> elementItemsFor: anElement [
	"Return element items"

	<gtExample>
	| aListElement |
	aListElement := self listElementFor: anElement.
	^ aListElement items
]

{ #category : #examples }
GtPhlowColumnedListViewExamples >> emptyList [
	<gtExample>
	| view element |
	view := GtPhlowView empty columnedList.
	element := view asElement.
	self assert: (element isKindOf: BlElement).
	self assert: element children size equals: 1.
	self assert: ((element query // BrColumnedList) anyOne isKindOf: BrColumnedList).
	self assert: (element query // GtPhlowColumnedListHeaderId) anyOne parent == element children first.
	self assert: element phlow isViewTitle not.
	self assert: element phlow isViewContent.
	self assert: element phlow entity = view.
	^ view
]

{ #category : #examples }
GtPhlowColumnedListViewExamples >> errorInColumnDoCellStencil [
	<gtExample>
	| aView anElement aColumnedList aCellElement |
	aView := GtPhlowView empty on: self perform: #gtErrorInColumnDoCellStencilFor:.
	BlUseAsyncFeatures disableDuring: [ anElement := aView asElement ].
	self assertViewElement: anElement ofClass: self expectedElementClass inView: aView.
	aColumnedList := (anElement query // BrColumnedList) anyOne.
	self assert: aColumnedList items size equals: 1000.
	anElement forceLayout.
	aCellElement := (aColumnedList aptitude listElement childAt: 1) childAt: 1.
	self assert: aCellElement class equals: GtPhlowCellElement.
	self assert: aCellElement content isNil.
	self assert: aCellElement exception isNotNil.
	self assert: aCellElement exception visibility isVisible.
	^ aView
]

{ #category : #examples }
GtPhlowColumnedListViewExamples >> errorInColumnDoDataBinder [
	<gtExample>
	| aView anElement aColumnedList aCellElement |
	aView := GtPhlowView empty on: self perform: #gtErrorInColumnDoDataBinderFor:.
	BlUseAsyncFeatures disableDuring: [ anElement := aView asElement ].
	self assertViewElement: anElement ofClass: self expectedElementClass inView: aView.
	aColumnedList := (anElement query // BrColumnedList) anyOne.
	self assert: aColumnedList items size equals: 1000.
	anElement forceLayout.
	aCellElement := (aColumnedList aptitude listElement childAt: 1) childAt: 1.
	self assert: aCellElement class equals: GtPhlowCellElement.
	self assert: aCellElement content isNotNil.
	self assert: aCellElement content visibility isVisible.
	self assert: aCellElement exception isNil.
	aCellElement := (aColumnedList aptitude listElement childAt: 3) childAt: 1.
	self assert: aCellElement class equals: GtPhlowCellElement.
	self assert: aCellElement content isNotNil.
	self assert: aCellElement content visibility isGone.
	self assert: aCellElement exception isNotNil.
	self assert: aCellElement exception visibility isVisible.
	^ aView
]

{ #category : #examples }
GtPhlowColumnedListViewExamples >> errorInColumnIcon [
	<gtExample>
	| aView anElement aColumnedList aCellElement |
	aView := GtPhlowView empty on: self perform: #gtErrorInColumnIcon:.
	BlUseAsyncFeatures disableDuring: [ anElement := aView asElement ].
	self assertViewElement: anElement ofClass: self expectedElementClass inView: aView.
	aColumnedList := (anElement query // BrColumnedList) anyOne.
	self assert: aColumnedList items size > 3.
	anElement forceLayout.
	aCellElement := (aColumnedList aptitude listElement childAt: 1) childAt: 1.
	self assert: aCellElement class equals: GtPhlowCellElement.
	self assert: aCellElement content isNotNil.
	self assert: aCellElement content visibility isVisible.
	self assert: aCellElement exception isNil.
	aCellElement := (aColumnedList aptitude listElement childAt: 3) childAt: 1.
	self assert: aCellElement class equals: GtPhlowCellElement.
	self assert: aCellElement content isNotNil.
	self assert: aCellElement content visibility isGone.
	self assert: aCellElement exception isNotNil.
	self assert: aCellElement exception visibility isVisible.
	aCellElement := (aColumnedList aptitude listElement childAt: 3) childAt: 2.
	self assert: aCellElement class equals: GtPhlowCellElement.
	self assert: aCellElement content isNotNil.
	self assert: aCellElement content visibility isVisible.
	self assert: aCellElement exception isNil.
	^ aView
]

{ #category : #examples }
GtPhlowColumnedListViewExamples >> errorInColumnText [
	<gtExample>
	| aView anElement aColumnedList aCellElement |
	aView := GtPhlowView empty on: self perform: #gtErrorInColumnTextFor:.
	BlUseAsyncFeatures disableDuring: [ anElement := aView asElement ].
	self assertViewElement: anElement ofClass: self expectedElementClass inView: aView.
	aColumnedList := (anElement query // BrColumnedList) anyOne.
	self assert: aColumnedList items size equals: 1000.
	anElement forceLayout.
	aCellElement := (aColumnedList aptitude listElement childAt: 1) childAt: 1.
	self assert: aCellElement class equals: GtPhlowCellElement.
	self assert: aCellElement content isNotNil.
	self assert: aCellElement content visibility isVisible.
	self assert: aCellElement exception isNil.
	aCellElement := (aColumnedList aptitude listElement childAt: 3) childAt: 1.
	self assert: aCellElement class equals: GtPhlowCellElement.
	self assert: aCellElement content isNotNil.
	self assert: aCellElement content visibility isGone.
	self assert: aCellElement exception isNotNil.
	self assert: aCellElement exception visibility isVisible.
	aCellElement := (aColumnedList aptitude listElement childAt: 3) childAt: 2.
	self assert: aCellElement class equals: GtPhlowCellElement.
	self assert: aCellElement content isNotNil.
	self assert: aCellElement content visibility isVisible.
	self assert: aCellElement exception isNil.
	^ aView
]

{ #category : #'examples - errors' }
GtPhlowColumnedListViewExamples >> errorInItems [
	<gtExample> 
	| aView anElement |
	aView := GtPhlowView empty on: self perform: #gtErrorInItemsFor:.
	BlUseAsyncFeatures disableDuring: [ 
		anElement := aView asElementDo: [ :theElement | theElement ] ].
	self assertViewElement: anElement ofClass: BrFrame inView: aView.
	^ aView
]

{ #category : #'examples - element' }
GtPhlowColumnedListViewExamples >> expectedElementClass [
	^ BlElement
]

{ #category : #'gt-extensions' }
GtPhlowColumnedListViewExamples >> gtAutoUpdatingListFor: aView [
	<gtView>
	| aCollection anAnnouncer |
	aCollection := OrderedCollection new.
	aCollection addAll: (1 to: 10).
	anAnnouncer := Announcer new.
	^ aView columnedList
		title: 'Auto updating list';
		priority: 15;
		items: [ aCollection ];
		column: 'x' text: [ :x | x ];
		column: 'x * x' text: [ :x | x * x ];
		actionButtonIcon: BrGlamorousVectorIcons add 
			tooltip: 'Add an item'
			action: [ aCollection add: 100 atRandom. anAnnouncer announce: Announcement new ];
		updateWhen: Announcement in: [ anAnnouncer ]
]

{ #category : #'gt-extensions' }
GtPhlowColumnedListViewExamples >> gtColorsWithColumnIconFor: aView [
	<gtView>
	^ aView columnedList
		title: 'column:icon: usage';
		priority: 7;
		items: [ self registeredColors ];
		column: 'Icon' 
			icon: [ :aColor |
				BlElement new
					padding: (BlInsets all: 6);
					margin: (BlInsets top: 3 left: 0 bottom: 3 right: 0);
					background: aColor;
					geometry: BlCircleGeometry new;
					layout: BlLinearLayout horizontal alignCenter;
					constraintsDo: [ :c |
						c horizontal fitContent.
						c vertical fitContent ] ];
		column: 'Name' text: #name
]

{ #category : #'gt-extensions' }
GtPhlowColumnedListViewExamples >> gtColorsWithColumnIconWidthFor: aView [
	<gtView>
	^ aView columnedList
		title: 'column:icon:width: usage';
		priority: 7;
		items: [ self registeredColors reversed ];
		column: 'Icon' 
			icon: [ :aColor |
				BlElement new
					padding: (BlInsets all: 6);
					margin: (BlInsets top: 3 left: 0 bottom: 3 right: 0);
					background: aColor;
					geometry: BlCircleGeometry new;
					layout: BlLinearLayout horizontal alignCenter;
					constraintsDo: [ :c |
						c horizontal fitContent.
						c vertical fitContent ] ] 
			width: 36;
		column: 'Name' text: #name
]

{ #category : #'gt-extensions' }
GtPhlowColumnedListViewExamples >> gtColorsWithColumnItemIconWidthFor: aView [
	<gtView>
	^ aView columnedList
		title: 'column:icon:width: usage';
		priority: 6;
		items: [ self registeredColors ];
		column: 'Icon' 
			icon: [ :aColor |
				BlElement new
					padding: (BlInsets all: 6);
					margin: (BlInsets top: 3 left: 0 bottom: 3 right: 0);
					background: aColor;
					geometry: BlCircleGeometry new;
					layout: BlLinearLayout horizontal alignCenter;
					constraintsDo: [ :c |
						c horizontal fitContent.
						c vertical fitContent ] ] 
			width: 36;
		column: 'Name' text: #name
]

{ #category : #'gt-extensions' }
GtPhlowColumnedListViewExamples >> gtErrorInColumnDoCellStencilFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Error in cellStencil:';
		priority: 21;
		items: [ (1 to: 1000) ];
		column: 'Rectangle' do: [ :aColumn |
			aColumn
				cellStencil: [ 
					ZeroDivide signal: 'cellStencil: error'. 
					BlElement new 
						background: Color orange; 
						size: 10 @ 10; 
						constraintsDo: [ :c | 
							c horizontal matchParent.
							c margin: (BlInsets all: 10) ] ];
				dataBinder: [ :anElement :aNumber :anIndex |
					anElement height: aNumber ] ]
]

{ #category : #'gt-extensions' }
GtPhlowColumnedListViewExamples >> gtErrorInColumnDoDataBinderFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Error in dataBinder:';
		priority: 22;
		items: [ (1 to: 1000) ];
		column: 'Rectangle' do: [ :aColumn |
			aColumn
				cellStencil: [ 
					BlElement new 
						background: Color orange; 
						size: 10 @ 10; 
						constraintsDo: [ :c | 
							c horizontal matchParent.
							c margin: (BlInsets all: 10) ] ];
				dataBinder: [ :anElement :aNumber :anIndex |
					aNumber = 3 ifTrue: [ ZeroDivide signal: 'cellStencil: error'. ].
					anElement height: aNumber ] ]
]

{ #category : #'gt-extensions' }
GtPhlowColumnedListViewExamples >> gtErrorInColumnIcon: aView [
	<gtView>
	^ aView columnedList
		title: 'Error in column:icon:';
		priority: 25;
		items: [ self registeredColors ];
		column: 'Icon' 
			icon: [ :aColor :aRowIndex |
				aRowIndex = 3 ifTrue: [ ZeroDivide signal: 'column:icon: error'. ].
				BlElement new
					padding: (BlInsets all: 6);
					margin: (BlInsets top: 3 left: 0 bottom: 3 right: 0);
					background: aColor;
					geometry: BlCircleGeometry new;
					layout: BlLinearLayout horizontal alignCenter;
					constraintsDo: [ :c |
						c horizontal fitContent.
						c vertical fitContent ] ];
		column: 'Name' text: #name
]

{ #category : #'gt-extensions' }
GtPhlowColumnedListViewExamples >> gtErrorInColumnTextFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Error in column:text:';
		priority: 24;
		items: [ (1 to: 1000) ];
		column: 'x' text: [ :x | 
			x = 3 ifTrue: [ ZeroDivide signal: 'column:text: error' ].
			'Base ', x asString ];
		column: 'x * x' text: [ :x | 'Square ', (x * x) asString ]
]

{ #category : #'gt-extensions' }
GtPhlowColumnedListViewExamples >> gtErrorInItemsFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Error in items:';
		priority: 20;
		items: [ ZeroDivide signal: 'items: error'. (1 to: 1000) ];
		column: 'x' text: [ :x | 'Base ', x asString ];
		column: 'x * x' text: [ :x | 'Square ', (x * x) asString ]
]

{ #category : #'gt-extensions' }
GtPhlowColumnedListViewExamples >> gtFourItemsWithColumnIconAndContextMenuFor: aView [
	<gtView>
	^ aView columnedList
		title: 'contextItemLabel:stencil: usage';
		priority: 2;
		items: [ {#accept.
				#add.
				#browse.
				#cancel} ];
		column: 'icon' icon: [ :x | BrGlamorousVectorIcons perform: x ];
		column: 'name' text: [ :x | x printString ];
		contextItemLabel: 'Context Menu Action' action: [ :anElement | anElement inspect ]
]

{ #category : #'gt-extensions' }
GtPhlowColumnedListViewExamples >> gtFourItemsWithColumnIconFor: aView [
	<gtView>
	^ aView columnedList
		title: 'column:icon: usage';
		priority: 2;
		items: [ {
			#accept.
			#add.
			#browse.
			#cancel.
		} ];
		column: 'icon' icon: [ :x | BrGlamorousVectorIcons perform: x ];
		column: 'name' text: [ :x | x printString ]
]

{ #category : #'gt-extensions' }
GtPhlowColumnedListViewExamples >> gtItemsWithBackgroundFor: aView [
	<gtView>
	^ aView columnedList
		title: 'background: usage';
		priority: 2;
		items: [ {
			'Bob' -> -43.
			'Alice' -> 27.
			'Mike' -> 0.
			'Jane' -> -32.
			'Ben' -> 12
		} ];
		column: 'name' text: [ :x | x key ];
		column: 'value' do: [ :aColumn |
			aColumn
				text: [ :x | x value ];
				background: [ :v |
					v > 0
						ifTrue: [ Color green alpha: 0.3 ]
						ifFalse: [ v < 0
							ifTrue: [ Color red alpha: 0.3 ]
							ifFalse: [ Color gray alpha: 0.3 ] ] ] ]
]

{ #category : #'gt-extensions' }
GtPhlowColumnedListViewExamples >> gtItemsWithHorizontalScrollingFor: aView [
	<gtView>
	^ aView columnedList
		title: 'withHorizontalScrolling usage';
		priority: 20;
		withHorizontalScrolling;
		items: [ {
			'Bob' -> -43.
			'Alice' -> 27.
			'Mike' -> 0.
			'Jane' -> -32.
			'Ben' -> 12
		} ];
		column: 'name' text: [ :x | x key ] width: 500;
		column: 'value' text: [ :x | x value ] width: 500
]

{ #category : #'gt-extensions' }
GtPhlowColumnedListViewExamples >> gtNumberColumnDoFor: aView [
	<gtView>
	^ aView columnedList
		title: 'numberColumn';
		priority: 3;
		items: [ 1 to: 100 ];
		column: 'x*x' number: [ :x | x * x ];
		column: 'hex' number: [ :x | x ] format: [ :x | x printStringHex ];
		column: 'x' numberDo: [ :aColumn | aColumn width: 100 ]
]

{ #category : #'gt-extensions' }
GtPhlowColumnedListViewExamples >> gtTenItemsWithColumnItemFormatWidthFor: aView [
	<gtView>
	^ aView columnedList
		title: 'column:text:width: usage';
		priority: 4;
		items: [ 1 to: 10 ];
		column: 'x' text: [ :x | 'Base ', x asString ] width: 100;
		column: 'x * x' text: [ :x | 'Square ', (x * x) asString ] width: 100
]

{ #category : #'gt-extensions' }
GtPhlowColumnedListViewExamples >> gtTenItemsWithColumnItemsFor: aView [
	<gtView>
	^ aView columnedList
		title: 'column:item: usage';
		priority: 1;
		items: [ 1 to: 10 ];
		column: 'x' text: [ :x | x ];
		column: 'x * x' text: [ :x | x * x ]
]

{ #category : #'gt-extensions' }
GtPhlowColumnedListViewExamples >> gtTenItemsWithColumnTextFor: aView [
	<gtView>
	^ aView columnedList
		title: 'column:text: usage';
		priority: 2;
		items: [ 1 to: 10 ];
		column: 'x' text: [ :x | 'Base ', x asString ];
		column: 'x * x' text: [ :x | 'Square ', (x * x) asString ]
]

{ #category : #'gt-extensions' }
GtPhlowColumnedListViewExamples >> gtTextFutureErrorInFutureFor: aView [
	<gtView>
	^ aView columnedList
		title: 'column:textFuture: error 1';
		priority: 30.1;
		items: [ 1 to: 20 ];
		column: 'x' number: [ :x | x ];
		column: 'x*x' number: [ :x | x * x ];
		column: 'x**x (slow)'
			textFuture: [ :x :aRowIndex :aContext | 
				50 milliSeconds wait.
				ZeroDivide new messageText: 'in text future'; signal.
				x ** x ]
			pending: [ :x :aRowIndex :aContext | '...' asRopedText foreground: aContext theme button disabledTextColor ]
			success: [ :aResult :aContext | aResult ]
]

{ #category : #'gt-extensions' }
GtPhlowColumnedListViewExamples >> gtTextFutureErrorInPendingFor: aView [
	<gtView>
	^ aView columnedList
		title: 'column:textFuture: error 2';
		priority: 30.2;
		items: [ 1 to: 20 ];
		column: 'x' number: [ :x | x ];
		column: 'x*x' number: [ :x | x * x ];
		column: 'x**x (slow)'
			textFuture: [ :x :aRowIndex :aContext | 
				50 milliSeconds wait.
				x ** x ]
			pending: [ :x :aRowIndex :aContext | 
				ZeroDivide new messageText: 'in pending'; signal.
				'...' asRopedText foreground: aContext theme button disabledTextColor ]
			success: [ :aResult :aContext | aResult ]
]

{ #category : #'gt-extensions' }
GtPhlowColumnedListViewExamples >> gtTextFutureErrorInSuccessFor: aView [
	<gtView>
	^ aView columnedList
		title: 'column:textFuture: error 3';
		priority: 30.3;
		items: [ 1 to: 20 ];
		column: 'x' number: [ :x | x ];
		column: 'x*x' number: [ :x | x * x ];
		column: 'x**x (slow)'
			textFuture: [ :x :aRowIndex :aContext | 
				50 milliSeconds wait.
				x ** x ]
			pending: [ :x :aRowIndex :aContext | '...' asRopedText foreground: aContext theme button disabledTextColor ]
			success: [ :aResult :aContext | 
				ZeroDivide new messageText: 'in success'; signal.
				aResult ]
]

{ #category : #'gt-extensions' }
GtPhlowColumnedListViewExamples >> gtTextFutureFor: aView [
	<gtView>
	^ aView columnedList
		title: 'column:textFuture: usage';
		priority: 30;
		items: [ 1 to: 20 ];
		column: 'x' number: [ :x | x ];
		column: 'x*x' number: [ :x | x * x ];
		column: 'x**x (slow)'
			textFuture: [ :x :aRowIndex :aContext | 
				50 milliSeconds wait.
				x ** x ]
			pending: [ :x :aRowIndex :aContext | '...' asRopedText foreground: aContext theme button disabledTextColor ]
			success: [ :aResult :aContext | aResult ]
]

{ #category : #initialization }
GtPhlowColumnedListViewExamples >> initialize [
	super initialize.
	futuresCount := 0.
	pendingsCount := 0.
	successesCount := 0
]

{ #category : #helpers }
GtPhlowColumnedListViewExamples >> listElementFor: anElement [
	| list |
	list := (anElement query // BrColumnedList) anyOne.
	self assert: list class equals: BrColumnedList.
	^ list
]

{ #category : #'gt-extensions' }
GtPhlowColumnedListViewExamples >> myself [
	<gtExample>
	^ self
]

{ #category : #'examples - view' }
GtPhlowColumnedListViewExamples >> phlowView [
	<gtExample>
	^ self viewWithItems
]

{ #category : #accessing }
GtPhlowColumnedListViewExamples >> registeredColors [
	<gtExample>
	| aCollection |
	aCollection := Color registeredColorNames collect: [ :aColorName | Color named: aColorName ].
	self assert: aCollection isNotNil.
	self assert: aCollection isNotEmpty.
	^ aCollection
]

{ #category : #'examples - text future' }
GtPhlowColumnedListViewExamples >> resetFutureCounts [
	futuresCount := 0.
	pendingsCount := 0.
	successesCount := 0
]

{ #category : #'examples - support' }
GtPhlowColumnedListViewExamples >> selectItemAt: anIndex for: anElement [
	<gtExample>
	"Select an item at anIndex in anElement (list, tree)"
	| aListElement |
	aListElement := self listElementFor: anElement.
	aListElement selectOne: anIndex.
	self assert: (aListElement isSelectedAt: anIndex).
]

{ #category : #examples }
GtPhlowColumnedListViewExamples >> sortableColumnHeader [
	<gtExample>
	| view s |
	view := GtPhlowView empty columnedList.
	view items: [ #(10 2 30) ].
	view column: 'Number' do: [ :column |
		column
			text: [ :each | each ];
			sortBy: [ :a :b | a <= b ] ].
	s := BlScripter new element: view asElement.
	s clickStep: [ :step | step label: 'Sort Phlow column'; // BrLabel; @ [ :label | label text asString = 'Number' ] ].
	s assertStep: [ :step | step label: 'Phlow uses Brick sorting'; // BrColumnedList; value: [ :list | list items asArray ] equals: [ #(2 10 30) ] ].
	s clickStep: [ :step | step label: 'Reverse sorting through separate icon'; id: #columnSortIcon ].
	s assertStep: [ :step | step label: 'Descending Phlow order'; // BrColumnedList; value: [ :list | list items asArray ] equals: [ #(30 10 2) ] ].
	^ s
]

{ #category : #'examples - sorting' }
GtPhlowColumnedListViewExamples >> sortableColumnWithStream [
	<gtExample>
	| aView aScripter sortCalls |
	sortCalls := 0.
	aView := GtPhlowView empty columnedList
			title: 'Unsorted stream';
			items: [ #(10 2 30) asAsyncStream ];
			column: 'Number'
				textDo: [ :aColumn | 
					aColumn
						format: #yourself;
						sortBy: [ :a :b | 
							sortCalls := sortCalls + 1.
							a <= b ] ].
	aScripter := BlScripter new
			model: aView;
			element: aView asElement.
	aScripter
		assertStep: [ :aStep | 
			aStep
				label: 'Wait for the stream to finish loading';
				// BrColumnedList;
				satisfies: [ :aList | aList itemsProvider isDone ] ].
	aScripter
		assertStep: [ :aStep | 
			aStep
				label: 'The stream provider disables sorting despite the sortable column';
				// BrColumnedList;
				satisfies: [ :aList | 
					(aList itemsProvider isKindOf: BrStreamItemsProvider)
						and: [ aList columns first isSortable and: [ aList canSortColumns not ] ] ] ].
	aScripter
		clickStep: [ :aStep | 
			aStep
				label: 'Click the sortable column header';
				// BrLabel;
				@ [ :aLabel | aLabel text asString = 'Number' ] ].
	aScripter
		doStep: [ :aStep | 
			aStep
				label: 'Also request sorting programmatically';
				// BrColumnedList;
				block: [ :aList | aList sortByColumn: aList columns first ] ].
	aScripter
		assertStep: [ :aStep | 
			aStep
				label: 'Keep the streamed items in their original order';
				// BrColumnedList;
				value: [ :aList | aList items asArray ] equals: [ #(10 2 30) ] ].
	aScripter
		assertStep: [ :aStep | 
			aStep
				label: 'Retain the stream provider and unsorted state';
				// BrColumnedList;
				satisfies: [ :aList | 
					(aList itemsProvider isKindOf: BrStreamItemsProvider)
						and: [ aList sortedColumn isNil ] ] ].
	self assert: sortCalls equals: 0.
	^ aScripter
]

{ #category : #'examples - sorting' }
GtPhlowColumnedListViewExamples >> sortableNumberColumnShortcuts [
	<gtExample>
	| aView aScripter |
	aView := GtPhlowView empty columnedList
			title: 'Sortable numbers';
			items: [ {'ten' -> 10.
					'two' -> 2.
					'thirty' -> 30} ];
			column: 'Number' number: #value;
			column: 'Hex'
				number: #value
				format: [ :aNumber | aNumber printStringHex asRopedText bold ].
	aScripter := BlScripter new
			model: aView;
			element: aView asElement.
	aScripter
		clickStep: [ :aStep | 
			aStep
				label: 'Sort the number column';
				// BrLabel;
				@ [ :aLabel | aLabel text asString = 'Number' ] ].
	aScripter
		assertStep: [ :aStep | 
			aStep
				label: 'Numbers are descending';
				// BrColumnedList;
				value: [ :aList | (aList items collect: #value) asArray ]
					equals: [ #(30 10 2) ] ].
	aScripter
		clickStep: [ :aStep | 
			aStep
				label: 'Reverse the number column';
				// BrLabel;
				@ [ :aLabel | aLabel text asString = 'Number' ] ].
	aScripter
		assertStep: [ :aStep | 
			aStep
				label: 'Numbers are ascending';
				// BrColumnedList;
				value: [ :aList | (aList items collect: #value) asArray ]
					equals: [ #(2 10 30) ] ].
	aScripter
		clickStep: [ :aStep | 
			aStep
				label: 'Switch sorting to the formatted number column';
				// BrLabel;
				@ [ :aLabel | aLabel text asString = 'Hex' ] ].
	aScripter
		assertStep: [ :aStep | 
			aStep
				label: 'Sort hexadecimal displays by their numeric values';
				// BrColumnedList;
				value: [ :aList | (aList items collect: #value) asArray ]
					equals: [ #(30 10 2) ] ].
	aScripter
		clickStep: [ :aStep | 
			aStep
				label: 'Reverse the formatted number column';
				// BrLabel;
				@ [ :aLabel | aLabel text asString = 'Hex' ] ].
	aScripter
		assertStep: [ :aStep | 
			aStep
				label: 'Formatted numbers also reverse numerically';
				// BrColumnedList;
				value: [ :aList | (aList items collect: #value) asArray ]
					equals: [ #(2 10 30) ] ].
	^ aScripter
]

{ #category : #'examples - sorting' }
GtPhlowColumnedListViewExamples >> sortableRopedTextColumns [
	<gtExample>
	| aFormat configurations |
	aFormat := [ :aName | aName reversed asRopedText bold ].
	configurations := {[ :aView | aView column: 'Name' text: [ :aRow | aFormat value: aRow key ] ].
			[ :aView | 
			aView
				column: 'Name'
				text: [ :aRow | aFormat value: aRow key ]
				weight: 1 ].
			[ :aView | 
			aView
				column: 'Name'
				text: [ :aRow | aFormat value: aRow key ]
				width: 200 ].
			[ :aView | 
			aView
				column: 'Name'
				item: #key
				text: aFormat ].
			[ :aView | 
			aView
				column: 'Name'
				text: [ :aRow | aFormat value: aRow key ]
				spawn: #yourself ].
			[ :aView | 
			aView
				column: 'Name'
				text: [ :aRow | aFormat value: aRow key ]
				spawn: #yourself
				width: 200 ]}.
	^ configurations
		collect: [ :configure | 
			| aView aScripter |
			aView := GtPhlowView empty columnedList
					items: [ {'ab' -> 1.
							'ca' -> 2.
							'bc' -> 3} ].
			configure value: aView.
			aScripter := BlScripter new
					model: aView;
					element: aView asElement.
			aScripter
				clickStep: [ :aStep | 
					aStep
						label: 'Sort formatted RopedText using the header';
						// BrLabel;
						@ [ :aLabel | aLabel text asString = 'Name' ] ].
			aScripter
				assertStep: [ :aStep | 
					aStep
						label: 'Compare formatted strings rather than row values';
						// BrColumnedList;
						value: [ :aList | (aList items collect: #key) asArray ]
							equals: [ #('bc' 'ab' 'ca') ] ].
			aScripter
				clickStep: [ :aStep | 
					aStep
						label: 'Reverse sorting of formatted RopedText';
						id: #columnSortIcon ].
			aScripter
				assertStep: [ :aStep | 
					aStep
						label: 'Reverse the formatted string order';
						// BrColumnedList;
						value: [ :aList | (aList items collect: #key) asArray ]
							equals: [ #('ca' 'ab' 'bc') ] ].
			aScripter ]
]

{ #category : #'examples - sorting' }
GtPhlowColumnedListViewExamples >> sortableTextColumns_switchColumn [
	<gtExample>
	| aView aScripter |
	aView := GtPhlowView empty columnedList
			title: 'Sortable text columns';
			items: [ {'Charlie' -> 20.
					'Alice' -> 30.
					'Bob' -> 10} ];
			column: 'Name'
				textDo: [ :aColumn | 
					aColumn
						item: #key;
						sortBy: [ :a :b | a <= b ] ];
			column: 'Score'
				textDo: [ :aColumn | 
					aColumn
						item: #value;
						format: [ :aScore | aScore asString , ' points' ];
						sortBy: [ :a :b | a <= b ] ].
	aScripter := BlScripter new
			model: aView;
			element: aView asElement.
	aScripter
		assertStep: [ :aStep | 
			aStep
				label: 'Keep input order before sorting';
				// BrColumnedList;
				value: [ :aList | (aList items collect: #key) asArray ]
					equals: [ #('Charlie' 'Alice' 'Bob') ] ].
	aScripter
		clickStep: [ :aStep | 
			aStep
				label: 'Sort by name using the header label';
				// BrLabel;
				@ [ :aLabel | aLabel text asString = 'Name' ] ].
	aScripter
		assertStep: [ :aStep | 
			aStep
				label: 'Names are ascending';
				// BrColumnedList;
				value: [ :aList | (aList items collect: #key) asArray ]
					equals: [ #('Alice' 'Bob' 'Charlie') ] ].
	aScripter
		clickStep: [ :aStep | 
			aStep
				label: 'Reverse name order using the sort icon';
				// GtPhlowColumnedListHeaderId;
				// #columnSortIcon;
				@ 1 ].
	aScripter
		assertStep: [ :aStep | 
			aStep
				label: 'Names are descending';
				// BrColumnedList;
				value: [ :aList | (aList items collect: #key) asArray ]
					equals: [ #('Charlie' 'Bob' 'Alice') ] ].
	aScripter
		clickStep: [ :aStep | 
			aStep
				label: 'Switch from name to score sorting';
				// BrLabel;
				@ [ :aLabel | aLabel text asString = 'Score' ] ].
	aScripter
		assertStep: [ :aStep | 
			aStep
				label: 'Scores start ascending when switching columns';
				// BrColumnedList;
				value: [ :aList | (aList items collect: #key) asArray ]
					equals: [ #('Bob' 'Charlie' 'Alice') ] ].
	^ aScripter
]

{ #category : #'examples - sorting' }
GtPhlowColumnedListViewExamples >> sortingUsesComputedItems [
	<gtExample>
	| rows phlowColumn column state ordered |
	rows := {'first' -> 10.
			'second' -> 2.
			'third' -> 2}.
	phlowColumn := GtPhlowTextColumn new
			item: #value;
			format: [ :aValue | self error: 'Sorting must not evaluate the formatter' ];
			sortBy: [ :a :b | 
				self assert: a isNumber.
				self assert: b isNumber.
				a <= b ].
	column := BrColumn new.
	phlowColumn configureColumn: column.
	state := BrColumnUnsortedState new nextForColumn: column.
	ordered := state orderedItems: rows.
	self assert: ordered first == rows second.
	self assert: ordered second == rows third.
	self assert: ordered third == rows first.
	rows first value: -10.
	self assert: (state orderedItems: rows) equals: rows.
	^ state
]

{ #category : #'examples - sorting' }
GtPhlowColumnedListViewExamples >> sortingUsesComputedItemsWithIndices [
	<gtExample>
	| rows phlowColumn column state ordered |
	rows := {'first' -> 10.
			'second' -> 1.
			'third' -> 0}.
	phlowColumn := GtPhlowTextColumn new
			index: 2;
			item: [ :aRow :aRowIndex :aColumnIndex | 
				self assert: (rows at: aRowIndex) == aRow.
				self assert: aColumnIndex equals: 2.
				aRow value + aRowIndex + aColumnIndex ];
			format: [ :aValue | self error: 'Sorting must not evaluate the formatter' ];
			sortBy: [ :a :b | 
				self assert: a isNumber.
				self assert: b isNumber.
				a <= b ].
	column := BrColumn new.
	phlowColumn configureColumn: column.
	state := BrColumnUnsortedState new nextForColumn: column.
	ordered := state orderedItems: rows.
	self assert: ordered first == rows second.
	self assert: ordered second == rows third.
	self assert: ordered third == rows first.
	state := state nextForColumn: column.
	ordered := state orderedItems: rows.
	self assert: ordered first == rows first.
	self assert: ordered second == rows second.
	self assert: ordered third == rows third.
	^ state
]

{ #category : #examples }
GtPhlowColumnedListViewExamples >> textColumnKeepsExplicitForeground [
	<gtExample>
	<return: #BrLabel>
	| aColumn aCell aTheme aText aGlyph aColor aForeground |
	aTheme := BrGlamorousDarkTheme new.
	aColumn := GtPhlowTextColumn new.
	aCell := aColumn createCellElement theme: aTheme.
	aColor := BrAntColors cyan3.
	aText := 'plain ' asRopedText , ('colored' asRopedText foreground: aColor).
	aColumn
		bindToCellElement: aCell
		cellObject: aText
		atPosition: 1.
	aGlyph := aCell childNamed: #label.
	self assert: aGlyph text == aText.
	self
		assert: ((aText attributesAt: 1)
				noneSatisfy: [ :anAttribute | anAttribute isKindOf: BlTextForegroundAttribute ]).
	self
		assert: (aGlyph defaultTextForeground blocResolveColorForTheme: aTheme)
		equals: (aTheme label defaultTextForeground blocResolveColorForTheme: aTheme).
	aForeground := (aText attributesAt: 7)
			detect: [ :anAttribute | anAttribute isKindOf: BlTextForegroundAttribute ].
	self assert: aForeground paint equals: aColor.
	aCell background: aTheme default contentBackground.
	BlScripter new
		element: aCell;
		checkStep: [ :aStep | 
			aStep
				label: 'Check the measured label foreground';
				/ #label;
				value: [ :aLabel | 
						{aLabel paragraph class.
							aLabel paragraph defaultTextForeground} ]
					equals: {BlSingleLineTextParagraph.
							aGlyph defaultTextForeground} ].
	^ aCell
]

{ #category : #examples }
GtPhlowColumnedListViewExamples >> viewWithItems [
	<gtExample>
	| view element |
	view := self emptyList items: [ 1 to: 100 ]; column: 'x' text: [ :number | number ]; column: 'x * 2' translated text: [ :number | number * 2 ].
	element := view asElement.
	self assert: (element query // BrColumnedList) anyOne items size equals: 100.
	^ view
]

{ #category : #examples }
GtPhlowColumnedListViewExamples >> viewWithItemsWithColumnCreationError [
	<gtExample>
	| view element |
	view := self viewWithItems column: 'Error' translated text: [ :number | number * 4 / 0 ].
	element := view asElement.
	self assert: (self listElementFor: element) items size equals: 100.
	^ view
]

{ #category : #'api-shortcuts' }
GtPhlowColumnedListViewExamples >> viewWithItemsWithItemsError [
	<gtExample>
	| view element |
	view := self viewWithItems 
		items: [ 3/0. (1 to: 100) ].
	view asElementDo: [ :el | element := el ].
	self assert: element childrenCount equals: 1.
	^ view
]

{ #category : #'examples - view' }
GtPhlowColumnedListViewExamples >> viewWithTenItems [
	"Return an initialized view with 10 (root) items"
	<gtExample>
	^ self viewWithItems
		items: [ 1 to: 10 ]
]

{ #category : #examples }
GtPhlowColumnedListViewExamples >> viewWithoutColumns [
	<gtExample>
	| view element |
	view := self emptyList items: [ 1 to: 100 ].
	element := view asElement.
	self assert: (self listElementFor: element) items size equals: 100.
	^ view
]
