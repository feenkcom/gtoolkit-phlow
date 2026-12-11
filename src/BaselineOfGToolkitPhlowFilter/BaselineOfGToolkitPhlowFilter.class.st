Class {
	#name : #BaselineOfGToolkitPhlowFilter,
	#superclass : #BaselineOf,
	#category : #BaselineOfGToolkitPhlowFilter
}

{ #category : #baseline }
BaselineOfGToolkitPhlowFilter >> baseline: spec [
	<baseline>
	spec for: #'common' do: [
		spec
			baseline: 'Brick' with: [
				spec repository: 'github://feenkcom/Brick:v0.9.217/src' ].
		spec
			baseline: 'GToolkitCompleter' with: [
				spec repository: 'github://feenkcom/gtoolkit-completer:v0.9.220/src' ].

		spec package: 'GToolkit-Phlow-Filters' with: [
			spec requires: #(#Brick #GToolkitCompleter) ].
	]
]
