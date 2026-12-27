"
I show how Phlow views are exported as data or as pictures, for each kind of view, declaration and limit.
"
Class {
	#name : #GtPhlowExportExamples,
	#superclass : #Object,
	#category : #'GToolkit-Phlow-Export-Examples'
}

{ #category : #examples }
GtPhlowExportExamples >> builder [
	"A builder exports views with its strategy, within its limits"
	<gtExample>
	| builder |
	builder := GtPhlowExportedViewBuilder
				strategy: GtPhlowExportAsDeclared new.
	self assert: builder limits maximumRows equals: 100.
	^builder
]

{ #category : #examples }
GtPhlowExportExamples >> chainedForwardedDeclaration [
	"A forward view to a forward view reads the declaration of each forwarder, as a preview of the wiki does"
	<gtExample>
	| picture |
	picture := self exportedViewOfView: ((GtPhlowView empty forward)
						object: [self fixture];
						view: #gtNumbersAsPictureFor:).
	self assert: picture isPicture.
	self assert: picture reason equals: 'exported as a picture'.
	^picture
]

{ #category : #examples }
GtPhlowExportExamples >> changedLimits [
	"A builder reads as much of a view as its limits allow: here more nodes, but only two levels"
	<gtExample>
	| builder tree |
	builder := GtPhlowExportedViewBuilder strategy: GtPhlowExportAsData new
				limits: ((self limits)
						maximumNodes: 1000;
						maximumDepth: 2;
						yourself).
	tree := builder exportedViewOf: ((GtPhlowView empty tree)
						items: [#(0)];
						children: [:each | each = 0 ifTrue: [1 to: 400] ifFalse: [#(1)]]).
	self assert: tree nodeCount equals: 401.
	self assert: (tree roots first children
				allSatisfy: [:each | each children isEmpty]).
	self assert: tree isTruncated.
	^tree
]

{ #category : #examples }
GtPhlowExportExamples >> columnedTree [
	"A columned tree is exported with its column titles, so that a writer can show its columns"
	<gtExample>
	| tree |
	tree := self exportedViewOf: #gtColumnedTreeFor:.
	self assert: tree class equals: GtPhlowExportedColumnedTree.
	self assert: tree columnTitles equals: #('Number' 'Double').
	self assert: (self stringsOf: tree roots first cells) equals: #('1' '2').
	self assert: tree roots first isExpanded not.
	self assert: tree nodeCount equals: 15.
	^tree
]

{ #category : #examples }
GtPhlowExportExamples >> dataStrategy [
	"The data strategy ignores what views declare: a declared picture becomes data, and element cells make the view a picture"
	<gtExample>
	| builder exported |
	builder := GtPhlowExportedViewBuilder strategy: GtPhlowExportAsData new.
	exported := #(#gtNumbersAsPictureFor: #gtSwatchesFor:)
				collect: [:each | builder exportedViewOf: (self viewOf: each)].
	self assert: (exported collect: [:each | each isPicture])
		equals: #(false true).
	^exported
]

{ #category : #examples }
GtPhlowExportExamples >> declaredPicture [
	"A view that declares exportAsPicture stays a picture, even when it could be data"
	<gtExample>
	| picture |
	picture := self exportedViewOf: #gtNumbersAsPictureFor:.
	self assert: picture isPicture.
	self assert: picture reason equals: 'exported as a picture'.
	^picture
]

{ #category : #examples }
GtPhlowExportExamples >> emptyList [
	"A view without items is exported as data without items, not as a picture"
	<gtExample>
	| list |
	list := self exportedViewOfView: (GtPhlowView empty list items: [#()]).
	self assert: list cells isEmpty.
	self assert: list isTruncated not.
	^list
]

{ #category : #examples }
GtPhlowExportExamples >> errorCell [
	"A cell whose computation fails is an error cell; the other cells are exported"
	<gtExample>
	| table |
	table := self exportedViewOf: #gtFailingFor:.
	self
		assert: (table rows collect: [:each | each cells last printString]) asArray
		equals: #('10' 'error: ZeroDivide' '5').
	^table
]

{ #category : #examples }
GtPhlowExportExamples >> explicitViewAsPicture [
	"A view that draws its own element can only be shown as a picture"
	<gtExample>
	| picture |
	picture := self exportedViewOf: #gtSquareFor:.
	self assert: picture isPicture.
	self assert: picture reason equals: 'not a list, table, tree or text view'.
	^picture
]

{ #category : #fixtures }
GtPhlowExportExamples >> exportedViewOf: aSelector [
	^self exportedViewOfView: (self viewOf: aSelector)
]

{ #category : #fixtures }
GtPhlowExportExamples >> exportedViewOfView: aView [
	^(GtPhlowExportedViewBuilder strategy: GtPhlowExportAsDeclared new)
		exportedViewOf: aView
]

{ #category : #examples }
GtPhlowExportExamples >> failingView [
	"A view whose items cannot be computed is exported as a failure, a picture that shows the error as GT does"
	<gtExample>
	| picture |
	picture := self exportedViewOfView: ((GtPhlowView empty columnedList)
						items: [1 / 0];
						column: 'Item' text: [:each | each printString]).
	self assert: picture class equals: GtPhlowExportedFailure.
	self assert: picture reason equals: 'error: ZeroDivide'.
	^picture
]

{ #category : #examples }
GtPhlowExportExamples >> fixture [
	"An object with one view of each kind"
	<gtExample>
	^GtPhlowExportFixture new
]

{ #category : #examples }
GtPhlowExportExamples >> forwardedDeclaration [
	"A forward view that declares nothing is exported as the view it forwards to declares"
	<gtExample>
	| table |
	table := self exportedViewOf: #gtForwardedSwatchesFor:.
	self assert: table hasPictureCells.
	^table
]

{ #category : #examples }
GtPhlowExportExamples >> forwardedObjectComputedOnce [
	"Exporting a forward view computes its object once: for the preview of an example, computing it runs the example"
	<gtExample>
	| count exported |
	count := 0.
	exported := self exportedViewOfView: ((GtPhlowView empty forward)
						object: 
								[count := count + 1.
								self fixture];
						view: #gtNumbersFor:).
	self assert: count equals: 1.
	self assert: exported isPicture not.
	^exported
]

{ #category : #examples }
GtPhlowExportExamples >> limits [
	"By default an export reads at most 100 rows, 300 tree nodes down to 6 levels, and 20,000 characters"
	<gtExample>
	| limits |
	limits := GtPhlowExportLimits new.
	self assert: limits maximumRows equals: 100.
	self assert: limits maximumNodes equals: 300.
	self assert: limits maximumDepth equals: 6.
	self assert: limits maximumTextSize equals: 20000.
	^limits
]

{ #category : #examples }
GtPhlowExportExamples >> list [
	<gtExample>
	| list |
	list := self exportedViewOf: #gtNamesFor:.
	self assert: (self stringsOf: list cells) equals: #('alpha' 'beta' 'gamma').
	self assert: list totalCount equals: 3.
	^list
]

{ #category : #examples }
GtPhlowExportExamples >> pictureCell [
	"A picture cell builds the element of its row as the list does, as wide as its column"
	<gtExample>
	| cell element |
	cell := self tableWithPictures rows first cells last.
	self assert: cell rowObject key equals: 'red'.
	element := cell asElement.
	element forceLayout.
	self assert: element width equals: 40.
	self assert: element height > 0.
	^cell
]

{ #category : #examples }
GtPhlowExportExamples >> pictureStrategy [
	"The strategy exporters use by default: every view is a picture, whatever it declares"
	<gtExample>
	| builder pictures |
	builder := GtPhlowExportedViewBuilder strategy: GtPhlowExportAsPicture new.
	pictures := #(#gtNumbersFor: #gtNotesFor: #gtSwatchesFor:)
				collect: [:each | builder exportedViewOf: (self viewOf: each)].
	self assert: (pictures allSatisfy: [:each | each isPicture]).
	^pictures
]

{ #category : #examples }
GtPhlowExportExamples >> row [
	"A row of a table has one cell per column and knows the titles of its columns"
	<gtExample>
	| row |
	row := self tableWithPictures rows first.
	self assert: row columnTitles equals: #('Name' 'Swatch').
	self assert: (self stringsOf: row cells) equals: #('red' 'picture').
	self assert: row hasPictureCells.
	self assert: row printString equals: 'red · picture'.
	^row
]

{ #category : #examples }
GtPhlowExportExamples >> rowLimit [
	<gtExample>
	| builder table |
	builder := GtPhlowExportedViewBuilder strategy: GtPhlowExportAsData new.
	table := builder exportedViewOf: ((GtPhlowView empty columnedList)
						items: [1 to: builder limits maximumRows + 1];
						column: 'Item' text: [:each | each printString]).
	self assert: table rows size equals: builder limits maximumRows.
	self assert: table totalCount equals: builder limits maximumRows + 1.
	self assert: table isTruncated.
	^table
]

{ #category : #fixtures }
GtPhlowExportExamples >> stringsOf: aCollection [
	^(aCollection collect: [:each | each printString]) asArray
]

{ #category : #examples }
GtPhlowExportExamples >> table [
	"A columned list whose cells are text becomes a table with the titles and texts of its columns"
	<gtExample>
	| table |
	table := self exportedViewOf: #gtNumbersFor:.
	self assert: table columnTitles equals: #('Number' 'Square').
	self assert: (table rows collect: [:each | self stringsOf: each cells])
		equals: #(#('1' '1') #('2' '4') #('3' '9')).
	self assert: table isTruncated not.
	self assert: table hasPictureCells not.
	^table
]

{ #category : #examples }
GtPhlowExportExamples >> tableWithPictures [
	"A view declared exportAsDataWithPictures keeps its text cells and turns its element cells into pictures"
	<gtExample>
	| table |
	table := self exportedViewOf: #gtSwatchesFor:.
	self assert: table hasPictureCells.
	self assert: (table rows collect: [:each | self stringsOf: each cells])
		equals: #(#('red' 'picture') #('green' 'picture')).
	^table
]

{ #category : #examples }
GtPhlowExportExamples >> text [
	<gtExample>
	| text |
	text := self exportedViewOf: #gtNotesFor:.
	self assert: text string lines asArray
		equals: #('First line' 'second line with ``` and |').
	self assert: text isTruncated not.
	^text
]

{ #category : #examples }
GtPhlowExportExamples >> textLimit [
	<gtExample>
	| builder text |
	builder := GtPhlowExportedViewBuilder strategy: GtPhlowExportAsData new.
	text := builder exportedViewOf: (GtPhlowView empty textEditor
						text: [String new: builder limits maximumTextSize + 1 withAll: $a]).
	self assert: text string size equals: builder limits maximumTextSize.
	self assert: text totalSize equals: builder limits maximumTextSize + 1.
	self assert: text isTruncated.
	^text
]

{ #category : #examples }
GtPhlowExportExamples >> tree [
	"The nodes the view expands are open; the children of the other nodes are exported too, closed"
	<gtExample>
	| tree first |
	tree := self exportedViewOf: #gtTreeFor:.
	self assert: tree class equals: GtPhlowExportedTree.
	self assert: tree columnTitles isEmpty.
	self
		assert: (tree roots collect: [:each | each cells first string]) asArray
		equals: #('1' '2').
	self assert: (tree roots allSatisfy: [:each | each isExpanded]).
	first := tree roots first.
	self assert: (first children collect: [:each | each isExpanded]) asArray
		equals: #(false false).
	self
		assert: (first children first children
				collect: [:each | each cells first string]) asArray
		equals: #('4' '5').
	self assert: tree nodeCount equals: 22.
	self assert: tree isTruncated not.
	^tree
]

{ #category : #examples }
GtPhlowExportExamples >> treeDepthLimit [
	"An endless tree is cut below the maximum depth"
	<gtExample>
	| builder tree |
	builder := GtPhlowExportedViewBuilder strategy: GtPhlowExportAsData new.
	tree := builder exportedViewOf: ((GtPhlowView empty tree)
						items: [#(1)];
						children: 
								[:each |
								
								{each * 2.
								each * 2 + 1}]).
	self assert: tree nodeCount
		equals: (2 raisedTo: builder limits maximumDepth) - 1.
	self assert: tree isTruncated.
	^tree
]

{ #category : #examples }
GtPhlowExportExamples >> treeNodeLimit [
	"A wide tree keeps the upper levels and the first nodes of the level where the limit is reached"
	<gtExample>
	| builder tree |
	builder := GtPhlowExportedViewBuilder strategy: GtPhlowExportAsData new.
	tree := builder exportedViewOf: ((GtPhlowView empty tree)
						items: [#(0)];
						children: 
								[:each |
								each = 0 ifTrue: [1 to: builder limits maximumNodes] ifFalse: [#()]]).
	self assert: tree nodeCount equals: builder limits maximumNodes.
	self assert: tree roots first children size
		equals: builder limits maximumNodes - 1.
	self assert: tree isTruncated.
	^tree
]

{ #category : #examples }
GtPhlowExportExamples >> unbuiltView [
	"A view method that fails gives a view with an error, which is exported as a failure"
	<gtExample>
	| picture |
	picture := self exportedViewOf: #gtBrokenFor:.
	self assert: picture view class equals: GtPhlowViewWithError.
	self assert: picture class equals: GtPhlowExportedFailure.
	self assert: picture reason equals: 'error: ZeroDivide'.
	^picture
]

{ #category : #examples }
GtPhlowExportExamples >> undeclaredElementsAsPicture [
	"A view that declares nothing is exported as data only when its cells are text"
	<gtExample>
	| picture |
	picture := self exportedViewOf: #gtUndeclaredSwatchesFor:.
	self assert: picture isPicture.
	self assert: picture reason equals: 'its items are elements, not text'.
	^picture
]

{ #category : #fixtures }
GtPhlowExportExamples >> viewOf: aSelector [
	^GtPhlowView empty on: self fixture perform: aSelector
]
