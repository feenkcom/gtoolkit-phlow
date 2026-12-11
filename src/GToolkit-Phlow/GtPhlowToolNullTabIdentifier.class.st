Class {
	#name : #GtPhlowToolNullTabIdentifier,
	#superclass : #Object,
	#traits : 'TGtPhlowUniqueInstance',
	#classTraits : 'TGtPhlowUniqueInstance classTrait',
	#instVars : [
		'toolName',
		'toolClassName'
	],
	#category : #'GToolkit-Phlow-Tool - Selection'
}

{ #category : #testing }
GtPhlowToolNullTabIdentifier >> matchesTab: aTabModel [
	<return: #Boolean>
	^ false
]
