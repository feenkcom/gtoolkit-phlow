Trait {
	#name : #TGtFilterViewModelParameters,
	#category : #'GToolkit-Phlow-Filters-View Models'
}

{ #category : #accessing }
TGtFilterViewModelParameters >> parameters [
	<return: #Collection of: #GtFilterModelParameter>
	^ self filterModel parameters
]
