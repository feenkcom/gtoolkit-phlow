Class {
	#name : #GtPhlowClassResolver,
	#superclass : #Object,
	#category : #'GToolkit-Phlow-Convenience and Utilities'
}

{ #category : #testing }
GtPhlowClassResolver class >> isClass: aSubClass sameOrSubclassOf: aSuperClass [
	<return: #Boolean>
	^ self new isClass: aSubClass sameOrSubclassOf: aSuperClass
]

{ #category : #testing }
GtPhlowClassResolver >> isClass: aSubClass sameOrSubclassOf: aSuperClass [
	<return: #Boolean>
	^ aSubClass = aSuperClass or: [ aSubClass inheritsFrom: aSuperClass ]
]
