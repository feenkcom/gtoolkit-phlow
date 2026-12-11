Class {
	#name : #GtPhlowToolNullSelectionState,
	#superclass : #Object,
	#traits : 'TGtPhlowUniqueInstance',
	#classTraits : 'TGtPhlowUniqueInstance classTrait',
	#classInstVars : [
		'uniqueInstance'
	],
	#category : #'GToolkit-Phlow-Tool - Selection'
}

{ #category : #accessing }
GtPhlowToolNullSelectionState >> appliesToTool: aPhlowTool [
	^ false
]
