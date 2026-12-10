Class {
	#name : #BaselineOfGToolkitPhlowExtensions,
	#superclass : #BaselineOf,
	#category : #BaselineOfGToolkitPhlowExtensions
}

{ #category : #baseline }
BaselineOfGToolkitPhlowExtensions >> baseline: spec [
	<baseline>
	spec for: #'common' do: [
		spec
			baseline: 'GToolkitPhlow' with: [
				spec repository: 'github://feenkcom/gtoolkit-phlow:v0.9.257/src' ].
		spec
			baseline: 'GToolkitExamplesEngine' with: [
				spec repository: 'github://feenkcom/gtoolkit-examples:v0.8.160/src' ].

		spec package: 'GToolkit-Phlow-Extensions' with: [
			spec requires: #(#GToolkitPhlow #GToolkitExamplesEngine) ].
	]
]
