"
I listen to system changes.
I udpate a {{gtClass:GtPhlowLabelledView}} and a corresponding {{gtClass:BlElement}} label on class definition changes.
See {{gtClass:GtPhlowUpdateLabelledViewTitle}} for more details.


"
Class {
	#name : #GtPhlowUpdateLabeledOnClassAndSuperClassChange,
	#superclass : #GtPhlowSystemChangeUpdateDefinition,
	#traits : 'TGtPhlowObservedClassAccessors',
	#classTraits : 'TGtPhlowObservedClassAccessors classTrait',
	#category : #'GToolkit-Phlow-Updating'
}

{ #category : #testing }
GtPhlowUpdateLabeledOnClassAndSuperClassChange class >> isDeprecated [
	"Replaced GtPhlowUpdateLabelledViewTitleOnClassChange"

	^ true
]

{ #category : #'announcement handling' }
GtPhlowUpdateLabeledOnClassAndSuperClassChange >> handleAnnouncement: anAnnouncement [
	self hasContexts ifFalse: [ ^ self ].
	(GtPhlowClassResolver 
		isClass: self observedClass
		sameOrSubclassOf: anAnnouncement classAffected) ifFalse: [ ^ self ].
	self updatePhlowViews
]

{ #category : #subscriptions }
GtPhlowUpdateLabeledOnClassAndSuperClassChange >> subscribeToSystemOn: aGtPhlowElementContext [
	self
		subscribeAnnouncement: MethodAnnouncement, ClassAnnouncement
		send: #handleAnnouncement:
		subscriber: self
]

{ #category : #updating }
GtPhlowUpdateLabeledOnClassAndSuperClassChange >> updatePhlowView: aGtPhlowElementContext [

	self scheduleTask: [ 
		(GtPhlowUpdateLabelledViewTitle new elementContext:
			 aGtPhlowElementContext) execute ] asAsyncFuture
]

{ #category : #updating }
GtPhlowUpdateLabeledOnClassAndSuperClassChange >> updatePhlowViews [
	self contexts do: [ :eachContext | 
		eachContext hasBuildContext ifTrue: [ 
			self updatePhlowView: eachContext ] ].
]
