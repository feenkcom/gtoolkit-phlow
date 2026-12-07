Class {
	#name : #GtFilterTextModelInputFilterChanged,
	#superclass : #GtFilterModelAnnouncement,
	#instVars : [
		'inputFilter'
	],
	#category : #'GToolkit-Phlow-Filters-Events'
}

{ #category : #accessing }
GtFilterTextModelInputFilterChanged >> inputFilter [
	^ inputFilter
]

{ #category : #accessing }
GtFilterTextModelInputFilterChanged >> inputFilter: anObject [
	inputFilter := anObject
]
