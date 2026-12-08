Class {
	#name : #GtFiltersModelItemRemoved,
	#superclass : #GtFiltersModelAnnouncement,
	#instVars : [
		'item'
	],
	#category : #'GToolkit-Phlow-Filters-Events'
}

{ #category : #accessing }
GtFiltersModelItemRemoved >> item [
	^ item
]

{ #category : #accessing }
GtFiltersModelItemRemoved >> item: anObject [
	item := anObject
]
