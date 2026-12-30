"
I render the changes computed by a configured GtDiffBuilder. I highlight the current text in a selectable editor and show removed text in appended adornments at the edit positions.
"
Class {
	#name : #GtInlineDiffElement,
	#superclass : #BlElement,
	#traits : 'TBrLayoutResizable',
	#classTraits : 'TBrLayoutResizable classTrait',
	#instVars : [
		'from',
		'to',
		'editor'
	],
	#category : #'GToolkit-Phlow-Diff-UI'
}

{ #category : #'instance creation' }
GtInlineDiffElement class >> from: anOriginalString to: aRevisedString [
	^ self
		onDiffBuilder: (GtDiffBuilder new
				from: anOriginalString;
				to: aRevisedString;
				splitter: GtLineDiffSplitter new;
				yourself)
]

{ #category : #'instance creation' }
GtInlineDiffElement class >> onDiffBuilder: aDiffBuilder [
	^ self new diffBuilder: aDiffBuilder
]

{ #category : #rendering }
GtInlineDiffElement >> appendDeletion: aDeletion pairedWith: anInsertion to: aText lineBased: isLineBased [
	| anchor removedText adornment |
	anchor := anInsertion
			ifNil: [ aDeletion newIndex - 1 ]
			ifNotNil: [ anInsertion stopIndex ].	"Brick renders a CRLF delimiter as one boundary, after its LF character."
	((anchor between: 1 and: aText size - 1)
		and: [ (aText at: anchor) = Character cr
				and: [ (aText at: anchor + 1) = Character lf ] ])
		ifTrue: [ anchor := anchor + 1 ].
	removedText := (self removedTextFor: aDeletion pairedWith: anInsertion)
			asRopedText.
	removedText
		attribute: (BlTextUnderlayAttribute paint: (aDeletion highlightColorForTheme: self theme)).
	adornment := BrTextAdornmentDynamicAttribute new
			beAppend;
			beNotOverwritableByStyler;
			stencil: [ self newRemovedTextElementFor: removedText lineBased: isLineBased ];
			yourself.
	aText
		attribute: adornment
		from: anchor
		to: anchor
]

{ #category : #accessing }
GtInlineDiffElement >> diffBuilder: aDiffBuilder [
	| diff text |
	self
		assert: [ aDiffBuilder from isString
				and: [ aDiffBuilder to isString and: [ aDiffBuilder splitter notNil ] ] ]
		description: 'An inline text diff requires a configured builder for two strings'.
	diff := aDiffBuilder computeDifferences.
	text := self renderedTextFor: diff.
	from := diff from copy.
	to := diff to copy.
	editor text: text
]

{ #category : #rendering }
GtInlineDiffElement >> differsOnlyByHorizontalWhitespace: aString and: anotherString [
	| whitespace |
	aString = anotherString ifTrue: [ ^ false ].
	whitespace := {Character space.
			Character tab}.
	^ (aString copyWithoutAll: whitespace)
		= (anotherString copyWithoutAll: whitespace)
]

{ #category : #accessing }
GtInlineDiffElement >> editor [
	^ editor
]

{ #category : #accessing }
GtInlineDiffElement >> from [
	^ from
]

{ #category : #rendering }
GtInlineDiffElement >> highlightInsertion: anInsertion in: aText [
	anInsertion isEmpty ifTrue: [ ^ self ].
	aText
		attribute: (BlTextUnderlayAttribute
				paint: (anInsertion highlightColorForTheme: self theme))
				beNotOverwritableByStyler
		from: anInsertion startIndex
		to: anInsertion stopIndex
]

{ #category : #initialization }
GtInlineDiffElement >> initialize [
	super initialize.
	self layout: BlFrameLayout new.
	from := ''.
	to := ''.
	editor := BrEditor new
			aptitude: BrGlamorousCodeEditorAptitude;
			beReadOnlyWithSelection;
			matchParent;
			yourself.
	self
		matchParent;
		background: self theme diffElement editorBackgroundColor;
		addChild: editor as: #inlineDiffEditor;
		addAptitude: (BrLayoutResizerAptitude new common: editor)
]

{ #category : #rendering }
GtInlineDiffElement >> linesFor: aChange [
	| lines text |
	aChange ifNil: [ ^ #() ].
	lines := OrderedCollection new.
	text := aChange objects.
	text
		lineIndicesDo: [ :start :end :endWithLineEnding | 
			lines
				add: (text copyFrom: start to: end) -> (text copyFrom: end + 1 to: endWithLineEnding) ].
	^ lines
]

{ #category : #rendering }
GtInlineDiffElement >> nameOfLineEnding: aString [
	aString isEmpty ifTrue: [ ^ 'no EOL' ].
	aString = String lf ifTrue: [ ^ 'LF' ].
	aString = String crlf ifTrue: [ ^ 'CRLF' ].
	^ 'CR'
]

{ #category : #rendering }
GtInlineDiffElement >> newRemovedTextElementFor: aText lineBased: isLineBased [
	| removedEditor |
	removedEditor := BrEditor new
			id: #inlineDiffRemovedText;
			aptitude: BrGlamorousCodeEditorAptitude;
			beReadOnlyWithoutSelection;
			vFitContent;
			text: aText copy;
			yourself.
	isLineBased
		ifTrue: [ removedEditor
				hMatchParent;
				padding: (BlInsets all: 0) ]
		ifFalse: [ removedEditor
				hFitContentLimited;
				padding: (BlInsets left: 3 right: 3) ].
	^ removedEditor
]

{ #category : #rendering }
GtInlineDiffElement >> removedTextFor: aDeletion pairedWith: anInsertion [
	| deletedLines insertedLines |
	deletedLines := self linesFor: aDeletion.
	deletedLines ifEmpty: [ ^ '[blank line]' ].
	insertedLines := self linesFor: anInsertion.
	^ String cr
		join: (deletedLines
				withIndexCollect: [ :line :index | 
					| counterpart showSpaces display |
					counterpart := insertedLines at: index ifAbsent: [ nil ].
					showSpaces := counterpart notNil
							and: [ self differsOnlyByHorizontalWhitespace: line key and: counterpart key ].
					display := self visibleText: line key showingSpaces: showSpaces.
					display ifEmpty: [ display := '[blank line]' ].
					(counterpart notNil and: [ line value ~= counterpart value ])
						ifTrue: [ display := display , ' [' , (self nameOfLineEnding: line value) , ' → '
									, (self nameOfLineEnding: counterpart value) , ']' ].
					display ])
]

{ #category : #rendering }
GtInlineDiffElement >> renderedTextFor: aDiff [
	| text |
	text := aDiff to asRopedText.
	aDiff changes
		do: [ :change | 
			| insertion |
			insertion := change insertionChange.
			insertion ifNotNil: [ self highlightInsertion: insertion in: text ].
			change deletionChange
				ifNotNil: [ :deletion | 
					self
						appendDeletion: deletion
						pairedWith: insertion
						to: text
						lineBased: aDiff isLineBased ] ].
	^ text
]

{ #category : #accessing }
GtInlineDiffElement >> to [
	^ to
]

{ #category : #rendering }
GtInlineDiffElement >> visibleText: aString showingSpaces: showSpaces [
	| contentEnd |
	contentEnd := aString trimRight size.
	^ String
		streamContents: [ :stream | 
			aString
				withIndexDo: [ :character :index | 
					character = Character tab
						ifTrue: [ stream nextPut: $⇥ ]
						ifFalse: [ (character = Character space and: [ showSpaces or: [ index > contentEnd ] ])
								ifTrue: [ stream nextPut: $· ]
								ifFalse: [ stream nextPut: character ] ] ] ]
]
