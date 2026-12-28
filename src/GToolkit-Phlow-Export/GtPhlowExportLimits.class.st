"
I say how much of a view an export reads at most: rows of a list or table, nodes and levels of a tree, characters of a text. My defaults keep an export small; an exporter that wants more changes them.
"
Class {
	#name : #GtPhlowExportLimits,
	#superclass : #Object,
	#instVars : [
		'maximumRows',
		'maximumNodes',
		'maximumDepth',
		'maximumTextSize'
	],
	#category : #'GToolkit-Phlow-Export'
}

{ #category : #views }
GtPhlowExportLimits >> gtLimitsFor: aView [
	<gtView>
	^(aView columnedList)
		title: 'Limits';
		question: 'How much of a view does an export read at most?';
		priority: 10;
		items: 
				[
				{'Rows of a list or table, roots of a tree' -> maximumRows.
				'Nodes of a tree' -> maximumNodes.
				'Levels of a tree' -> maximumDepth.
				'Characters of a text' -> maximumTextSize}];
		column: 'Limit' text: [:each | each key];
		column: 'Maximum'
			text: [:each | each value]
			width: 80
]

{ #category : #initialization }
GtPhlowExportLimits >> initialize [
	super initialize.
	maximumRows := 100.
	maximumNodes := 300.
	maximumDepth := 6.
	maximumTextSize := 20000
]

{ #category : #accessing }
GtPhlowExportLimits >> maximumDepth [
	"The levels of a tree, its roots included"
	^maximumDepth
]

{ #category : #accessing }
GtPhlowExportLimits >> maximumDepth: anInteger [
	maximumDepth := anInteger
]

{ #category : #accessing }
GtPhlowExportLimits >> maximumNodes [
	"The nodes of a tree, all levels together"
	^maximumNodes
]

{ #category : #accessing }
GtPhlowExportLimits >> maximumNodes: anInteger [
	maximumNodes := anInteger
]

{ #category : #accessing }
GtPhlowExportLimits >> maximumRows [
	"The rows of a list or table, and the roots of a tree"
	^maximumRows
]

{ #category : #accessing }
GtPhlowExportLimits >> maximumRows: anInteger [
	maximumRows := anInteger
]

{ #category : #accessing }
GtPhlowExportLimits >> maximumTextSize [
	"The characters of a text"
	^maximumTextSize
]

{ #category : #accessing }
GtPhlowExportLimits >> maximumTextSize: anInteger [
	maximumTextSize := anInteger
]
