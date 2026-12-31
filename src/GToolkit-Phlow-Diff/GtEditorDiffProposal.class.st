"
I attach a diff proposal to an existing editable Brick editor. I highlight the current text and show proposed replacements as appended adornments. I track pending hunks across edits and drop each hunk when its old text is edited.
"
Class {
	#name : #GtEditorDiffProposal,
	#superclass : #Object,
	#instVars : [
		'editorModel',
		'text',
		'documentId',
		'pending',
		'adornments',
		'modifiedHandler',
		'replacedHandler',
		'applying',
		'removalHighlights'
	],
	#category : #'GToolkit-Phlow-Diff-UI'
}

{ #category : #'instance creation' }
GtEditorDiffProposal class >> on: anEditor diffBuilder: aBuilder [
	^ self new initializeOn: anEditor diffBuilder: aBuilder
]

{ #category : #actions }
GtEditorDiffProposal >> accept: aHunk [
	| stop delta |
	(self isActive and: [ pending includes: aHunk ]) ifFalse: [ ^ false ].
	editorModel assertUIProcess.
	(self canApply: aHunk)
		ifFalse: [ self detach.
			^ false ].
	stop := aHunk stop.
	delta := aHunk proposedText size - aHunk removedText size.
	self clearPresentation.
	applying := true.
	[ [ editorModel history groupDuring: [ self applyHunk: aHunk ] ]
		ensure: [ applying := false ] ]
		on: Error
		do: [ :error | 
			self detach.
			error pass ].
	pending remove: aHunk.
	pending
		ifEmpty: [ self detach.
			^ true ].
	pending do: [ :hunk | hunk start >= stop ifTrue: [ hunk shiftBy: delta ] ].
	documentId := editorModel documentId.
	self installPresentation.
	^ true
]

{ #category : #actions }
GtEditorDiffProposal >> acceptAll [
	| hunks |
	self isActive ifFalse: [ ^ false ].
	editorModel assertUIProcess.
	hunks := pending select: [ :hunk | self canApply: hunk ].
	self detach.
	hunks ifEmpty: [ ^ false ].
	editorModel history
		groupDuring: [ hunks reverseDo: [ :hunk | self applyHunk: hunk ] ].
	^ true
]

{ #category : #actions }
GtEditorDiffProposal >> acceptAllWithin: selections [
	| hunks |
	self isActive ifFalse: [ ^ false ].
	editorModel assertUIProcess.
	hunks := (self pendingHunksWithin: selections)
			select: [ :hunk | self canApply: hunk ].
	hunks ifEmpty: [ ^ false ].
	hunks size = pending size ifTrue: [ ^ self acceptAll ].
	self clearPresentation.
	applying := true.
	[ [ editorModel history
		groupDuring: [ hunks reverseDo: [ :hunk | self applyHunk: hunk ] ] ]
		ensure: [ applying := false ] ]
		on: Error
		do: [ :error | 
			self detach.
			error pass ].
	pending removeAll: hunks.
	pending
		do: [ :survivor | 
			survivor
				shiftBy: ((hunks select: [ :accepted | accepted stop <= survivor start ])
						sum: [ :accepted | accepted proposedText size - accepted removedText size ]) ].
	documentId := editorModel documentId.
	self installPresentation.
	^ true
]

{ #category : #rendering }
GtEditorDiffProposal >> addAdornmentFor: aHunk [
	| anchor attribute |
	anchor := aHunk stop.	"Brick reads the following segment's starting adornments after the complete delimiter."
	((anchor between: 1 and: text size - 1)
		and: [ (text at: anchor) = Character cr and: [ (text at: anchor + 1) = Character lf ] ])
		ifTrue: [ anchor := anchor + 1 ].
	attribute := BrTextAdornmentDynamicAttribute new
			beAppend;
			beNotOverwritableByStyler;
			shouldPropagate: false;
			stencil: [ :piece :widget | 
				GtEditorDiffProposalAdornment
					for: aHunk
					in: widget
					proposal: self ];
			yourself.
	adornments at: aHunk put: attribute.
	text
		attribute: attribute
		from: anchor
		to: anchor
]

{ #category : #actions }
GtEditorDiffProposal >> applyHunk: aHunk [
	aHunk removedText
		ifNotEmpty: [ editorModel deleter
				from: aHunk start to: aHunk stop;
				delete ].
	aHunk proposedText
		ifNotEmpty: [ :replacement | 
			editorModel inserter
				at: aHunk start;
				string: replacement;
				withoutSelectionDelete;
				insert ]
]

{ #category : #testing }
GtEditorDiffProposal >> canApply: aHunk [
	^ editorModel editorMode isEditable
		and: [ editorModel text == text
				and: [ editorModel documentId = documentId
						and: [ aHunk stop <= text size
								and: [ (text from: aHunk start + 1 to: aHunk stop) asString = aHunk removedText ] ] ] ]
]

{ #category : #rendering }
GtEditorDiffProposal >> clearPresentation [
	text removeAttributes: self ownedAttributes.
	adornments removeAll.
	self removalHighlights removeAll
]

{ #category : #lifecycle }
GtEditorDiffProposal >> detach [
	self isActive ifFalse: [ ^ self ].
	editorModel assertUIProcess.
	editorModel
		removeEventHandler: modifiedHandler;
		removeEventHandler: replacedHandler.
	self clearPresentation.
	pending removeAll.
	text := nil
]

{ #category : #actions }
GtEditorDiffProposal >> discardAll [
	self isActive ifFalse: [ ^ false ].
	self detach.
	^ true
]

{ #category : #actions }
GtEditorDiffProposal >> discardAllWithin: selections [
	| hunks |
	self isActive ifFalse: [ ^ false ].
	hunks := self pendingHunksWithin: selections.
	hunks ifEmpty: [ ^ false ].
	hunks do: [ :hunk | self dismiss: hunk ].
	^ true
]

{ #category : #actions }
GtEditorDiffProposal >> dismiss: aHunk [
	| attributes |
	(self isActive and: [ pending includes: aHunk ]) ifFalse: [ ^ false ].
	editorModel assertUIProcess.
	attributes := OrderedCollection with: (adornments removeKey: aHunk).
	attributes
		addAll: (self removalHighlights removeKey: aHunk ifAbsent: [ #() ]) asOrderedCollection.
	text removeAttributes: attributes.
	pending remove: aHunk.
	pending ifEmpty: [ self detach ].
	^ true
]

{ #category : #testing }
GtEditorDiffProposal >> hasChangesWithin: selections [
	^ self isActive and: [ (self pendingHunksWithin: selections) isNotEmpty ]
]

{ #category : #rendering }
GtEditorDiffProposal >> highlightRemovalFor: aHunk [
	| highlight |
	aHunk removedText ifEmpty: [ ^ self ].
	highlight := (GtEditorDiffProposalRemovalAttribute
			paint: BlTheme default diffElement deletedTextBackgroundColor)
			beNotOverwritableByStyler;
			shouldPropagate: false;
			yourself.
	self removalHighlights at: aHunk put: highlight.
	text
		attribute: highlight
		from: aHunk start + 1
		to: aHunk stop
]

{ #category : #initialization }
GtEditorDiffProposal >> initializeOn: anEditor diffBuilder: aBuilder [
	| diff |
	self
		assert: [ anEditor isEditable ]
		description: 'A proposal needs an editable editor'.
	editorModel := anEditor editor.
	editorModel assertUIProcess.
	self
		assert: [ aBuilder to isString and: [ aBuilder from = editorModel text asString ] ]
		description: 'The proposal must start from the text in the editor'.
	diff := aBuilder computeDifferences.
	pending := ((diff changes
			collect: [ :change | GtEditorDiffChunk fromChange: change ]) reject: #isEmpty)
			asOrderedCollection.
	pending ifEmpty: [ ^ self ].
	text := editorModel text.
	documentId := editorModel documentId.
	adornments := IdentityDictionary new.
	applying := false.
	modifiedHandler := BlEventHandler
			on: BrTextEditorModifiedEvent
			do: [ :event | self onTextModified: event ].
	replacedHandler := BlEventHandler
			on: BrTextEditorTextReplacedEvent
			do: [ :event | self onTextReplaced: event ].
	editorModel
		addEventHandler: modifiedHandler;
		addEventHandler: replacedHandler.
	self installPresentation
]

{ #category : #rendering }
GtEditorDiffProposal >> installPresentation [
	[ pending
		do: [ :hunk | 
			self highlightRemovalFor: hunk.
			self addAdornmentFor: hunk ] ]
		on: Error
		do: [ :error | 
			self detach.
			error pass ]
]

{ #category : #testing }
GtEditorDiffProposal >> isActive [
	^ text notNil
]

{ #category : #lifecycle }
GtEditorDiffProposal >> onTextModified: anEvent [
	| command |
	(applying or: [ self isActive not ]) ifTrue: [ ^ self ].
	anEvent text == text ifFalse: [ ^ self detach ].
	command := anEvent editCommand.
	(command isKindOf: BrTextEditorHistoryInsertionCommand)
		ifTrue: [ ^ self
				rebaseAt: command redoIndices
				lengths: (command strings collect: #size)
				adjusting: [ :hunk :index :length | hunk rebaseAfterInsertionAt: index length: length ] ].
	(command isKindOf: BrTextEditorHistoryDeletionCommand)
		ifTrue: [ ^ self
				rebaseAt: (command redoIndices collect: [ :index | index - 1 ])
				lengths: (command texts collect: #size)
				adjusting: [ :hunk :index :length | hunk rebaseAfterDeletionAt: index length: length ] ].
	self detach
]

{ #category : #lifecycle }
GtEditorDiffProposal >> onTextReplaced: anEvent [
	| replacement |
	replacement := anEvent text.
	replacement == text ifTrue: [ ^ self ].
	replacement removeAttributes: self ownedAttributes.
	replacement asString = text asString ifFalse: [ ^ self detach ].
	self clearPresentation.
	text := replacement.
	documentId := editorModel documentId.
	self installPresentation
]

{ #category : #rendering }
GtEditorDiffProposal >> ownedAttributes [
	^ adornments values
		, (self removalHighlights values flatCollect: #asOrderedCollection)
]

{ #category : #private }
GtEditorDiffProposal >> pendingHunksWithin: selections [
	^ pending
		select: [ :hunk | 
			selections
				anySatisfy: [ :selection | 
					selection isNotEmpty
						and: [ selection from <= hunk start and: [ hunk stop <= selection to ] ] ] ]
]

{ #category : #lifecycle }
GtEditorDiffProposal >> rebaseAt: indices lengths: lengths adjusting: anAdjustment [
	| edits |
	"Each index refers to the document before this batch of edits."
	edits := indices with: lengths collect: [ :index :length | index -> length ].
	self clearPresentation.
	(edits sorted: [ :left :right | left key > right key ])
		do: [ :edit | 
			pending := pending
					select: [ :hunk | 
						anAdjustment
							value: hunk
							value: edit key
							value: edit value ] ].
	documentId := editorModel documentId.
	pending := pending select: [ :hunk | self canApply: hunk ].
	pending ifEmpty: [ ^ self detach ].
	self installPresentation
]

{ #category : #rendering }
GtEditorDiffProposal >> removalHighlights [
	^ removalHighlights ifNil: [ removalHighlights := IdentityDictionary new ]
]
