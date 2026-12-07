Class {
	#name : #GtFilterModelLabel,
	#superclass : #Object,
	#category : #'GToolkit-Phlow-Filters-Models'
}

{ #category : #accessing }
GtFilterModelLabel >> label [
	<return: #String>
	^ self subclassResponsibility
]

{ #category : #accessing }
GtFilterModelLabel >> labelElementClass [
	^ GtFilterPrefixLabelElement
]
