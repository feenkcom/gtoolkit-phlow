Class {
	#name : #GtDiffSplitCollection,
	#superclass : #Object,
	#instVars : [
		'splits'
	],
	#category : #'GToolkit-Phlow-Diff-Algorithm'
}

{ #category : #adding }
GtDiffSplitCollection >> addSplit: aGtDiffSplit [
	splits add: aGtDiffSplit
]

{ #category : #accessing }
GtDiffSplitCollection >> at: anInteger [
	^ splits at: anInteger
]

{ #category : #accessing }
GtDiffSplitCollection >> gtLiveFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Splits';
		items: [ self splits ];
		column: 'Range'
			text: [ :each | each range ]
			width: 100;
		column: 'Value' text: [ :each | each object ]
]

{ #category : #initialization }
GtDiffSplitCollection >> initialize [
	super initialize.
	splits := OrderedCollection new
]

{ #category : #accessing }
GtDiffSplitCollection >> projectOnto: aFragment startingAt: anIndex [
	| projected lastIndex offset |
	projected := self class new.
	lastIndex := anIndex + aFragment size - 1.
	offset := anIndex - 1.
	splits
		do: [ :each | 
			| start stop |
			start := (each startIndex max: anIndex) - offset.
			stop := (each stopIndex min: lastIndex) - offset.
			start <= stop
				ifTrue: [ projected
						addSplit: ((each isKindOf: GtSingleObjectDiffSplit)
								ifTrue: [ each class on: aFragment at: start ]
								ifFalse: [ each class
										on: aFragment
										from: start
										to: stop ]) ] ].
	^ projected
]

{ #category : #accessing }
GtDiffSplitCollection >> size [
	^ splits size
]

{ #category : #accessing }
GtDiffSplitCollection >> splits [
	^ splits
]

{ #category : #accessing }
GtDiffSplitCollection >> splits: aCollection [
	splits := aCollection
]
