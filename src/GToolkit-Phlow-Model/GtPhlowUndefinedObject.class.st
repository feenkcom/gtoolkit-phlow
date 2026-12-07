"
I am a basic value holder, identifying that a value does not exist.
Users can use {{gtMethod:GtCoderUndefinedObject>>#ifDefined:ifNone:}} to distinguish between defined and undefined values.

"
Class {
	#name : #GtPhlowUndefinedObject,
	#superclass : #Object,
	#classTraits : 'TGtPhlowObject classTrait',
	#classInstVars : [
		'uniqueInstance'
	],
	#category : #'GToolkit-Phlow-Model-Object Holder'
}

{ #category : #cleanup }
GtPhlowUndefinedObject class >> cleanUniqueInstance [
	uniqueInstance := nil
]

{ #category : #cleanup }
GtPhlowUndefinedObject class >> cleanUp: agresive [
	agresive ifTrue: [ self cleanUniqueInstance ]
]

{ #category : #accessing }
GtPhlowUndefinedObject class >> default [
	^ self uniqueInstance
]

{ #category : #'gt - extensions' }
GtPhlowUndefinedObject class >> gtInstanceButtonFor: anAction [
	<gtClassAction>
	^ anAction button
		tooltip: 'Inspect unique instance';
		priority: 10;
		icon: BrGlamorousVectorIcons playinspect;
		action: [ :aButton | aButton phlow spawnObject: self uniqueInstance]
]

{ #category : #testing }
GtPhlowUndefinedObject class >> hasUniqueInstance [

	^ uniqueInstance isNotNil
]

{ #category : #accessing }
GtPhlowUndefinedObject class >> uniqueInstance [
	^ uniqueInstance ifNil: [ uniqueInstance := self new ]
]

{ #category : #printing }
GtPhlowUndefinedObject >> gtDisplayOn: aStream [
	aStream nextPutAll: 'Missing object'
]

{ #category : #'api - accessing' }
GtPhlowUndefinedObject >> ifDefined: definedBlock ifNone: noneBlock [
	^ noneBlock value
]

{ #category : #printing }
GtPhlowUndefinedObject >> printOn: aStream [
	super printOn: aStream.
	aStream
		nextPut: $(;
		nextPutAll: 'Missing object';
		nextPut: $)
]
