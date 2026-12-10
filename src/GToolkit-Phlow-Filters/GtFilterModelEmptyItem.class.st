"
I am a {{gtClass:GtFilterModelItem}}. 
I am used to indicate that there are no items in a list.
"
Class {
	#name : #GtFilterModelEmptyItem,
	#superclass : #GtFilterModelItem,
	#classInstVars : [
		'uniqueInstance'
	],
	#category : #'GToolkit-Phlow-Filters-Models'
}

{ #category : #cleanup }
GtFilterModelEmptyItem class >> cleanUp [
	uniqueInstance := nil
]

{ #category : #accessing }
GtFilterModelEmptyItem class >> default [
	^ self uniqueInstance
]

{ #category : #accessing }
GtFilterModelEmptyItem class >> uniqueInstance [
	^ uniqueInstance ifNil: [ uniqueInstance := self new ]
]

{ #category : #accessing }
GtFilterModelEmptyItem >> ifSome: aBlock ifNone: aNoneBlock [
	^ aNoneBlock value
]

{ #category : #testing }
GtFilterModelEmptyItem >> isVirtualFilterModelItem [
	^ true
]

{ #category : #accessing }
GtFilterModelEmptyItem >> label [
	^ 'empty list'
]
