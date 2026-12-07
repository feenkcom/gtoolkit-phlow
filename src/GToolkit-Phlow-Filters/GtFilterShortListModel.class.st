Class {
	#name : #GtFilterShortListModel,
	#superclass : #GtFilterSelectableItemModel,
	#traits : 'TGtWithItemsSelector',
	#classTraits : 'TGtWithItemsSelector classTrait',
	#category : #'GToolkit-Phlow-Filters-Models'
}

{ #category : #accessing }
GtFilterShortListModel >> filterViewModelClass [
	^ GtFilterShortListViewModel
]
