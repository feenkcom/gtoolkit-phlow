Class {
	#name : #GtFilterModelMethodDefinitionItem,
	#superclass : #GtFilterModelItem,
	#classInstVars : [
		'uniqueInstance'
	],
	#category : #'GToolkit-Phlow-Filters-Models'
}

{ #category : #cleanup }
GtFilterModelMethodDefinitionItem class >> cleanUp [
	uniqueInstance := nil
]

{ #category : #accessing }
GtFilterModelMethodDefinitionItem class >> default [
	^ self uniqueInstance
]

{ #category : #accessing }
GtFilterModelMethodDefinitionItem class >> uniqueInstance [
	^ uniqueInstance ifNil: [ uniqueInstance := self new ]
]

{ #category : #testing }
GtFilterModelMethodDefinitionItem >> isSubclassResponsibilityMethod [
	^ false
]
