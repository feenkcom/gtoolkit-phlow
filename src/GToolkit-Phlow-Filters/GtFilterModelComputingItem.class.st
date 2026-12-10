Class {
	#name : #GtFilterModelComputingItem,
	#superclass : #GtFilterModelItem,
	#classInstVars : [
		'uniqueInstance'
	],
	#category : #'GToolkit-Phlow-Filters-Models'
}

{ #category : #cleanup }
GtFilterModelComputingItem class >> cleanUp [
	uniqueInstance := nil
]

{ #category : #accessing }
GtFilterModelComputingItem class >> default [
	^ self uniqueInstance
]

{ #category : #accessing }
GtFilterModelComputingItem class >> uniqueInstance [
	^ uniqueInstance ifNil: [ uniqueInstance := self new ]
]

{ #category : #accessing }
GtFilterModelComputingItem >> ifSome: aBlock ifNone: aNoneBlock [
	^ aNoneBlock value
]

{ #category : #testing }
GtFilterModelComputingItem >> isVirtualFilterModelItem [
	^ true
]

{ #category : #accessing }
GtFilterModelComputingItem >> label [
	^ 'computing...'
]
