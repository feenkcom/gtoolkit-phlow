Class {
	#name : #GtPhlowToolSelectionStateNotAppliedResponse,
	#superclass : #GtPhlowToolSelectionStateResponse,
	#traits : 'TGtPhlowUniqueInstance',
	#classTraits : 'TGtPhlowUniqueInstance classTrait',
	#category : #'GToolkit-Phlow-Tool - Selection'
}

{ #category : #'as yet unclassified' }
GtPhlowToolSelectionStateNotAppliedResponse >> ifApplied: anAppliedBlock ifNotApplied: aNotAppliedBlock [
	^ aNotAppliedBlock value
]
