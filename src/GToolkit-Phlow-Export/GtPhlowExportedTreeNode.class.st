"
I am one node of an exported tree: its cells, its children, and whether the view shows it expanded.
"
Class {
	#name : #GtPhlowExportedTreeNode,
	#superclass : #Object,
	#instVars : [
		'cells',
		'children',
		'isExpanded'
	],
	#category : #'GToolkit-Phlow-Export'
}

{ #category : #'instance creation' }
GtPhlowExportedTreeNode class >> cells: aCollection isExpanded: aBoolean [
	^self new setCells: aCollection isExpanded: aBoolean
]

{ #category : #building }
GtPhlowExportedTreeNode >> addChild: anExportedTreeNode [
	children add: anExportedTreeNode
]

{ #category : #accessing }
GtPhlowExportedTreeNode >> cells [
	"One cell, or one per column of a columned tree"
	^cells
]

{ #category : #accessing }
GtPhlowExportedTreeNode >> children [
	^children
]

{ #category : #testing }
GtPhlowExportedTreeNode >> isExpanded [
	"True when the view shows the children of the node open"
	^isExpanded
]

{ #category : #accessing }
GtPhlowExportedTreeNode >> nodeCount [
	^children inject: 1 into: [:sum :each | sum + each nodeCount]
]

{ #category : #printing }
GtPhlowExportedTreeNode >> printOn: aStream [
	cells do: [:each | aStream print: each]
		separatedBy: [aStream nextPutAll: ' · ']
]

{ #category : #initialization }
GtPhlowExportedTreeNode >> setCells: aCollection isExpanded: aBoolean [
	cells := aCollection asArray.
	children := OrderedCollection new.
	isExpanded := aBoolean
]
