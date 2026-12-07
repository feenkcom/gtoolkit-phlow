Class {
	#name : #BaselineOfGToolkitPhlowFilter,
	#superclass : #BaselineOf,
	#category : #BaselineOfGToolkitPhlowFilter
}

{ #category : #accessing }
BaselineOfGToolkitPhlowFilter >> baseline: spec [
	<baseline>
	spec
		for: #common
		do: [ spec
				baseline: 'Brick'
				with: [ spec repository: 'github://feenkcom/Brick:main/src' ].
			spec package: 'GToolkit-Phlow-Filters' with: [ spec requires: #('Brick') ] ]
]
