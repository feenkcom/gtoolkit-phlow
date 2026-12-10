"
I describe a provider of {{gtClass:GtPhlowEmbeddedPlayground}}: a priority (lower wins) and a creator block that answers the playground strategy.
"
Class {
	#name : #GtPhlowAvailableEmbeddedPlayground,
	#superclass : #Object,
	#instVars : [
		'priority',
		'creator'
	],
	#category : #'GToolkit-Phlow-Support'
}

{ #category : #creation }
GtPhlowAvailableEmbeddedPlayground >> create [
	^ creator value
]

{ #category : #accessing }
GtPhlowAvailableEmbeddedPlayground >> creator: aBlock [
	creator := aBlock
]

{ #category : #accessing }
GtPhlowAvailableEmbeddedPlayground >> priority [
	^ priority ifNil: [ 100 ]
]

{ #category : #accessing }
GtPhlowAvailableEmbeddedPlayground >> priority: aNumber [
	priority := aNumber
]
