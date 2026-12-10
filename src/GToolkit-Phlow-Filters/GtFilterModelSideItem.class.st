Class {
	#name : #GtFilterModelSideItem,
	#superclass : #GtFilterModelItem,
	#classInstVars : [
		'uniqueInstance'
	],
	#category : #'GToolkit-Phlow-Filters-Models'
}

{ #category : #cleanup }
GtFilterModelSideItem class >> cleanUp [
	uniqueInstance := nil
]

{ #category : #accessing }
GtFilterModelSideItem class >> default [
	^ self uniqueInstance
]

{ #category : #accessing }
GtFilterModelSideItem class >> uniqueInstance [
	^ uniqueInstance ifNil: [ uniqueInstance := self new ]
]

{ #category : #testing }
GtFilterModelSideItem >> isInstanceSideMethod [
	^ false
]
