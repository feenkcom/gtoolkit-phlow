Class {
	#name : #GtFilterTextViewModelInputFilterChanged,
	#superclass : #GtFilterViewModelAnnouncement,
	#instVars : [
		'inputFilter'
	],
	#category : #'GToolkit-Phlow-Filters-Events'
}

{ #category : #accessing }
GtFilterTextViewModelInputFilterChanged >> inputFilter [
	^ inputFilter
]

{ #category : #accessing }
GtFilterTextViewModelInputFilterChanged >> inputFilter: anObject [
	inputFilter := anObject
]
