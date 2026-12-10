Trait {
	#name : #TGtPhlowTabNameAccessor,
	#instVars : [
		'tabName'
	],
	#category : #'GToolkit-Phlow-Tool - Selection'
}

{ #category : #defaults }
TGtPhlowTabNameAccessor >> defaultTabName [
	^ GtPhlowTabName null
]

{ #category : #initialization }
TGtPhlowTabNameAccessor >> initializeTabName [
	tabName := self defaultTabName.
]

{ #category : #accessing }
TGtPhlowTabNameAccessor >> tabName [
	<return: #GtPhlowTabName>
	^ tabName
]

{ #category : #accessing }
TGtPhlowTabNameAccessor >> tabName: aGtInspectorTabName [
	self 
		assert: [ aGtInspectorTabName isNotNil ]
		description: [ 'Tab name must be non-nil' ].
	tabName := aGtInspectorTabName
]
