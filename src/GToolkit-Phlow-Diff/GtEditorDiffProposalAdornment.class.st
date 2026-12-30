"
I show the proposed text as an inline dropdown anchor. The Accept and Dismiss buttons appear in its popup.
"
Class {
	#name : #GtEditorDiffProposalAdornment,
	#superclass : #BrHorizontalPane,
	#instVars : [
		'dropdown'
	],
	#category : #'GToolkit-Phlow-Diff-UI'
}

{ #category : #'instance creation' }
GtEditorDiffProposalAdornment class >> for: aHunk in: anEditor proposal: aProposal [
	^ self new
		initializeFor: aHunk
		in: anEditor
		proposal: aProposal
]

{ #category : #actions }
GtEditorDiffProposalAdornment >> hideDropdown [
	dropdown ifNotNil: [ dropdown hide ]
]

{ #category : #actions }
GtEditorDiffProposalAdornment >> hideOtherProposalDropdowns [
	(self topMostParent query // #inlineDiffProposalAdornment) all
		do: [ :adornment | adornment == self ifFalse: [ adornment hideDropdown ] ]
]

{ #category : #initialization }
GtEditorDiffProposalAdornment >> initialize [
	super initialize.
	self
		id: #inlineDiffProposalAdornment;
		hFitContentLimited;
		vFitContent;
		alignCenterLeft;
		padding: (BlInsets left: 4 right: 4);
		when: BlMouseDownEvent
			do: [ :event | event button = BlMouseButton primary ifTrue: [ self hideOtherProposalDropdowns ] ]
]

{ #category : #initialization }
GtEditorDiffProposalAdornment >> initializeFor: aHunk in: anEditor proposal: aProposal [
	| proposedText preview |
	proposedText := aHunk proposedText.
	(aHunk removedText notEmpty and: [ proposedText notEmpty ])
		ifTrue: [ self padding: (BlInsets left: 0 right: self padding right) ].
	preview := proposedText
			ifEmpty: [ self newDeletionButtonWithAction: [ dropdown show ] ]
			ifNotEmpty: [ self newPreviewFor: proposedText theme: anEditor theme ].
	self addChild: preview.
	dropdown := BrGlamorousWithExplicitDropdownAptitude
			handle: [ self newHandleFor: proposedText theme: self theme ]
			content: [ self newActionsFor: aHunk proposal: aProposal ].
	dropdown
		doNotHideWidget;
		withContainerDownUpDropdown;
		addEventHandler: (GtEditorDiffProposalFocusHandler new menuContainer: dropdown menuContainer).
	proposedText
		ifEmpty: [ dropdown doNotShowOnClick.
			self
				when: BrDropdownIsVisible do: [ preview visibility: BlVisibility hidden ];
				when: BrDropdownIsHidden do: [ preview visibility: BlVisibility visible ] ].
	self addAptitude: dropdown
]

{ #category : #building }
GtEditorDiffProposalAdornment >> newActionsFor: aHunk proposal: aProposal [
	| acceptLabel acceptIcon acceptAction |
	aHunk proposedText
		ifEmpty: [ acceptLabel := 'Accept deletion'.
			acceptIcon := BrGlamorousVectorIcons bin ]
		ifNotEmpty: [ acceptLabel := 'Accept change'.
			acceptIcon := BrGlamorousVectorIcons accept ].
	acceptAction := [ :anElement | 
		anElement fireEvent: BrDropdownHideWish new.
		aProposal accept: aHunk ].
	^ BrHorizontalPane new
		id: #inlineDiffProposalActions;
		beFocusable;
		fitContent;
		cellSpacing: 4;
		padding: (BlInsets all: 2);
		when: BrPopoverGainFocusWish
			do: [ :event | 
				event consumed: true.
				event currentTarget requestFocus ];
		addShortcut: (BlShortcutWithAction new
				name: acceptLabel;
				combination: BlKeyCombination enter;
				repeatable: false;
				action: [ :event | 
					event consumed: true.
					acceptAction value: event currentTarget ]);
		addChild: (self
					newButtonWithIcon: acceptIcon
					label: acceptLabel
					action: acceptAction)
			as: #inlineDiffProposalAccept;
		addChild: (self
					newButtonWithIcon: BrGlamorousVectorIcons cancel
					label: 'Dismiss change'
					action: [ :button | 
						button fireEvent: BrDropdownHideWish new.
						aProposal dismiss: aHunk ])
			as: #inlineDiffProposalDismiss;
		yourself
]

{ #category : #initialization }
GtEditorDiffProposalAdornment >> newButtonWithIcon: anIcon label: aString action: aBlock [
	^ BrButton new
		aptitude: BrGlamorousButtonWithIconAptitude;
		beMiniSize;
		icon: anIcon;
		label: aString;
		action: aBlock;
		yourself
]

{ #category : #building }
GtEditorDiffProposalAdornment >> newDeletionButtonWithAction: anAction [
	^ (self
		newButtonWithIcon: BrGlamorousVectorIcons bin
		label: 'Review deletion'
		action: anAction)
		id: #inlineDiffProposalDeletion;
		yourself
]

{ #category : #building }
GtEditorDiffProposalAdornment >> newHandleFor: aString theme: aTheme [
	| preview |
	aString
		ifEmpty: [ ^ BlElement new
				id: #inlineDiffProposalHandle;
				size: self extent;
				yourself ].
	preview := self newPreviewFor: aString theme: aTheme.
	preview
		id: #inlineDiffProposalHandle;
		constraintsDo: [ :constraints | 
			constraints horizontal matchParent.
			constraints vertical matchParent ].
	^ BrHorizontalPane new
		exact: self extent;
		alignCenterLeft;
		padding: self padding;
		addChild: preview;
		yourself
]

{ #category : #building }
GtEditorDiffProposalAdornment >> newPreviewFor: aString theme: aTheme [
	| preview |
	preview := aString asRopedText.
	preview
		attribute: (BlTextUnderlayAttribute paint: aTheme diffElement addedTextBackgroundColor).
	^ BrEditor new
		id: #inlineDiffProposalText;
		aptitude: BrGlamorousCodeEditorAptitude;
		beReadOnlyWithoutSelection;
		hFitContentLimited;
		vFitContent;
		padding: (BlInsets all: 0);
		text: preview;
		preventMeAndChildrenMouseEvents;
		yourself
]

{ #category : #lifecycle }
GtEditorDiffProposalAdornment >> onRemovedFromSceneGraph [
	self hideDropdown.
	super onRemovedFromSceneGraph
]
