"
Examples of {{gtClass:GtPhlowEmbeddedPlayground}}.
"
Class {
	#name : #GtPhlowEmbeddedPlaygroundExamples,
	#superclass : #Object,
	#category : #'GToolkit-Phlow-Examples'
}

{ #category : #examples }
GtPhlowEmbeddedPlaygroundExamples >> currentIsNotCached [
	<gtExample>
	<return: #GtPhlowEmbeddedPlayground>
	| aFirst aSecond |
	aFirst := GtPhlowEmbeddedPlayground current.
	aSecond := GtPhlowEmbeddedPlayground current.
	self assert: (aFirst == aSecond) not.
	^ aFirst
]

{ #category : #examples }
GtPhlowEmbeddedPlaygroundExamples >> defaultPlaygroundCreatesHiddenElement [
	<gtExample>
	<return: #BlElement>
	| anElement |
	anElement := GtPhlowEmbeddedPlayground new createElement.
	self assert: anElement visibility equals: BlVisibility gone.
	GtPhlowEmbeddedPlayground new updateElement: anElement forObject: Object new.
	^ anElement
]

{ #category : #examples }
GtPhlowEmbeddedPlaygroundExamples >> failingProviderIsSkipped [
	<gtExample>
	<return: #GtPhlowEmbeddedPlayground>
	| aSecond aPlayground |
	aSecond := GtPhlowEmbeddedPlayground new.
	aPlayground := GtPhlowEmbeddedPlayground
			pickPlaygroundFrom: {GtPhlowAvailableEmbeddedPlayground new
						priority: 1;
						creator: [ self error: 'broken' ].
					GtPhlowAvailableEmbeddedPlayground new
						priority: 2;
						creator: [ aSecond ]}.
	self assert: aPlayground == aSecond.
	^ aPlayground
]

{ #category : #examples }
GtPhlowEmbeddedPlaygroundExamples >> lowestPriorityProviderWins [
	<gtExample>
	<return: #GtPhlowEmbeddedPlayground>
	| aLow aHigh aPlayground |
	aLow := GtPhlowEmbeddedPlayground new.
	aHigh := GtPhlowEmbeddedPlayground new.
	aPlayground := GtPhlowEmbeddedPlayground
			pickPlaygroundFrom: {GtPhlowAvailableEmbeddedPlayground new
						priority: 100;
						creator: [ aLow ].
					GtPhlowAvailableEmbeddedPlayground new
						priority: 10;
						creator: [ aHigh ]}.
	self assert: aPlayground == aHigh.
	^ aPlayground
]

{ #category : #examples }
GtPhlowEmbeddedPlaygroundExamples >> pickWithoutProvidersIsDefault [
	<gtExample>
	<return: #GtPhlowEmbeddedPlayground>
	| aPlayground |
	aPlayground := GtPhlowEmbeddedPlayground pickPlaygroundFrom: #().
	self assert: aPlayground class equals: GtPhlowEmbeddedPlayground.
	^ aPlayground
]
