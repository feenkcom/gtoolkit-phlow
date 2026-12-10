Class {
	#name : #GtFilterViewModel,
	#superclass : #Object,
	#traits : 'TGtWithFilterModel',
	#classTraits : 'TGtWithFilterModel classTrait',
	#instVars : [
		'announcer'
	],
	#category : #'GToolkit-Phlow-Filters-View Models'
}

{ #category : #announcer }
GtFilterViewModel >> announce: anAnnouncement [
	^ self announcer announce: anAnnouncement
]

{ #category : #announcer }
GtFilterViewModel >> announcer [
	<return: #Announcer>
	^ announcer ifNil: [ announcer := Announcer new ]
]

{ #category : #converting }
GtFilterViewModel >> asFilterLabeledElement [
	<return: #GtFilterSettingsElement>
	^ self filterLabelElementClass new filterViewModel: self
]

{ #category : #converting }
GtFilterViewModel >> asUserParametersElement [
	<return: #GtFilterSettingsElement>
	^ self filterElementClass new filterViewModel: self
]

{ #category : #converting }
GtFilterViewModel >> asUserSettingsElement [
	<return: #GtFilterSettingsElement>
	^ self filterElementClass new filterViewModel: self
]

{ #category : #accessing }
GtFilterViewModel >> filterElementClass [
	<return: #'GtFilterSettingsElement class'>
	^ self subclassResponsibility
]

{ #category : #accessing }
GtFilterViewModel >> filterLabelElementClass [
	<return: #'GtFilterLabelElement class'>
	^ self hasFilterModel
		ifTrue: [ self filterModel filterLabelElementClass ]
		ifFalse: [ GtFilterPrefixLabelElement ]
]

{ #category : #announcer }
GtFilterViewModel >> hasSubscriber: anObject [
	^ self announcer hasSubscriber: anObject
]

{ #category : #accessing }
GtFilterViewModel >> label [
	<return: #String>
	^ self filterModel label
]

{ #category : #'event handling' }
GtFilterViewModel >> onLabelChanged: anAnnouncement [
	self
		announce: (GtFilterViewModelLabelChanged new
				viewModel: self;
				label: anAnnouncement label)
]

{ #category : #accessing }
GtFilterViewModel >> parameters [
	<return: #Collection of: #GtFilterModelParameter>
	^ #()
]

{ #category : #printing }
GtFilterViewModel >> printOn: aStream [
	super printOn: aStream.

	self hasFilterModel ifFalse: [ ^ self ].
	aStream nextPut: $(.
	self filterModel printDetailsOn: aStream.
	aStream nextPut: $)
]

{ #category : #accessing }
GtFilterViewModel >> selectedValue [
	^ self filterModel selectedValue
]

{ #category : #'api - filter model' }
GtFilterViewModel >> subscribeToFilterModel [
	self filterModel weak
		when: GtFilterModelLabelChanged
		send: #onLabelChanged:
		to: self
]

{ #category : #announcer }
GtFilterViewModel >> unsubscribe: anObject [
	^ self announcer unsubscribe: anObject
]

{ #category : #'api - filter model' }
GtFilterViewModel >> unsubscribeFromFilterModel [
	self filterModel unsubscribe: self
]

{ #category : #announcer }
GtFilterViewModel >> weak [
	^ self announcer weak
]

{ #category : #announcer }
GtFilterViewModel >> when: anAnnouncementClass do: aValuable [
	^ self
		when: anAnnouncementClass
		do: aValuable
		for: self
]

{ #category : #announcer }
GtFilterViewModel >> when: anAnnouncementClass do: aValuable for: aSubscriber [
	^ self announcer
		when: anAnnouncementClass
		do: aValuable
		for: aSubscriber
]

{ #category : #announcer }
GtFilterViewModel >> when: anAnnouncementClass send: aSelector to: anObject [
	^ self announcer
		when: anAnnouncementClass
		send: aSelector
		to: anObject
]
