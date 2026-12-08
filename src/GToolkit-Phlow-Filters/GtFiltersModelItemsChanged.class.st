Class {
	#name : #GtFiltersModelItemsChanged,
	#superclass : #GtFiltersModelAnnouncement,
	#instVars : [
		'items'
	],
	#category : #'GToolkit-Phlow-Filters-Events'
}

{ #category : #accessing }
GtFiltersModelItemsChanged >> items [
	^ items
]

{ #category : #accessing }
GtFiltersModelItemsChanged >> items: anObject [
	items := anObject
]
