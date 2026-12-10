Class {
	#name : #GtPhlowListingViewMultipleSelection,
	#superclass : #GtPhlowListingViewSelection,
	#instVars : [
		'selectionItems'
	],
	#category : #'GToolkit-Phlow-Support - Selection'
}

{ #category : #testing }
GtPhlowListingViewMultipleSelection >> isMultipleSelection [
	^ true
]

{ #category : #accessing }
GtPhlowListingViewMultipleSelection >> selectionItems [
	^ selectionItems ifNil: [ selectionItems := #() ]
]

{ #category : #accessing }
GtPhlowListingViewMultipleSelection >> selectionItems: aCollectionOfSelectionItems [
	selectionItems := aCollectionOfSelectionItems
]

{ #category : #accessing }
GtPhlowListingViewMultipleSelection >> size [
	^ selectionItems 
			ifNil: [0] 
			ifNotNil: [ :aCollection | aCollection size ]	
]
