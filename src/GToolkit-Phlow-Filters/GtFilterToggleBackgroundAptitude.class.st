Class {
	#name : #GtFilterToggleBackgroundAptitude,
	#superclass : #BrToggleAptitude,
	#category : #'GToolkit-Phlow-Filters-Support'
}

{ #category : #initialization }
GtFilterToggleBackgroundAptitude >> initialize [
	super initialize.
	self
		activated: [ :aStyle | 
			aStyle background: self theme button defaultBorderColor lighter.
			aStyle
				border: (BlBorder paint: Color white width: 1) ]
]
