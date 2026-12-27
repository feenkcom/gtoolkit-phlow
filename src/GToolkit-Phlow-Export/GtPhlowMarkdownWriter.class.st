"
I write an exported view as plain Markdown, for any Markdown reader: a list as a bullet list, a table as a table, a tree or a columned tree as nested bullet lists, a text as a code block. Plain Markdown has no picture without a file, so a picture or a failure becomes a note in italics.
"
Class {
	#name : #GtPhlowMarkdownWriter,
	#superclass : #GtPhlowExportedViewVisitor,
	#instVars : [
		'cellWriter'
	],
	#category : #'GToolkit-Phlow-Export'
}

{ #category : #private }
GtPhlowMarkdownWriter >> addLinesOfNodes: aCollection depth: anInteger to: aLineCollection [
	"Two spaces per level nest the list of the children under their node"
	aCollection do: 
			[:each |
			aLineCollection
				add: (String new: anInteger * 2 withAll: Character space) , '- '
						, (' · ' join: (each cells collect: [:cell | self markdownOfCell: cell])).
			self
				addLinesOfNodes: each children
				depth: anInteger + 1
				to: aLineCollection]
]

{ #category : #private }
GtPhlowMarkdownWriter >> codeBlockOf: aString [
	"The fence is longer than any run of backquotes in the text"
	| fence |
	fence := '```'.
	[aString includesSubstring: fence] whileTrue: [fence := fence , '`'].
	^fence , String lf , aString withUnixLineEndings , String lf , fence
]

{ #category : #initialization }
GtPhlowMarkdownWriter >> initialize [
	super initialize.
	cellWriter := GtPhlowMarkdownCellWriter new
]

{ #category : #private }
GtPhlowMarkdownWriter >> lines: aCollection ifEmpty: anEmptyNote note: aNote [
	^aCollection ifEmpty: ['*' , anEmptyNote , '*']
		ifNotEmpty: [self lines: aCollection note: aNote]
]

{ #category : #private }
GtPhlowMarkdownWriter >> lines: aCollection note: aNote [
	"A note follows an empty line, so that it neither continues a list nor becomes a row of a table"
	^String streamContents: 
			[:aStream |
			aCollection do: [:each | aStream nextPutAll: each]
				separatedBy: [aStream lf].
			aNote ifNotEmpty: 
					[aStream
						lf;
						lf;
						nextPutAll: '*';
						nextPutAll: aNote;
						nextPutAll: '*']]
]

{ #category : #writing }
GtPhlowMarkdownWriter >> markdownOf: anExportedView [
	^anExportedView acceptVisitor: self
]

{ #category : #private }
GtPhlowMarkdownWriter >> markdownOfCell: anExportedCell [
	^anExportedCell acceptVisitor: cellWriter
]

{ #category : #private }
GtPhlowMarkdownWriter >> noteOfTruncated: anExportedView showing: aShownCount of: aTotalCount units: aString [
	^anExportedView isTruncated
		ifTrue: 
			['First ' , aShownCount printString , ' of ' , aTotalCount printString
				, ' ' , aString
				, '.']
		ifFalse: ['']
]

{ #category : #private }
GtPhlowMarkdownWriter >> row: aCollection [
	^'| ' , (' | ' join: aCollection) , ' |'
]

{ #category : #visiting }
GtPhlowMarkdownWriter >> visitExportedFailure: anExportedFailure [
	^'*(' , (cellWriter escaped: anExportedFailure reason) , ')*'
]

{ #category : #visiting }
GtPhlowMarkdownWriter >> visitExportedList: anExportedList [
	^self
		lines: (anExportedList cells
				collect: [:each | '- ' , (self markdownOfCell: each)])
		ifEmpty: 'No items.'
		note: (self
				noteOfTruncated: anExportedList
				showing: anExportedList cells size
				of: anExportedList totalCount
				units: 'items')
]

{ #category : #visiting }
GtPhlowMarkdownWriter >> visitExportedPicture: anExportedPicture [
	"Plain Markdown has no picture without a file: the reason why the view is a picture is written instead"
	^'*(picture: ' , (cellWriter escaped: anExportedPicture reason) , ')*'
]

{ #category : #visiting }
GtPhlowMarkdownWriter >> visitExportedTable: anExportedTable [
	| titles |
	titles := anExportedTable columnTitles
				collect: [:each | cellWriter escaped: each].
	^self
		lines: (Array with: (self row: titles)
				with: (self row: (titles collect: [:each | '---'])))
					, (anExportedTable rows
							collect: [:each | self row: (each cells collect: [:cell | self markdownOfCell: cell])])
		note: (anExportedTable rows ifEmpty: ['No rows.']
				ifNotEmpty: 
					[self
						noteOfTruncated: anExportedTable
						showing: anExportedTable rows size
						of: anExportedTable totalCount
						units: 'rows'])
]

{ #category : #visiting }
GtPhlowMarkdownWriter >> visitExportedText: anExportedText [
	^self lines: (Array with: (self codeBlockOf: anExportedText string))
		note: (self
				noteOfTruncated: anExportedText
				showing: anExportedText string size
				of: anExportedText totalSize
				units: 'characters')
]

{ #category : #visiting }
GtPhlowMarkdownWriter >> visitExportedTree: anExportedTree [
	"A columned tree is a tree whose nodes have one cell per column, under a line with the titles of the columns"
	| lines |
	lines := OrderedCollection new.
	anExportedTree columnTitles ifNotEmpty: 
			[:titles |
			lines
				add: '*'
							, (' · ' join: (titles collect: [:each | cellWriter escaped: each])) , '*';
				add: ''].
	self
		addLinesOfNodes: anExportedTree roots
		depth: 0
		to: lines.
	^self lines: lines
		note: (anExportedTree roots ifEmpty: ['No nodes.']
				ifNotEmpty: 
					[anExportedTree isTruncated
						ifTrue: ['Some nodes are left out.']
						ifFalse: ['']])
]
