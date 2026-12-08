Class {
	#name : #BaselineOfGToolkitPhlowDiff,
	#superclass : #BaselineOf,
	#category : #BaselineOfGToolkitPhlowDiff
}

{ #category : #accessing }
BaselineOfGToolkitPhlowDiff >> baseline: spec [
	<baseline>
	spec
		for: #common
		do: [ spec
				baseline: 'Brick'
				with: [ spec repository: 'github://feenkcom/Brick:main/src' ].
			spec package: 'GToolkit-Phlow-Diff' with: [ spec requires: #('Brick') ] ]
]
