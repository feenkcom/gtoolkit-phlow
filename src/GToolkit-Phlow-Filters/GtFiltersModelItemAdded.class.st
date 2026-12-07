Class {
	#name : #GtFiltersModelItemAdded,
	#superclass : #GtFiltersModelAnnouncement,
	#instVars : [
		'item'
	],
	#category : #'GToolkit-Phlow-Filters-Events'
}

{ #category : #accessing }
GtFiltersModelItemAdded >> item [
	^ item
]

{ #category : #accessing }
GtFiltersModelItemAdded >> item: anObject [
	item := anObject
]
