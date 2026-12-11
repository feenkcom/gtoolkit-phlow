Class {
	#name : #GtPhlowChangeLackOfInterestCondition,
	#superclass : #GtPhlowChangeInterestCondition,
	#traits : 'TGtPhlowUniqueInstance',
	#classTraits : 'TGtPhlowUniqueInstance classTrait',
	#category : #'GToolkit-Phlow-Updating New'
}

{ #category : #'api - testing' }
GtPhlowChangeLackOfInterestCondition >> isInterestingClass: anAffectedClass [
	<return: #Boolean>
	^ false
]

{ #category : #'api - testing' }
GtPhlowChangeLackOfInterestCondition >> isInterestingClass: anAffectedClass andMethod: anAffectedMethod [
	<return: #Boolean>
	^ false
]
