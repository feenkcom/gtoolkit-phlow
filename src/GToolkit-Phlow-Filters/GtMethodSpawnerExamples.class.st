"
I exemplify {{gtClass:GtMethodSpawner}}.
"
Class {
	#name : #GtMethodSpawnerExamples,
	#superclass : #Object,
	#category : #'GToolkit-Phlow-Filters-Examples'
}

{ #category : #examples }
GtMethodSpawnerExamples >> currentIsNotCached [
	<gtExample>
	<return: #GtMethodSpawner>
	| aSpawner |
	aSpawner := GtMethodSpawner current.
	self assert: aSpawner isNotNil.
	self assert: (aSpawner == GtMethodSpawner current) not.
	^ aSpawner
]

{ #category : #examples }
GtMethodSpawnerExamples >> currentWithoutProviders [
	<gtExample>
	<return: #GtMethodSpawner>
	| aSpawner |
	aSpawner := GtMethodSpawner pickSpawnerFrom: #().
	self assert: aSpawner class equals: GtMethodSpawner.
	^ aSpawner
]

{ #category : #examples }
GtMethodSpawnerExamples >> failingProviderIsSkipped [
	<gtExample>
	<return: #GtMethodSpawner>
	| aProviders aSpawner |
	aProviders := {GtMethodAvailableSpawner new
				priority: 1;
				creator: [ self error: 'broken' ].
			GtMethodAvailableSpawner new
				priority: 2;
				creator: [ GtMethodSpawner new ]}.
	aSpawner := GtMethodSpawner pickSpawnerFrom: aProviders.
	self assert: aSpawner class equals: GtMethodSpawner.
	^ aSpawner
]

{ #category : #examples }
GtMethodSpawnerExamples >> lowestPriorityProviderWins [
	<gtExample>
	<return: #GtMethodSpawner>
	| aLow aHigh aSpawner |
	aLow := GtMethodSpawner new.
	aHigh := GtMethodSpawner new.
	aSpawner := GtMethodSpawner
			pickSpawnerFrom: {GtMethodAvailableSpawner new
						priority: 100;
						creator: [ aLow ].
					GtMethodAvailableSpawner new
						priority: 10;
						creator: [ aHigh ]}.
	self assert: aSpawner == aHigh.
	^ aSpawner
]
