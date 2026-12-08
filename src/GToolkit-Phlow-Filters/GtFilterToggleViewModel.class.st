Class {
	#name : #GtFilterToggleViewModel,
	#superclass : #GtFilterSelectableItemViewModel,
	#category : #'GToolkit-Phlow-Filters-View Models'
}

{ #category : #accessing }
GtFilterToggleViewModel >> filterElementClass [
	<return: #'GtFilterSettingsElement class'>
	^ GtFilterToggleSettingsElement
]
