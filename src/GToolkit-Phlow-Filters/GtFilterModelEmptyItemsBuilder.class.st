Class {
	#name : #GtFilterModelEmptyItemsBuilder,
	#superclass : #GtFilterModelItemsBuilder,
	#classInstVars : [
		'uniqueInstance'
	],
	#category : #'GToolkit-Phlow-Filters-Models'
}

{ #category : #cleanup }
GtFilterModelEmptyItemsBuilder class >> cleanUp [
	uniqueInstance := nil
]

{ #category : #accessing }
GtFilterModelEmptyItemsBuilder class >> default [
	^ self uniqueInstance
]

{ #category : #accessing }
GtFilterModelEmptyItemsBuilder class >> uniqueInstance [
	^ uniqueInstance ifNil: [ uniqueInstance := self new ]
]

{ #category : #'api - instantiation' }
GtFilterModelEmptyItemsBuilder >> create [
	^ Array empty
]

{ #category : #'api - instantiation' }
GtFilterModelEmptyItemsBuilder >> createFuture [
	^ Array empty asAsyncFuture
]

{ #category : #accessing }
GtFilterModelEmptyItemsBuilder >> firstItemDo: aBlock [
	"do nothing"
]

{ #category : #accessing }
GtFilterModelEmptyItemsBuilder >> lastItemDo: aBlock [
	"do nothing"
]
