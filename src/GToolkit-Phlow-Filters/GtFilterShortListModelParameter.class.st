Class {
	#name : #GtFilterShortListModelParameter,
	#superclass : #GtFilterSelectableItemModelParameter,
	#traits : 'TGtWithItemsSelector',
	#classTraits : 'TGtWithItemsSelector classTrait',
	#category : #'GToolkit-Phlow-Filters-Models'
}

{ #category : #accessing }
GtFilterShortListModelParameter >> filterViewModelClass [
	^ GtFilterShortListViewModel
]
