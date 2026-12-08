Class {
	#name : #GtFilterViewModelItemsChanged,
	#superclass : #GtFilterViewModelAnnouncement,
	#instVars : [
		'itemsBuilder'
	],
	#category : #'GToolkit-Phlow-Filters-Events'
}

{ #category : #accessing }
GtFilterViewModelItemsChanged >> items [
	^ itemsBuilder create
]

{ #category : #accessing }
GtFilterViewModelItemsChanged >> itemsBuilder [
	^ itemsBuilder
]

{ #category : #accessing }
GtFilterViewModelItemsChanged >> itemsBuilder: aBuilder [
	itemsBuilder := aBuilder
]
