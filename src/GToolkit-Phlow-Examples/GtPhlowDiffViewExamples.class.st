Class {
	#name : #GtPhlowDiffViewExamples,
	#superclass : #GtPhlowViewExamples,
	#category : #'GToolkit-Phlow-Examples-Views'
}

{ #category : #asserting }
GtPhlowDiffViewExamples >> assertStylerColorsIn: aScripter theme: aTheme [
	| somePanes |
	somePanes := {GtDiffOldTextId
				-> {'phlowView' -> #defaultTextForeground.
						'^' -> #pharoReturnArrowForeground.
						'gtExample' -> #pharoPragmaForeground.
						'''phlowView' -> #pharoStringLiteralForeground}.
			GtDiffNewTextId
				-> {'phlowView' -> #defaultTextForeground.
						'^' -> #pharoReturnArrowForeground.
						'nil' -> #pharoNilLiteralForeground}}.
	somePanes
		do: [ :aPane | 
			aScripter
				checkStep: [ :aStep | 
					aStep
						label: 'Check syntax colors in ' , aPane key name;
						// aPane key;
						do: [ :anEditor | 
							self assert: anEditor theme == aTheme.
							aPane value
								do: [ :aCheck | 
									| anIndex aStyle aColor |
									anIndex := anEditor text asString findString: aCheck key.
									self assert: anIndex > 0 description: aCheck key.
									aStyle := BlTextFontAndStyleBuilder new.
									(anEditor text attributesAt: anIndex)
										do: [ :anAttribute | anAttribute applyOnFontAndStyleBuilder: aStyle theme: anEditor theme ].
									aColor := aStyle color
											ifNil: [ aTheme editor defaultTextForeground blocResolveColorForTheme: aTheme ].
									self
										assert: aColor
										equals: ((aTheme editor perform: aCheck value) blocResolveColorForTheme: aTheme).
									aCheck key = 'phlowView'
										ifTrue: [ self assert: aStyle fontWeight equals: BlFontWeight bold ] ] ] ] ]
]

{ #category : #'as yet unclassified' }
GtPhlowDiffViewExamples >> expectedElementClass [
	^ GtMultiSplitterDiffElement
]

{ #category : #examples }
GtPhlowDiffViewExamples >> paneStylerFactories [
	<gtExample>
	| aView sources aLeft aRight aCommon anElement calls |
	sources := OrderedCollection new.
	aLeft := BlTextNullStyler new.
	aRight := BlTextNullStyler new.
	aView := GtPhlowView empty diff
			from: [ 'old' ];
			to: [ 'new' ];
			styler: [ :aSource | 
				sources add: aSource.
				aSource = 'old' ifTrue: [ aLeft ] ifFalse: [ aRight ] ];
			yourself.
	anElement := aView asElementDo: [ :each | each ].
	self assert: sources asArray equals: #('old' 'new').
	self assert: anElement leftStyler == aLeft.
	self assert: anElement rightStyler == aRight.

	calls := 0.
	aView
		styler: [ calls := calls + 1.
			BlTextNullStyler new ].
	anElement := aView asElementDo: [ :each | each ].
	self assert: calls equals: 2.
	self assert: anElement leftStyler ~~ anElement rightStyler.

	aCommon := BlTextNullStyler new.
	aView styler: aCommon.
	anElement := aView asElementDo: [ :each | each ].
	self assert: anElement leftStyler == aCommon.
	self assert: anElement rightStyler == aCommon.
	^ anElement
]

{ #category : #'as yet unclassified' }
GtPhlowDiffViewExamples >> phlowView [
	<gtExample>
	^ GtPhlowView empty diff
		from: [ (GtPhlowDiffViewExamples >> #phlowView) sourceCode ];
		to: [ 'phlowView
	<gtExample>
	^ nil' ]
]

{ #category : #examples }
GtPhlowDiffViewExamples >> sharedAndIndependentStylers [
	<gtExample>
	| common left right builders |
	common := BlTextNullStyler new.
	left := BlTextNullStyler new.
	right := BlTextNullStyler new.
	builders := {GtMultiSplitterDiffElement new.
			GtDiffElementWithLabelStencil new}.
	builders
		do: [ :builder | 
			builder styler: common.
			self assert: builder leftStyler == common.
			self assert: builder rightStyler == common.
			builder leftStyler: left.
			self assert: builder leftStyler == left.
			self assert: builder rightStyler == common.
			builder rightStyler: right.
			self assert: builder leftStyler == left.
			self assert: builder rightStyler == right.
			builder styler: common.
			self assert: builder leftStyler == common.
			self assert: builder rightStyler == common ].
	^ builders
]

{ #category : #'as yet unclassified' }
GtPhlowDiffViewExamples >> viewWithLabels [
	<gtExample>
	| view |
	view := self phlowView.

	view
		fromLabel: 'From:';
		toLabel: 'To:'.

	^ view
]

{ #category : #'as yet unclassified' }
GtPhlowDiffViewExamples >> viewWithSplitter [
	<gtExample>
	| view |
	view := self phlowView.

	view splitter: [ GtSmaCCDiffSplitter forPharo ].

	^ view
]

{ #category : #'as yet unclassified' }
GtPhlowDiffViewExamples >> viewWithSplitters [
	<gtExample>
	| view |
	view := self phlowView.

	view
		splitters: [ {GtSmaCCDiffSplitter forPharo.
				GtLineDiffSplitter new} ].

	^ view
]

{ #category : #'as yet unclassified' }
GtPhlowDiffViewExamples >> viewWithStyler [
	<gtExample>
	| view |
	view := self phlowView.

	view styler: [ GtCodeDiffRBTextStyler new isForWorkspace: false ].

	^ view
]

{ #category : #examples }
GtPhlowDiffViewExamples >> viewWithStylerInDarkTheme [
	<gtExample>
	<return: #BlScripter>
	^ self
		viewWithStylerInTheme: BrGlamorousLightTheme new
		switchingTo: BrGlamorousDarkTheme new
]

{ #category : #examples }
GtPhlowDiffViewExamples >> viewWithStylerInLightTheme [
	<gtExample>
	<return: #BlScripter>
	^ self
		viewWithStylerInTheme: BrGlamorousDarkTheme new
		switchingTo: BrGlamorousLightTheme new
]

{ #category : #examples }
GtPhlowDiffViewExamples >> viewWithStylerInTheme: aTheme switchingTo: aTargetTheme [
	| aDiff aPane aScripter |
	aDiff := self viewWithStyler asElementDo: [ :anElement | anElement ].
	aPane := BrVerticalPane new
			matchParent;
			theme: aTheme;
			background: aTheme default contentBackground;
			addChild: aDiff;
			yourself.
	aScripter := BlScripter new.
	aScripter extent: 880 @ 320.
	aScripter element: aPane.
	self assertStylerColorsIn: aScripter theme: aTheme.
	aScripter
		doStep: [ :aStep | 
			aStep
				label: 'Switch the theme of the rendered diff';
				block: [ :anElement | 
					anElement
						theme: aTargetTheme;
						background: aTargetTheme default contentBackground ] ].
	self assertStylerColorsIn: aScripter theme: aTargetTheme.
	^ aScripter
]

{ #category : #examples }
GtPhlowDiffViewExamples >> viewWithStylerUpdatesPalette [
	<gtExample>
	<return: #BlScripter>
	| aScripter aTheme aColor |
	aScripter := self viewWithStylerInDarkTheme.
	aTheme := aScripter element theme.
	aColor := BrAntColors orange2.
	self assert: aTheme editor pharoReturnArrowForeground rawColor ~= aColor.
	aScripter
		doStep: [ :aStep | 
			aStep
				label: 'Change the return arrow color in the active theme';
				block: [ :anElement | 
					aTheme editor constantAt: #pharoReturnArrowForeground put: aColor.
					aTheme themeModified ] ].
	self assert: aTheme editor pharoReturnArrowForeground rawColor equals: aColor.
	self assertStylerColorsIn: aScripter theme: aTheme.
	^ aScripter
]

{ #category : #examples }
GtPhlowDiffViewExamples >> viewWithThemeableCodeFont [
	<gtExample>
	<return: #BlScripter>
	| aScripter aLightTheme aDarkTheme |
	aLightTheme := BrGlamorousLightTheme new.
	aLightTheme editor
		defaultCodeFont: (BlFont new
				familyName: 'Menlo';
				fontSize: 21).
	aDarkTheme := BrGlamorousDarkTheme new.
	aDarkTheme editor
		defaultCodeFont: (BlFont new
				familyName: 'Monaco';
				fontSize: 28).
	aScripter := BlScripter new.
	aScripter
		element: (self viewWithStyler asElementDo: [ :anElement | anElement ]).
	{aLightTheme.
		aDarkTheme}
		do: [ :aTheme | 
			| aFont |
			aFont := aTheme editor defaultCodeFont.
			aScripter
				doStep: [ :aStep | 
					aStep
						label: 'Apply the theme to the displayed diff';
						block: [ :anElement | 
							anElement theme: aTheme.
							aScripter space root
								theme: aTheme;
								background: aTheme default contentBackground ] ].
			{GtDiffOldTextId.
				GtDiffNewTextId}
				do: [ :anEditorId | 
					aScripter
						checkStep: [ :aStep | 
							aStep
								label: 'Resolve the themed code font in ' , anEditorId name;
								// anEditorId;
								onThisOrBreadthFirstChildOfKind: BrTextEditorParagraphElement;
								do: [ :aParagraph | 
									| aStyle |
									aStyle := BlTextFontAndStyleBuilder new.
									(aParagraph text attributesAt: 1)
										do: [ :anAttribute | anAttribute applyOnFontAndStyleBuilder: aStyle theme: aParagraph theme ].
									self assert: aStyle resolvedFontFamilyName equals: aFont fontFamily.
									self
										assert: aStyle resolvedFontSize value
										equals: aFont fontSize * 12 / 14 ] ] ] ].
	^ aScripter
]
