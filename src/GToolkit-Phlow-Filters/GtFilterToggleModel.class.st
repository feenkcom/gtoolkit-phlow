Class {
	#name : #GtFilterToggleModel,
	#superclass : #GtFilterSelectableItemModel,
	#category : #'GToolkit-Phlow-Filters-Models'
}

{ #category : #accessing }
GtFilterToggleModel >> filterViewModelClass [
	<return: #'GtFilterViewModel class'>
	^ GtFilterToggleViewModel
]
