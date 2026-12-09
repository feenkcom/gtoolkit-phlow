"
I spawn a compiled method from a given element. My default behavior inspects the method. Packages that know better tools contribute providers with the gtMethodSpawner pragma (see {{gtMethod:GtMethodSpawner class>>#basicSpawner}}); {{gtMethod:GtMethodSpawner class>>#current}} picks the provider with the lowest priority value on every call, without caching.
"
Class {
	#name : #GtMethodSpawner,
	#superclass : #Object,
	#category : #'GToolkit-Phlow-Filters-Support'
}

{ #category : #private }
GtMethodSpawner class >> availableSpawners [
	| providers |
	providers := (Pragma allNamed: #gtMethodSpawner in: self class)
			collect: [ :pragma | 
				[ pragma methodClass instanceSide perform: pragma methodSelector ]
					on: Error
					do: [ :exception | nil ] ].
	^ providers select: [ :each | each isNotNil ]
]

{ #category : #providers }
GtMethodSpawner class >> basicSpawner [
	<gtMethodSpawner>
	^ GtMethodAvailableSpawner new
		priority: 100;
		creator: [ self new ]
]

{ #category : #accessing }
GtMethodSpawner class >> current [
	^ self pickSpawner
]

{ #category : #views }
GtMethodSpawner class >> gtAvailableSpawnersFor: aView [
	<gtView>
	<gtClassView>
	^ aView columnedList
		title: 'Available spawners';
		priority: 10;
		question: 'Which method spawners are available, and in what priority order?';
		items: [ self availableSpawners sorted: [ :a :b | a priority < b priority ] ];
		actionUpdateButton;
		column: 'Priority' text: #priority;
		column: 'Spawner'
			text: [ :provider | [ provider create ] on: Error do: [ :exception | exception ] ]
			weight: 4;
		contextItemLabel: 'Spawn available spawner'
			action: [ :anElement :aProvider | anElement phlow spawnObject: aProvider ];
		contextItemLabel: 'Spawn spawner'
			action: [ :anElement :aProvider | 
				anElement phlow
					spawnObject: ([ aProvider create ] on: Error do: [ :exception | exception ]) ];
		send: [ :provider | [ provider create ] on: Error do: [ :exception | exception ] ]
]

{ #category : #private }
GtMethodSpawner class >> pickSpawner [
	^ self pickSpawnerFrom: self availableSpawners
]

{ #category : #private }
GtMethodSpawner class >> pickSpawnerFrom: providers [
	(providers sorted: [ :a :b | a priority < b priority ])
		do: [ :provider | 
			| spawner |
			spawner := [ provider create ] on: Error do: [ :exception | nil ].
			(spawner isNotNil and: [ spawner respondsTo: #spawnMethod:from: ])
				ifTrue: [ ^ spawner ] ].
	^ self new
]

{ #category : #spawning }
GtMethodSpawner >> spawnMethod: aCompiledMethod from: anElement [
	anElement phlow spawnObject: aCompiledMethod
]
