Class {
	#name : #GtPhlowAvailableSameViewErrorSignaler,
	#superclass : #Object,
	#instVars : [
		'priority',
		'creator'
	],
	#category : #'GToolkit-Phlow-Errors'
}

{ #category : #creating }
GtPhlowAvailableSameViewErrorSignaler >> create [
	^ creator ifNotNil: [ :aBlock | aBlock value ]
]

{ #category : #accessing }
GtPhlowAvailableSameViewErrorSignaler >> creator: aBlock [
	creator := aBlock
]

{ #category : #accessing }
GtPhlowAvailableSameViewErrorSignaler >> priority [
	^ priority
]

{ #category : #accessing }
GtPhlowAvailableSameViewErrorSignaler >> priority: aNumber [
	priority := aNumber
]
