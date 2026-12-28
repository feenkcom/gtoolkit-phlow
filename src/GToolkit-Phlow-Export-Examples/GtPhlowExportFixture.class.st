"
I am an object with one view of each kind that GtPhlowExportExamples and the wiki examples export: lists, tables, trees, texts, element cells, a graphical view, forwards, and views that fail.
"
Class {
	#name : #GtPhlowExportFixture,
	#superclass : #Object,
	#category : #'GToolkit-Phlow-Export-Examples'
}

{ #category : #accessing }
GtPhlowExportFixture >> childrenOf: anInteger [
	^anInteger < 8
		ifTrue: 
			[
			{anInteger * 2.
			anInteger * 2 + 1}]
		ifFalse: [#()]
]

{ #category : #accessing }
GtPhlowExportFixture >> colors [
	^
	{'red' -> Color red.
	'green' -> Color green}
]

{ #category : #views }
GtPhlowExportFixture >> gtBrokenFor: aView [
	<gtView>
	^(aView list)
		title: 'Broken';
		question: 'What does a view that cannot be built show?';
		priority: 140;
		items: (Array with: 1 / 0)
]

{ #category : #views }
GtPhlowExportFixture >> gtColumnedTreeFor: aView [
	<gtView>
	^(aView columnedTree)
		title: 'Columned tree';
		question: 'Which numbers does each number below 8 lead to, with their doubles?';
		priority: 40;
		items: [#(1)];
		children: [:each | self childrenOf: each];
		column: 'Number' text: [:each | each printString];
		column: 'Double' text: [:each | (each * 2) printString]
]

{ #category : #views }
GtPhlowExportFixture >> gtFailingFor: aView [
	<gtView>
	^(aView columnedList)
		title: 'Quotients';
		question: 'What is 10 divided by each number, including zero?';
		priority: 90;
		items: [#(1 0 2)];
		column: 'Number' text: [:each | each printString];
		column: 'Quotient' text: [:each | (10 / each) printString]
]

{ #category : #views }
GtPhlowExportFixture >> gtForwardedSwatchesFor: aView [
	<gtView>
	^(aView forward)
		title: 'Forwarded swatches';
		question: 'Which colours are there, with a swatch of each, through a forward view?';
		priority: 120;
		object: [self];
		view: #gtSwatchesFor:
]

{ #category : #views }
GtPhlowExportFixture >> gtManyNamesFor: aView [
	<gtView>
	^(aView list)
		title: 'Many names';
		question: 'Which names are there, more than an export shows?';
		priority: 120;
		items: 
				[(1 to: GtPhlowExportLimits new maximumRows + 1)
					collect: [:each | 'name ' , each printString]]
]

{ #category : #views }
GtPhlowExportFixture >> gtMarkupFor: aView [
	<gtView>
	^(aView columnedList)
		title: 'Markup';
		question: 'Which texts look like Markdown or HTML?';
		priority: 60;
		items: [self markupTexts];
		column: 'Text' text: [:each | each]
]

{ #category : #views }
GtPhlowExportFixture >> gtMarkupTreeFor: aView [
	<gtView>
	^(aView tree)
		title: 'Markup tree';
		question: 'Which texts look like HTML, as nodes of a tree?';
		priority: 65;
		items: [self markupTexts];
		children: [:each | #()]
]

{ #category : #views }
GtPhlowExportFixture >> gtNamesFor: aView [
	<gtView>
	^(aView list)
		title: 'Names';
		question: 'Which names are there?';
		priority: 20;
		items: [#('alpha' 'beta' 'gamma')]
]

{ #category : #views }
GtPhlowExportFixture >> gtNoNumbersFor: aView [
	<gtView>
	^(aView columnedList)
		title: 'No numbers';
		question: 'Which numbers are there, when there are none?';
		priority: 130;
		items: [#()];
		column: 'Number' text: [:each | each printString]
]

{ #category : #views }
GtPhlowExportFixture >> gtNotesFor: aView [
	<gtView>
	^(aView textEditor)
		title: 'Notes';
		question: 'Which notes are there?';
		priority: 50;
		text: ['First line' , String cr , 'second line with ``` and |']
]

{ #category : #views }
GtPhlowExportFixture >> gtNumbersAsPictureFor: aView [
	<gtView>
	^(aView forward)
		title: 'Numbers as a picture';
		question: 'Which numbers are there, with their squares, shown as a picture outside GT?';
		priority: 110;
		object: [self];
		view: #gtNumbersFor:;
		exportAsPicture
]

{ #category : #views }
GtPhlowExportFixture >> gtNumbersFor: aView [
	<gtView>
	^(aView columnedList)
		title: 'Numbers';
		question: 'Which numbers are there, with their squares?';
		priority: 10;
		items: [#(1 2 3)];
		column: 'Number' text: [:each | each printString];
		column: 'Square' text: [:each | (each * each) printString]
]

{ #category : #views }
GtPhlowExportFixture >> gtSquareFor: aView [
	<gtView>
	^(aView explicit)
		title: 'Square';
		question: 'How does a blue square look?';
		priority: 100;
		stencil: [self swatchOf: Color blue]
]

{ #category : #views }
GtPhlowExportFixture >> gtSwatchesFor: aView [
	<gtView>
	^(aView columnedList)
		title: 'Swatches';
		question: 'Which colours are there, with a swatch of each?';
		priority: 70;
		items: [self colors];
		column: 'Name' text: [:each | each key];
		column: 'Swatch'
			stencil: [:each | self swatchOf: each value]
			width: 40;
		exportAsDataWithPictures
]

{ #category : #views }
GtPhlowExportFixture >> gtTreeFor: aView [
	<gtView>
	^(aView tree)
		title: 'Tree';
		question: 'Which numbers does each number below 8 lead to, doubled and doubled plus one?';
		priority: 30;
		items: [#(1 2)];
		children: [:each | self childrenOf: each];
		itemText: [:each | each printString];
		expandUpTo: 1
]

{ #category : #views }
GtPhlowExportFixture >> gtUndeclaredSwatchesFor: aView [
	<gtView>
	^(aView columnedList)
		title: 'Undeclared swatches';
		question: 'Which colours are there, with a swatch of each, in a view that declares no export?';
		priority: 80;
		items: [self colors];
		column: 'Name' text: [:each | each key];
		column: 'Swatch'
			stencil: [:each | self swatchOf: each value]
			width: 40
]

{ #category : #accessing }
GtPhlowExportFixture >> markupTexts [
	^
	{'a | b'.
	'<b>not bold</b>'.
	'two' , String cr , 'lines'.
	'*not emphasized*'.
	'# not a heading'.
	'- not a list'.
	'1. not a list'.
	'~~~ not code'.
	'&copy; not an entity'}
]

{ #category : #accessing }
GtPhlowExportFixture >> swatchOf: aColor [
	^(BlElement new)
		size: 20 @ 12;
		background: aColor;
		yourself
]
