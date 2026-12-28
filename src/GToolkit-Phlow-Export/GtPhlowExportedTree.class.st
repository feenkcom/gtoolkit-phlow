"
I am the exported nodes of a tree view; I know whether some nodes are left out.
"
Class {
	#name : #GtPhlowExportedTree,
	#superclass : #GtPhlowExportedView,
	#instVars : [
		'roots',
		'isTruncated'
	],
	#category : #'GToolkit-Phlow-Export'
}

{ #category : #visiting }
GtPhlowExportedTree >> acceptVisitor: aVisitor [
	^aVisitor visitExportedTree: self
]

{ #category : #building }
GtPhlowExportedTree >> addRoot: anExportedTreeNode [
	roots add: anExportedTreeNode
]

{ #category : #building }
GtPhlowExportedTree >> beTruncated [
	isTruncated := true
]

{ #category : #accessing }
GtPhlowExportedTree >> columnTitles [
	"A tree without columns has no titles"
	^#()
]

{ #category : #accessing }
GtPhlowExportedTree >> description [
	^'tree of ' , self nodeCount printString , ' nodes'
		, (isTruncated ifTrue: [', not all'] ifFalse: [''])
]

{ #category : #views }
GtPhlowExportedTree >> gtContentFor: aView [
	<gtView>
	^(aView tree)
		title: 'Content';
		question: 'Which nodes of the view are exported?';
		priority: 10;
		items: [roots];
		children: [:each | each children];
		itemText: [:each | each printString];
		expandAll
]

{ #category : #initialization }
GtPhlowExportedTree >> initialize [
	super initialize.
	roots := OrderedCollection new.
	isTruncated := false
]

{ #category : #testing }
GtPhlowExportedTree >> isTruncated [
	"True when some nodes of the view are left out"
	^isTruncated
]

{ #category : #accessing }
GtPhlowExportedTree >> nodeCount [
	^roots inject: 0 into: [:sum :each | sum + each nodeCount]
]

{ #category : #accessing }
GtPhlowExportedTree >> roots [
	^roots
]
