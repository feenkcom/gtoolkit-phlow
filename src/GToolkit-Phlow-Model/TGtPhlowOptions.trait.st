"
I provide a lazily created dictionary of options (settings) stored by key. I am a local copy of `TGtOptions`, so that `GToolkit-Phlow` does not depend on `GToolkit-Utility-Basic`. I keep the same API as `TGtOptions`.
"
Trait {
	#name : #TGtPhlowOptions,
	#instVars : [
		'options'
	],
	#category : #'GToolkit-Phlow-Model-Traits'
}

{ #category : #options }
TGtPhlowOptions >> assertOptionDoesNotExist: aKey [
	self
		assert: [ (self hasOptionAt: aKey) not ]
		description: [ String
				streamContents: [ :aStream | 
					aStream
						nextPutAll: 'Key should not exist: ';
						print: aKey ] ]
]

{ #category : #options }
TGtPhlowOptions >> clearOption: aKey [
	"Remove the specified option from the dictionary"

	options
		ifNil: [ KeyNotFound new
				key: aKey;
				signal ].
	options removeKey: aKey
]

{ #category : #options }
TGtPhlowOptions >> clearOption: aKey ifAbsent: absentBlock [
	"Remove the specified option from the dictionary"

	options ifNil: [ ^ absentBlock value ].
	options removeKey: aKey ifAbsent: absentBlock
]

{ #category : #options }
TGtPhlowOptions >> ensureOptions [
	options ifNil: [ options := Dictionary new ]
]

{ #category : #'gt - views' }
TGtPhlowOptions >> gtOptionsFor: aView [
	<gtView>
	self hasOptions ifFalse: [ ^ aView empty ].
	^ aView columnedTree
		title: 'Options';
		items: [ options ifNotNil: [ :v | v associations ] ifNil: [ #() ] ];
		children: [ :each | 
			each value isDictionary
				ifTrue: [ each value associations ]
				ifFalse: [ (each value isArray and: [ each value allSatisfy: #isDictionary ])
						ifTrue: [ each value collectWithIndex: [ :x :i | i -> x ] ]
						ifFalse: [ #() ] ] ];
		column: 'Key'
			stencil: [ :assoc | 
				BrHorizontalPane new
					hMatchParent;
					vFitContent;
					addChild: (BrLabel new
							aptitude: BrGlamorousLabelAptitude;
							hFitContentLimited;
							text: assoc key asRopedText);
					addChild: (BrButton new
							beMiniSize;
							aptitude: BrGlamorousButtonWithIconAptitude;
							visibility: BlVisibility hidden;
							margin: (BlInsets left: 5);
							icon: BrGlamorousVectorIcons remove;
							label: 'Remove ' , assoc key asString;
							action: [ :aButton | 
								self clearOption: assoc key ifAbsent: [  "ignore" ].
								aButton phlow firstParentWithViewContent
									ifNotNil: [ :anElement | anElement phlow update ]
									ifNil: [ aButton phlow fireToolUpdateWish ] ];
							constraintsDo: [ :c | c linear vertical alignCenter ]);
					when: BlMouseEnterEvent
						do: [ :anEvent | (anEvent currentTarget childAt: 2) visibility: BlVisibility visible ];
					when: BlMouseLeaveEvent
						do: [ :anEvent | (anEvent currentTarget childAt: 2) visibility: BlVisibility hidden ] ]
			weight: 0.5;
		column: 'Value' text: [ :assoc | assoc value ];
		send: [ :assoc | assoc value ];
		actionUpdateButton
]

{ #category : #options }
TGtPhlowOptions >> hasOptionAt: aKey [
	<return: #Boolean>
	^ self hasOptions
		and: [ self
				optionAt: aKey
				ifPresent: [ :aValue | true ]
				ifAbsent: [ false ] ]
]

{ #category : #options }
TGtPhlowOptions >> hasOptions [
	<return: #Boolean>
	^ options isNotNil and: [ options isNotEmpty ]
]

{ #category : #options }
TGtPhlowOptions >> optionAt: aKey [
	"Return my option/settings stored under key.
	Signal an error if such key does not exist"

	^ self optionAt: aKey ifAbsent: [ KeyNotFound signalFor: aKey ]
]

{ #category : #options }
TGtPhlowOptions >> optionAt: aKey ifAbsent: anAbsentBlock [
	"Return my option/settings stored under key.
	Execute block if I have no such option/setting."

	self hasOptions ifFalse: [ ^ anAbsentBlock value ].
	^ options at: aKey ifAbsent: anAbsentBlock
]

{ #category : #options }
TGtPhlowOptions >> optionAt: aKey ifAbsentPut: anAbsentBlock [
	"Return my option/settings stored under key.
	If I have no such option/setting, store the result of evaluating block as new value and return it."

	self ensureOptions.
	^ options at: aKey ifAbsentPut: anAbsentBlock
]

{ #category : #options }
TGtPhlowOptions >> optionAt: aKey ifPresent: aPresentBlock ifAbsent: anAbsentBlock [
	"Return my option/settings stored under key.
	Execute block if I have no such option/setting."

	self hasOptions ifFalse: [ ^ anAbsentBlock value ].
	^ options
		at: aKey
		ifPresent: aPresentBlock
		ifAbsent: anAbsentBlock
]

{ #category : #options }
TGtPhlowOptions >> optionAt: aKey ifPresent: aPresentBlock ifAbsentPut: anAbsentBlock [
	"Return my option/settings stored under key.
	If I have no such option/setting, store the result of evaluating block as new value and return it."

	self ensureOptions.
	^ options
		at: aKey
		ifPresent: aPresentBlock
		ifAbsentPut: anAbsentBlock
]

{ #category : #options }
TGtPhlowOptions >> optionAt: aKey put: aValue [
	"Set my option/setting identified by key to be value."

	self ensureOptions.
	options at: aKey put: aValue
]

{ #category : #options }
TGtPhlowOptions >> optionsDo: aBlock [
	"Iterate all options."

	options ifNotNil: [ options keysAndValuesDo: aBlock ]
]
