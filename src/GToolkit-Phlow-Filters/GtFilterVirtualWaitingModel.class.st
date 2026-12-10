Class {
	#name : #GtFilterVirtualWaitingModel,
	#superclass : #GtFilterModel,
	#classInstVars : [
		'uniqueInstance'
	],
	#category : #'GToolkit-Phlow-Filters-Models'
}

{ #category : #cleanup }
GtFilterVirtualWaitingModel class >> cleanUp [
	uniqueInstance := nil
]

{ #category : #accessing }
GtFilterVirtualWaitingModel class >> default [
	^ self uniqueInstance
]

{ #category : #accessing }
GtFilterVirtualWaitingModel class >> uniqueInstance [
	^ uniqueInstance ifNil: [ uniqueInstance := self new ]
]

{ #category : #testing }
GtFilterVirtualWaitingModel >> isVirtualFilterModel [
	^ true
]

{ #category : #accessing }
GtFilterVirtualWaitingModel >> name [
	^ 'rendering...'
]
