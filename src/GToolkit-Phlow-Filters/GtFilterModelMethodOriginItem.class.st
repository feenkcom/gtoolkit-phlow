Class {
	#name : #GtFilterModelMethodOriginItem,
	#superclass : #GtFilterModelItem,
	#classInstVars : [
		'uniqueInstance'
	],
	#category : #'GToolkit-Phlow-Filters-Models'
}

{ #category : #cleanup }
GtFilterModelMethodOriginItem class >> cleanUp [
	uniqueInstance := nil
]

{ #category : #accessing }
GtFilterModelMethodOriginItem class >> default [
	^ self uniqueInstance
]

{ #category : #accessing }
GtFilterModelMethodOriginItem class >> uniqueInstance [
	^ uniqueInstance ifNil: [ uniqueInstance := self new ]
]

{ #category : #testing }
GtFilterModelMethodOriginItem >> isTraitOrigin [
	^ false
]
