Class {
	#name : #GtFilterVirtualEmptyModel,
	#superclass : #GtFilterModel,
	#classInstVars : [
		'uniqueInstance'
	],
	#category : #'GToolkit-Phlow-Filters-Models'
}

{ #category : #cleanup }
GtFilterVirtualEmptyModel class >> cleanUp [
	uniqueInstance := nil
]

{ #category : #accessing }
GtFilterVirtualEmptyModel class >> default [
	^ self uniqueInstance
]

{ #category : #accessing }
GtFilterVirtualEmptyModel class >> uniqueInstance [
	^ uniqueInstance ifNil: [ uniqueInstance := self new ]
]

{ #category : #testing }
GtFilterVirtualEmptyModel >> isVirtualFilterModel [
	^ true
]

{ #category : #accessing }
GtFilterVirtualEmptyModel >> name [
	^ 'empty'
]
