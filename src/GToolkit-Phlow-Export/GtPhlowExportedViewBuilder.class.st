"
I build the exported view of a local or remote Phlow view with my strategy, as far as my limits allow. I read the items and texts of a view through the data sources of Remote Phlow, or from the declarative stencil that shows it.
"
Class {
	#name : #GtPhlowExportedViewBuilder,
	#superclass : #Object,
	#instVars : [
		'strategy',
		'limits'
	],
	#category : #'GToolkit-Phlow-Export'
}

{ #category : #'instance creation' }
GtPhlowExportedViewBuilder class >> strategy: anExportStrategy [
	^self strategy: anExportStrategy limits: GtPhlowExportLimits new
]

{ #category : #'instance creation' }
GtPhlowExportedViewBuilder class >> strategy: anExportStrategy limits: anExportLimits [
	^self new setStrategy: anExportStrategy limits: anExportLimits
]

{ #category : #private }
GtPhlowExportedViewBuilder >> columnTitlesOf: aView [
	^aView columns asArray collect: [:each | each title asString]
]

{ #category : #building }
GtPhlowExportedViewBuilder >> exportedColumnedTreeOf: aView [
	^aView canBeGtDeclarativeView
		ifTrue: 
			[self fillTree: (GtPhlowExportedColumnedTree
						columnTitles: (self columnTitlesOf: aView))
				withNodesOf: aView]
		ifFalse: [self exportedPictureOfElementItemsIn: aView]
]

{ #category : #building }
GtPhlowExportedViewBuilder >> exportedFailureOf: aView error: anError [
	^self exportedFailureOf: aView errorMessage: anError description
]

{ #category : #building }
GtPhlowExportedViewBuilder >> exportedFailureOf: aView errorMessage: aString [
	^GtPhlowExportedFailure view: aView reason: 'error: ' , aString
]

{ #category : #building }
GtPhlowExportedViewBuilder >> exportedListOf: aView [
	^aView canBeGtDeclarativeView
		ifTrue: 
			[| dataSource |
			dataSource := self phlowDataSourceOf: aView.
			GtPhlowExportedList cells: ((self nodesWithinRowLimitOf: dataSource)
						collect: [:each | each nodeValue exportedCell])
				totalCount: dataSource retrieveTotalItemsCount]
		ifFalse: [self exportedPictureOfElementItemsIn: aView]
]

{ #category : #building }
GtPhlowExportedViewBuilder >> exportedPictureOf: aView reason: aString [
	^GtPhlowExportedPicture view: aView reason: aString
]

{ #category : #building }
GtPhlowExportedViewBuilder >> exportedPictureOfElementItemsIn: aView [
	^self exportedPictureOf: aView reason: 'its items are elements, not text'
]

{ #category : #building }
GtPhlowExportedViewBuilder >> exportedPictureOfViewWithoutData: aView [
	^self exportedPictureOf: aView
		reason: 'not a list, table, tree or text view'
]

{ #category : #building }
GtPhlowExportedViewBuilder >> exportedTableWithPictureCellsOf: aView [
	"A column whose cells are text gives text cells, any other column picture cells"
	| dataSource titles |
	dataSource := self phlowDataSourceOf: aView.
	titles := self columnTitlesOf: aView.
	^GtPhlowExportedTable
		columnTitles: titles
		rows: ((self nodesWithinRowLimitOf: dataSource) withIndexCollect: 
					[:node :rowIndex |
					GtPhlowExportedRow columnTitles: titles
						cells: (aView columns asArray withIndexCollect: 
									[:column :columnIndex |
									column exportsTextCells
										ifTrue: [(node nodeValue columnValues at: columnIndex) exportedCell]
										ifFalse: 
											[GtPhlowExportedPictureCell
												column: column
												rowObject: node targetObject
												rowIndex: rowIndex
												columnIndex: columnIndex]])])
		totalCount: dataSource retrieveTotalItemsCount
]

{ #category : #building }
GtPhlowExportedViewBuilder >> exportedTextOf: aView [
	^self
		exportedTextOfString: (self phlowDataSourceOf: aView) computeText string
]

{ #category : #building }
GtPhlowExportedViewBuilder >> exportedTextOfString: aString [
	^GtPhlowExportedText
		string: (aString first: (aString size min: limits maximumTextSize))
		totalSize: aString size
]

{ #category : #building }
GtPhlowExportedViewBuilder >> exportedTextTableOf: aView [
	"Every column of a declarative view is text, so its table has only text cells"
	^aView canBeGtDeclarativeView
		ifTrue: [self exportedTableWithPictureCellsOf: aView]
		ifFalse: [self exportedPictureOfElementItemsIn: aView]
]

{ #category : #building }
GtPhlowExportedViewBuilder >> exportedTreeNodeOf: aDataNode [
	"A node the view expands has its children already: it is shown open"
	^GtPhlowExportedTreeNode cells: aDataNode nodeValue exportedCells
		isExpanded: aDataNode hasChildNodesData
]

{ #category : #building }
GtPhlowExportedViewBuilder >> exportedTreeOf: aView [
	^self fillTree: GtPhlowExportedTree new withNodesOf: aView
]

{ #category : #exporting }
GtPhlowExportedViewBuilder >> exportedViewOf: aView [
	"A view that fails while it is read is shown as a picture, which shows the error as GT does"
	^[strategy exportedViewOf: aView builder: self] on: Error
		do: [:anError | self exportedFailureOf: aView error: anError]
]

{ #category : #building }
GtPhlowExportedViewBuilder >> fillTree: anExportedTree withNodesOf: aView [
	"Level by level, so that a limit keeps the upper levels; nodes the view expands stay expanded"
	| dataSource level depth nodeCount |
	dataSource := self phlowDataSourceOf: aView.
	level := (self nodesWithinRowLimitOf: dataSource)
				collect: [:each | each -> (self exportedTreeNodeOf: each)].
	level do: [:each | anExportedTree addRoot: each value].
	nodeCount := level size.
	dataSource retrieveTotalItemsCount > level size
		ifTrue: [anExportedTree beTruncated].
	depth := 1.
	[level isEmpty] whileFalse: 
			[| nextLevel |
			nextLevel := OrderedCollection new.
			level do: 
					[:each |
					| children shown |
					children := dataSource buildChildrenForNode: each key atPath: #().
					shown := depth < limits maximumDepth
								ifTrue: [children first: (children size min: limits maximumNodes - nodeCount)]
								ifFalse: [#()].
					shown size < children size ifTrue: [anExportedTree beTruncated].
					nodeCount := nodeCount + shown size.
					shown do: 
							[:child |
							| node |
							node := self exportedTreeNodeOf: child.
							each value addChild: node.
							nextLevel add: child -> node]].
			level := nextLevel.
			depth := depth + 1].
	^anExportedTree
]

{ #category : #views }
GtPhlowExportedViewBuilder >> gtLimitsFor: aView [
	<gtView>
	^(aView forward)
		title: 'Limits';
		question: 'How much of a view does this builder read at most?';
		priority: 20;
		object: [limits];
		view: #gtLimitsFor:
]

{ #category : #views }
GtPhlowExportedViewBuilder >> gtStrategyFor: aView [
	<gtView>
	^(aView textEditor)
		title: 'Strategy';
		question: 'Which strategy decides how views are exported, and what does it do?';
		priority: 10;
		text: 
				[strategy class name asRopedText bold
					, (String cr , String cr , strategy class comment) asRopedText]
]

{ #category : #limits }
GtPhlowExportedViewBuilder >> limits [
	^limits
]

{ #category : #private }
GtPhlowExportedViewBuilder >> nodesWithinRowLimitOf: aDataSource [
	| nodes |
	nodes := OrderedCollection new.
	aDataSource
		forNodesFrom: 1
		to: limits maximumRows
		withIndexDo: [:each | nodes add: each].
	^nodes asArray
]

{ #category : #private }
GtPhlowExportedViewBuilder >> phlowDataSourceOf: aView [
	"The data source of Remote Phlow computes the items and their text as a remote GT shows them"
	^aView asGtDeclarativeView phlowDataSource
]

{ #category : #initialization }
GtPhlowExportedViewBuilder >> setStrategy: anExportStrategy limits: anExportLimits [
	strategy := anExportStrategy.
	limits := anExportLimits
]
