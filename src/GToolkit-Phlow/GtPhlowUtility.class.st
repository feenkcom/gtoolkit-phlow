Class {
	#name : #GtPhlowUtility,
	#superclass : #Object,
	#category : #'GToolkit-Phlow-Utilities'
}

{ #category : #enumerating }
GtPhlowUtility class >> compositeViewElementIn: anElement [
	"Return a composite view element that was constructed using GtPhlowCompositeView."
	<return: #BrTabGroup or: nil>
	anElement phlow 
		firstChildWithCompositeViewContentDo: [ :aBrTabGroup | ^ aBrTabGroup ].
	^ nil
]

{ #category : #'instance creation' }
GtPhlowUtility class >> createElementFor: aPhlowView andDo: aBlock [
	"we explicitly traverse the collection because it is possible for
	asElementDo: to not return anything when we deal with an EmptyView"
	aPhlowView ifItHasContent: [ 
		aPhlowView asElementDo: aBlock ]
]

{ #category : #'instance creation' }
GtPhlowUtility class >> createErrorElementFor: aPhlowView withError: anException andDo: aBlock [
	| aFrozenException anElement |
	aFrozenException := GtPhlowExceptionFreezer freeze: anException.
	anElement := aFrozenException asDebuggableElement.
	anElement phlow 
		entity: aPhlowView;
		beViewContent.
	aBlock value: anElement.
]

{ #category : #'instance creation' }
GtPhlowUtility class >> createSafelyElementFor: aPhlowView andDo: aBlock [
	[ self createElementFor: aPhlowView andDo: aBlock ]
		on: Error
		do: [ :anException | 
			self
				createErrorElementFor: aPhlowView
				withError: anException
				andDo: aBlock ]
]

{ #category : #'instance creation' }
GtPhlowUtility class >> createSafelyTabElementFor: aPhlowView andDo: aBlock [
	"We remove the updates on method changes, because
	this Phlow view is part of composite view which takes
	care of updates on method changes."
	aPhlowView autoUpdates removeUpdateOnMethodChanged.
	
	[ self createTabElementFor: aPhlowView andDo: aBlock ]
		on: Error
		do: [ :anException | 
			self createTabErrorElementFor: aPhlowView withError: anException andDo: aBlock ] 
]

{ #category : #'instance creation' }
GtPhlowUtility class >> createSafelyTabElementFor: aPhlowView stencil: aStencil andDo: aBlock [
	aPhlowView autoUpdates removeUpdateOnMethodChanged.
	[ self createTabElementFor: aPhlowView stencil: aStencil andDo: aBlock ]
		on: Error
		do: [ :anException | 
			self createTabErrorElementFor: aPhlowView withError: anException andDo: aBlock ] 
]

{ #category : #'instance creation' }
GtPhlowUtility class >> createTabElementFor: aPhlowView andDo: aBlock [
	"we explicitly traverse the collection because it is possible for
	asElementDo: to not return anything when we deal with an EmptyView"

	self
		createTabElementFor: aPhlowView
		stencil: [ self newElementForView: aPhlowView ]
		andDo: aBlock
]

{ #category : #'instance creation' }
GtPhlowUtility class >> createTabElementFor: aPhlowView stencil: aStencil andDo: aBlock [
	"we explicitly traverse the collection because it is possible for
	asElementDo: to not return anything when we deal with an EmptyView"

	aPhlowView
		ifItHasContent: [ | aTab |
			aTab := BrTab new.
			aTab phlow
				beViewTitle;
				entity: aPhlowView.
			aTab
				aptitude: BrGlamorousTabAptitude new;
				addAptitude: (GtPhlowBrowseDefinitionAptitude new
					definition: [ aPhlowView allDefiningMethods ]);
				addAptitude: (BrGlamorousWithExplicitContextMenuAptitude 
					menu: [ aPhlowView tabElementContextMenu ]);
				label: aPhlowView title;
				stencil: aStencil;
				toolbarStencil: [ self newToolbarForTab: aTab view: aPhlowView ].
			aPhlowView attachTooltipFor: aTab.
			aBlock value: aTab ]
]

{ #category : #'instance creation' }
GtPhlowUtility class >> createTabErrorElementFor: aPhlowView withError: anException andDo: aBlock [
	| aTab aFrozenException |
	aFrozenException := GtPhlowExceptionFreezer freeze: anException.
	aFrozenException messageText: 'You likely did not return the proper view (' 
		, anException messageText , ')'.
	aTab := BrTab new
		aptitude: BrGlamorousTabAptitude;
		label: 'Error';
		stencil: [
			| anElement |
			anElement := aFrozenException asDebuggableElement.
			anElement phlow 
				entity: aPhlowView;
				beViewContent.
			anElement ].
	aTab phlow
			beViewTitle;
			entity: aPhlowView.
	GtPhlowTooltipLabelBuilder new
		text: 'You likely did not return the proper view';
		applyOn: aTab.
	aBlock value: aTab.
]

{ #category : #'accessing - defaults' }
GtPhlowUtility class >> defaultFutureExecutionConfiguration [
	"With just 2 workers, some scenery examples with scripters end up blocking."

	^ AsyncFutureExecutionConfiguration new
		customGroup: #Phlow;
		maxAmountOfWorkers: 3;
		defaultPriority
]

{ #category : #'accessing - defaults' }
GtPhlowUtility class >> defaultFutureExecutionConfigurationForViewParts [
	"I am used to compute additional information inside of a view, e.g., columned list.
	I compute such information with a lower priority not to block other Phlow view computation."

	^ AsyncFutureExecutionConfiguration new
		customGroup: #Phlow;
		maxAmountOfWorkers: 3;
		lowPriority
]

{ #category : #testing }
GtPhlowUtility class >> defaultPriority [
	^ 75
]

{ #category : #enumerating }
GtPhlowUtility class >> findIndexFor: aNewPhlowView in: aGtPhlowViews [
	<return: #Integer>
	| anIndex |
	anIndex := 1.
	aGtPhlowViews do: [ :anExistingPhlowView | 
		anExistingPhlowView ifItHasContent: [ 
			(self hasHigherPriority: aNewPhlowView than: anExistingPhlowView)
					ifTrue: [ ^ anIndex ].
			anIndex := anIndex + 1 ] ].

	^ anIndex
]

{ #category : #testing }
GtPhlowUtility class >> hasHigherOrEqualPriority: aViewOrActionOne than: aViewOrActionTwo [
	| aPriorityOne aPriorityTwo |
	aPriorityOne := self securePriority: aViewOrActionOne.
	aPriorityTwo := self securePriority: aViewOrActionTwo.
	^ aPriorityOne <= aPriorityTwo
]

{ #category : #testing }
GtPhlowUtility class >> hasHigherPriority: aViewOrActionOne than: aViewOrActionTwo [
	| aPriorityOne aPriorityTwo |
	aPriorityOne := self securePriority: aViewOrActionOne.
	aPriorityTwo := self securePriority: aViewOrActionTwo.
	^ aPriorityOne < aPriorityTwo
]

{ #category : #'accessing - defaults' }
GtPhlowUtility class >> importantFutureExecutionConfiguration [
	"I should be used carefully only for a critical tools, e.g., Monitor views."

	^ AsyncFutureExecutionConfiguration new
		customGroup: #PhlowTool;
		maxAmountOfWorkers: 2;
		importantPriority
]

{ #category : #testing }
GtPhlowUtility class >> isDefinitionRequested: anEvent [
	"Return true, if a user wants to see an action definition"

	<return: #Boolean>
	^ anEvent modifiers isSoftAltOnly
]

{ #category : #'accessing - defaults' }
GtPhlowUtility class >> lowFutureExecutionConfiguration [
	^ AsyncFutureExecutionConfiguration new
		customGroup: #Phlow;
		maxAmountOfWorkers: 1;
		lowPriority
]

{ #category : #'instance creation' }
GtPhlowUtility class >> newElementForView: aPhlowView [
	| aTaskItView |
	aTaskItView := aPhlowView asTaskItView.
	^ aTaskItView
		asElementDo: [ :anElement | 
			| aScrollableElement |
			aScrollableElement := anElement asScrollableElement.
			aScrollableElement == anElement
				ifFalse: [ aScrollableElement
						id: #'phlow--scrollable';
						addAptitude: (BrLayoutResizerAptitude new common: [ aScrollableElement children ]) ].

			aScrollableElement ]
]

{ #category : #'instance creation' }
GtPhlowUtility class >> newItemLabel [

	^ BrLabel new
		  aptitude: BrGlamorousListLabelAptitude;
		  alignCenterLeft;
		  hMatchParent;
		  vFitContent
]

{ #category : #'instance creation' }
GtPhlowUtility class >> newToolbarForTab: aTab view: aPhlowView [ 
	<return: #BrToolbar>
	^ aPhlowView actionsToolbarForElement: aTab
]

{ #category : #testing }
GtPhlowUtility class >> securePriority: aViewOrActionOne [
	^ [ aViewOrActionOne priority ifNil: [ self defaultPriority ] ]
		onErrorDo: [ :anError | 
			anError emit.
			self defaultPriority ]
]

{ #category : #sorting }
GtPhlowUtility class >> sortByPriority: aGtPhlowViews [
	aGtPhlowViews sort: [ :a :b | 
		self hasHigherPriority: a than: b ].
]

{ #category : #sorting }
GtPhlowUtility class >> sortPreservingEqualOrderByPriority: aGtPhlowViews [
	aGtPhlowViews sort: [ :a :b | 
		self hasHigherOrEqualPriority: a than: b ].
]
