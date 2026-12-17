Class {
	#name : #BaselineOfGToolkitPhlowExamples,
	#superclass : #BaselineOf,
	#category : #BaselineOfGToolkitPhlowExamples
}

{ #category : #baseline }
BaselineOfGToolkitPhlowExamples >> baseline: spec [
	<baseline>
	spec for: #'common' do: [
		spec
			baseline: 'GToolkitPhlow' with: [
				spec repository: 'github://feenkcom/gtoolkit-phlow:v0.9.271/src' ].
		spec
			baseline: 'GToolkitPhlowExtensions' with: [
				spec repository: 'github://feenkcom/gtoolkit-phlow:v0.9.271/src' ].
		spec
			baseline: 'GToolkitExamplesEngine' with: [
				spec repository: 'github://feenkcom/gtoolkit-examples:v0.8.163/src' ].

		spec package: 'GToolkit-Phlow-Examples' with: [
			spec requires: #(#GToolkitPhlow #GToolkitPhlowExtensions #GToolkitExamplesEngine) ].
	]
]
