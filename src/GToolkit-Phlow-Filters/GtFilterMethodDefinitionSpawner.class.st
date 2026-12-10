"
I find and spawn {{gtClass:GtFilterModel}} compiled method definitions.
"
Class {
	#name : #GtFilterMethodDefinitionSpawner,
	#superclass : #Object,
	#instVars : [
		'filterElement'
	],
	#category : #'GToolkit-Phlow-Filters-Support'
}

{ #category : #accessing }
GtFilterMethodDefinitionSpawner >> filterElement [
	^ filterElement
]

{ #category : #accessing }
GtFilterMethodDefinitionSpawner >> filterElement: anElement [
	filterElement := anElement
]

{ #category : #'api - spawning' }
GtFilterMethodDefinitionSpawner >> methodDefinition [
	<return: #CompiledMethod>
	| aSearchFilter |
	filterElement hasFilterViewModel ifFalse: [ ^ nil ].

	aSearchFilter := filterElement filterViewModel filterModel asSearchFilter.
	aSearchFilter ifNil: [ ^ nil ].

	^ aSearchFilter class filterDescriptorMethod
]

{ #category : #'api - spawning' }
GtFilterMethodDefinitionSpawner >> spawn [
	filterElement ifNil: [ ^ self ].

	self methodDefinition
		ifNotNil: [ :aMethod | GtMethodSpawner current spawnMethod: aMethod from: filterElement ]
]
