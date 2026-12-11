"
I provide a lazily created unique instance on the class side of my users. I am a local copy of `TGtUniqueInstance`, so that Phlow packages do not depend on `GToolkit-Utility-Basic`. Unlike `TGtUniqueInstance`, I do not provide the `gtInstanceButtonFor:` class action, because `GToolkit-Phlow-Model` must not depend on Brick.
"
Trait {
	#name : #TGtPhlowUniqueInstance,
	#classInstVars : [
		'uniqueInstance'
	],
	#category : #'GToolkit-Phlow-Model-Traits'
}

{ #category : #cleanup }
TGtPhlowUniqueInstance classSide >> cleanUniqueInstance [
	uniqueInstance
		ifNotNil: [ :anInstance | self onRemoveUniqueInstance: anInstance ].
	uniqueInstance := nil
]

{ #category : #cleanup }
TGtPhlowUniqueInstance classSide >> cleanUp [
	self cleanUniqueInstance
]

{ #category : #accessing }
TGtPhlowUniqueInstance classSide >> default [
	^ self uniqueInstance
]

{ #category : #testing }
TGtPhlowUniqueInstance classSide >> hasUniqueInstance [
	^ uniqueInstance isNotNil
]

{ #category : #accessing }
TGtPhlowUniqueInstance classSide >> instance [
	<gtExample>
	^ self uniqueInstance
]

{ #category : #cleanup }
TGtPhlowUniqueInstance classSide >> onRemoveUniqueInstance: anInstance [
	"Classes may perform some activities on a singleton that is about to be released"

	
]

{ #category : #accessing }
TGtPhlowUniqueInstance classSide >> uniqueInstance [
	^ uniqueInstance ifNil: [ uniqueInstance := self new ]
]
