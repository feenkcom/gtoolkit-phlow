"
I describe a {{gtClass:GtMethodSpawner}} provider: a priority and a creator block. Providers are returned by methods annotated with the gtMethodSpawner pragma, which lets higher-level packages contribute spawners without {{gtClass:GtMethodSpawner}} depending on them.
"
Class {
	#name : #GtMethodAvailableSpawner,
	#superclass : #Object,
	#instVars : [
		'priority',
		'creator'
	],
	#category : #'GToolkit-Phlow-Filters-Support'
}

{ #category : #creation }
GtMethodAvailableSpawner >> create [
	^ creator value
]

{ #category : #accessing }
GtMethodAvailableSpawner >> creator: aBlock [
	creator := aBlock
]

{ #category : #accessing }
GtMethodAvailableSpawner >> priority [
	^ priority ifNil: [ 100 ]
]

{ #category : #accessing }
GtMethodAvailableSpawner >> priority: aNumber [
	priority := aNumber
]
