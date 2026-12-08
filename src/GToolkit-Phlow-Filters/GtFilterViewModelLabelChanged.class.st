Class {
	#name : #GtFilterViewModelLabelChanged,
	#superclass : #GtFilterViewModelAnnouncement,
	#instVars : [
		'label'
	],
	#category : #'GToolkit-Phlow-Filters-Events'
}

{ #category : #accessing }
GtFilterViewModelLabelChanged >> label [
	^ label
]

{ #category : #accessing }
GtFilterViewModelLabelChanged >> label: anObject [
	label := anObject
]
