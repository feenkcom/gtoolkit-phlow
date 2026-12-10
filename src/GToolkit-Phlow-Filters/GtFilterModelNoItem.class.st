Class {
	#name : #GtFilterModelNoItem,
	#superclass : #GtFilterModelItem,
	#classInstVars : [
		'uniqueInstance'
	],
	#category : #'GToolkit-Phlow-Filters-Models'
}

{ #category : #cleanup }
GtFilterModelNoItem class >> cleanUp [
	uniqueInstance := nil
]

{ #category : #accessing }
GtFilterModelNoItem class >> default [
	^ self uniqueInstance
]

{ #category : #accessing }
GtFilterModelNoItem class >> uniqueInstance [
	^ uniqueInstance ifNil: [ uniqueInstance := self new ]
]

{ #category : #accessing }
GtFilterModelNoItem >> ifSome: aBlock ifNone: aNoneBlock [
	^ aNoneBlock value
]

{ #category : #accessing }
GtFilterModelNoItem >> label [
	^ 'none'
]
