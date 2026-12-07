Class {
	#name : #BaselineOfGToolkitPhlowExtensions,
	#superclass : #BaselineOf,
	#category : #BaselineOfGToolkitPhlowExtensions
}

{ #category : #accessing }
BaselineOfGToolkitPhlowExtensions >> baseline: spec [
	<baseline>
	spec
		for: #common
		do: [ spec
				baseline: 'GToolkitPhlow'
					with: [ spec repository: 'github://feenkcom/gtoolkit-phlow:main/src' ];
				baseline: 'GToolkitExamplesEngine'
					with: [ spec repository: 'github://feenkcom/gtoolkit-examples:main/src' ].
			spec
				package: 'GToolkit-Phlow-Extensions'
				with: [ spec requires: #('GToolkitPhlow' 'GToolkitExamplesEngine') ] ]
]
