Class {
	#name : #BaselineOfGToolkitPhlowDiff,
	#superclass : #BaselineOf,
	#category : #BaselineOfGToolkitPhlowDiff
}

{ #category : #baseline }
BaselineOfGToolkitPhlowDiff >> baseline: spec [
	<baseline>
	spec for: #'common' do: [
		spec
			baseline: 'Brick' with: [
				spec repository: 'github://feenkcom/Brick:v0.9.216/src' ].

		spec package: 'GToolkit-Phlow-Diff' with: [
			spec requires: #(#Brick) ].
	]
]
