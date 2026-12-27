"
I show the plain Markdown that a GtPhlowMarkdownWriter writes for each kind of exported view.
"
Class {
	#name : #GtPhlowMarkdownWriterExamples,
	#superclass : #Object,
	#category : #'GToolkit-Phlow-Export-Examples'
}

{ #category : #fixtures }
GtPhlowMarkdownWriterExamples >> binaryTreeBelow: anInteger [
	^(GtPhlowView empty tree)
		items: [#(1)];
		children: 
				[:each |
				each < anInteger
					ifTrue: [Array with: each * 2 with: each * 2 + 1]
					ifFalse: [#()]];
		itemText: [:each | each printString]
]

{ #category : #examples }
GtPhlowMarkdownWriterExamples >> columnedTree [
	"A columned tree is a nested bullet list whose nodes join their cells, under a line with the titles of the columns"
	<gtExample>
	| markdown |
	markdown := self markdownOfView: ((GtPhlowView empty columnedTree)
						items: [#(1)];
						children: 
								[:each |
								each < 2 ifTrue: [Array with: each * 2 with: each * 2 + 1] ifFalse: [#()]];
						column: 'Number' text: [:each | each printString];
						column: 'Double' text: [:each | (each * 2) printString]).
	self assert: markdown
		equals: (self lines: (Array
						with: '*Number · Double*'
						with: ''
						with: '- 1 · 2'
						with: '  - 2 · 4'
						with: '  - 3 · 6')).
	^markdown
]

{ #category : #examples }
GtPhlowMarkdownWriterExamples >> emptyList [
	"A list without items says so"
	<gtExample>
	| markdown |
	markdown := self markdownOfView: (GtPhlowView empty list items: [#()]).
	self assert: markdown equals: '*No items.*'.
	^markdown
]

{ #category : #examples }
GtPhlowMarkdownWriterExamples >> emptyTable [
	"A table without rows keeps its header and says that it has no rows"
	<gtExample>
	| markdown |
	markdown := self markdownOf: #gtNoNumbersFor:.
	self assert: markdown
		equals: (self lines: #('| Number |' '| --- |' '' '*No rows.*')).
	^markdown
]

{ #category : #examples }
GtPhlowMarkdownWriterExamples >> escapedCells [
	"Text that looks like Markdown or HTML stays text, on one line"
	<gtExample>
	| markdown |
	markdown := self markdownOf: #gtMarkupFor:.
	self assert: (markdown lines allButFirst: 2)
		equals: #('| a \| b |' '| \<b\>not bold\</b\> |' '| two lines |' '| \*not emphasized\* |' '| \# not a heading |' '| \- not a list |' '| 1\. not a list |' '| \~\~\~ not code |' '| \&copy; not an entity |').
	^markdown
]

{ #category : #examples }
GtPhlowMarkdownWriterExamples >> failure [
	"A view that failed shows its error"
	<gtExample>
	| markdown |
	markdown := self markdownOf: #gtBrokenFor:.
	self assert: markdown equals: '*(error: ZeroDivide)*'.
	^markdown
]

{ #category : #fixtures }
GtPhlowMarkdownWriterExamples >> lines: aCollection [
	^String lf join: aCollection
]

{ #category : #examples }
GtPhlowMarkdownWriterExamples >> list [
	"A list is a bullet list"
	<gtExample>
	| markdown |
	markdown := self markdownOf: #gtNamesFor:.
	self assert: markdown equals: (self lines: #('- alpha' '- beta' '- gamma')).
	^markdown
]

{ #category : #fixtures }
GtPhlowMarkdownWriterExamples >> markdownOf: aSelector [
	^self markdownOfView: (self viewOf: aSelector)
]

{ #category : #fixtures }
GtPhlowMarkdownWriterExamples >> markdownOfView: aView [
	^self markdownOfView: aView limits: GtPhlowExportLimits new
]

{ #category : #fixtures }
GtPhlowMarkdownWriterExamples >> markdownOfView: aView limits: anExportLimits [
	^GtPhlowMarkdownWriter new
		markdownOf: ((GtPhlowExportedViewBuilder
				strategy: GtPhlowExportAsDeclared new
				limits: anExportLimits) exportedViewOf: aView)
]

{ #category : #examples }
GtPhlowMarkdownWriterExamples >> picture [
	"A picture cannot be written without a file: the reason why the view is a picture is written instead"
	<gtExample>
	| markdown |
	markdown := self markdownOf: #gtSquareFor:.
	self assert: markdown
		equals: '*(picture: not a list, table, tree or text view)*'.
	^markdown
]

{ #category : #examples }
GtPhlowMarkdownWriterExamples >> table [
	"A columned list is a table, with the titles of its columns as header"
	<gtExample>
	| markdown |
	markdown := self markdownOf: #gtNumbersFor:.
	self assert: markdown
		equals: (self
				lines: #('| Number | Square |' '| --- | --- |' '| 1 | 1 |' '| 2 | 4 |' '| 3 | 9 |')).
	^markdown
]

{ #category : #examples }
GtPhlowMarkdownWriterExamples >> tableWithErrorCell [
	"A cell that failed shows its error, in italics"
	<gtExample>
	| markdown |
	markdown := self markdownOf: #gtFailingFor:.
	self assert: (markdown lines at: 4) equals: '| 0 | *error: ZeroDivide* |'.
	^markdown
]

{ #category : #examples }
GtPhlowMarkdownWriterExamples >> tableWithPictureCells [
	"A cell that is a picture is marked as one"
	<gtExample>
	| markdown |
	markdown := self markdownOf: #gtSwatchesFor:.
	self assert: (markdown lines allButFirst: 2)
		equals: #('| red | *(picture)* |' '| green | *(picture)* |').
	^markdown
]

{ #category : #examples }
GtPhlowMarkdownWriterExamples >> text [
	"A text is a code block whose fence is longer than any run of backquotes in it"
	<gtExample>
	| markdown |
	markdown := self markdownOf: #gtNotesFor:.
	self assert: markdown
		equals: (self
				lines: #('````' 'First line' 'second line with ``` and |' '````')).
	^markdown
]

{ #category : #examples }
GtPhlowMarkdownWriterExamples >> tree [
	"A tree is a nested bullet list, two spaces deeper for each level"
	<gtExample>
	| markdown |
	markdown := self markdownOfView: (self binaryTreeBelow: 4).
	self assert: markdown
		equals: (self
				lines: #('- 1' '  - 2' '    - 4' '    - 5' '  - 3' '    - 6' '    - 7')).
	^markdown
]

{ #category : #examples }
GtPhlowMarkdownWriterExamples >> truncatedList [
	"A list cut by the limits ends with a note of how much is shown"
	<gtExample>
	| markdown |
	markdown := self markdownOfView: (self viewOf: #gtManyNamesFor:)
				limits: ((GtPhlowExportLimits new)
						maximumRows: 2;
						yourself).
	self assert: markdown
		equals: (self lines: #('- name 1' '- name 2' '' '*First 2 of 101 items.*')).
	^markdown
]

{ #category : #examples }
GtPhlowMarkdownWriterExamples >> truncatedText [
	"A text cut by the limits ends with a note of how much is shown"
	<gtExample>
	| markdown |
	markdown := self markdownOfView: (self viewOf: #gtNotesFor:)
				limits: ((GtPhlowExportLimits new)
						maximumTextSize: 10;
						yourself).
	self assert: markdown
		equals: (self
				lines: #('```' 'First line' '```' '' '*First 10 of 37 characters.*')).
	^markdown
]

{ #category : #examples }
GtPhlowMarkdownWriterExamples >> truncatedTree [
	"A tree cut by the limits ends with a note"
	<gtExample>
	| markdown |
	markdown := self markdownOfView: (self binaryTreeBelow: 4)
				limits: ((GtPhlowExportLimits new)
						maximumNodes: 3;
						yourself).
	self assert: (markdown lines last: 2)
		equals: #('' '*Some nodes are left out.*').
	self
		assert: (markdown lines count: [:each | each includesSubstring: '- '])
		equals: 3.
	^markdown
]

{ #category : #fixtures }
GtPhlowMarkdownWriterExamples >> viewOf: aSelector [
	^GtPhlowView empty on: GtPhlowExportFixture new perform: aSelector
]
