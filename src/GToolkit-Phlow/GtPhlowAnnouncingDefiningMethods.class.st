Class {
	#name : #GtPhlowAnnouncingDefiningMethods,
	#superclass : #GtPhlowDefiningMethods,
	#instVars : [
		'announcer'
	],
	#category : #'GToolkit-Phlow-Collectors'
}

{ #category : #announcer }
GtPhlowAnnouncingDefiningMethods >> announce: anAnnouncement [
	^ self announcer announce: anAnnouncement
]

{ #category : #announcer }
GtPhlowAnnouncingDefiningMethods >> announcer [
	<return: #Announcer>
	^ announcer
]

{ #category : #'announcement handling' }
GtPhlowAnnouncingDefiningMethods >> handleMethodModified: aMethodModified [ 
	(self methods anySatisfy: [ :eachMethod | 
		eachMethod isDefined not or: [ 
			aMethodModified affectsMethod: eachMethod compiledMethod ]]) ifFalse: [ ^ self ].
	self notifyDefinitionUpdated
]

{ #category : #announcer }
GtPhlowAnnouncingDefiningMethods >> hasSubscriber: anObject [
	^ self announcer hasSubscriber: anObject
]

{ #category : #initialization }
GtPhlowAnnouncingDefiningMethods >> initialize [
	super initialize.
	announcer := Announcer new.
]

{ #category : #accessing }
GtPhlowAnnouncingDefiningMethods >> methods: anObject [
	super methods: anObject.
	self subscribeToSystem.
]

{ #category : #notifying }
GtPhlowAnnouncingDefiningMethods >> notifyDefinitionUpdated [
	self announce: GtPhlowDefinitionUpdated
]

{ #category : #initialization }
GtPhlowAnnouncingDefiningMethods >> subscribeToSystem [
	SystemAnnouncer uniqueInstance weak
		when: MethodModified
		send: #handleMethodModified:
		to: self
]

{ #category : #announcer }
GtPhlowAnnouncingDefiningMethods >> unsubscribe: anObject [
	^ self announcer unsubscribe: anObject
]

{ #category : #announcer }
GtPhlowAnnouncingDefiningMethods >> weak [
	^ self announcer weak
]

{ #category : #announcer }
GtPhlowAnnouncingDefiningMethods >> when: anAnnouncementClass do: aValuable [
	^ self
		when: anAnnouncementClass
		do: aValuable
		for: self
]

{ #category : #announcer }
GtPhlowAnnouncingDefiningMethods >> when: anAnnouncementClass do: aValuable for: aSubscriber [
	^ self announcer
		when: anAnnouncementClass
		do: aValuable
		for: aSubscriber
]

{ #category : #announcer }
GtPhlowAnnouncingDefiningMethods >> when: anAnnouncementClass send: aSelector to: anObject [
	^ self announcer
		when: anAnnouncementClass
		send: aSelector
		to: anObject
]
