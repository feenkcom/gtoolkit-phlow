Class {
	#name : #GtPhlowTreeNodeNoExpander,
	#superclass : #GtPhlowTreeNodeExpander,
	#traits : 'TGtPhlowUniqueInstance',
	#classTraits : 'TGtPhlowUniqueInstance classTrait',
	#category : #'GToolkit-Phlow-Support - Tree Expansion'
}

{ #category : #'api - actions' }
GtPhlowTreeNodeNoExpander >> expandTree: aBrTree [
	"Do nothing. Nodes are collapsed by default."
]

{ #category : #testing }
GtPhlowTreeNodeNoExpander >> isNullExpander [
	^ true
]
