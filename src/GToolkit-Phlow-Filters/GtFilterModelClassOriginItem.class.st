Class {
	#name : #GtFilterModelClassOriginItem,
	#superclass : #GtFilterModelMethodOriginItem,
	#category : #'GToolkit-Phlow-Filters-Models'
}

{ #category : #accessing }
GtFilterModelClassOriginItem >> icon [
	^ self iconNamed: #class
]

{ #category : #accessing }
GtFilterModelClassOriginItem >> label [
	^ 'non-trait'
]
