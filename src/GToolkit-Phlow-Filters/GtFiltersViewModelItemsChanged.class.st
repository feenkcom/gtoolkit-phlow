Class {
	#name : #GtFiltersViewModelItemsChanged,
	#superclass : #GtFiltersViewModelAnnouncement,
	#instVars : [
		'items'
	],
	#category : #'GToolkit-Phlow-Filters-Events'
}

{ #category : #accessing }
GtFiltersViewModelItemsChanged >> items [
	^ items
]

{ #category : #accessing }
GtFiltersViewModelItemsChanged >> items: anObject [
	items := anObject
]
