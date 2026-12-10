Class {
	#name : #GtFiltersViewModel,
	#superclass : #Object,
	#traits : 'TGtWithFiltersModel',
	#classTraits : 'TGtWithFiltersModel classTrait',
	#instVars : [
		'announcer',
		'filterViewModels'
	],
	#category : #'GToolkit-Phlow-Filters-View Models'
}

{ #category : #'add / remove' }
GtFiltersViewModel >> addFilterModel: aFilterModel [
	self hasFiltersModel ifFalse: [ ^ self ].

	^ self filtersModel addFilterModel: aFilterModel
]

{ #category : #announcer }
GtFiltersViewModel >> announce: anAnnouncement [
	^ self announcer announce: anAnnouncement
]

{ #category : #announcer }
GtFiltersViewModel >> announcer [
	<return: #Announcer>
	^ announcer ifNil: [ announcer := Announcer new ]
]

{ #category : #converting }
GtFiltersViewModel >> asFiltersElement [
	^ self filtersElementClass new filtersViewModel: self
]

{ #category : #accessing }
GtFiltersViewModel >> availableFilters [
	"Return a collection of available filters"

	<return: #Collection of: #GtFilterModel>
	^ self filtersModel availableFilters
]

{ #category : #private }
GtFiltersViewModel >> createFilterViewModelFor: aFilterModel [
	^ aFilterModel asFilterViewModel
]

{ #category : #private }
GtFiltersViewModel >> ensureFilterViewModelFor: aFilterModel [
	^ filterViewModels
		at: aFilterModel
		ifPresent: [ :aFilterViewModel | aFilterViewModel ]
		ifAbsentPut: [ self createFilterViewModelFor: aFilterModel ]
]

{ #category : #accessing }
GtFiltersViewModel >> filtersElementClass [
	^ self subclassResponsibility
]

{ #category : #announcer }
GtFiltersViewModel >> hasSubscriber: anObject [
	^ self announcer hasSubscriber: anObject
]

{ #category : #initialization }
GtFiltersViewModel >> initialize [
	super initialize.
	filterViewModels := IdentityDictionary new
]

{ #category : #'add / remove' }
GtFiltersViewModel >> removeFilterViewModel: aFilterViewModel [
	aFilterViewModel hasFilterModel ifFalse: [ ^ self ].
	
	self hasFiltersModel ifFalse: [ ^ self ].
	self filtersModel removeFilterModel: aFilterViewModel filterModel
]

{ #category : #announcer }
GtFiltersViewModel >> unsubscribe: anObject [
	^ self announcer unsubscribe: anObject
]

{ #category : #announcer }
GtFiltersViewModel >> weak [
	^ self announcer weak
]

{ #category : #announcer }
GtFiltersViewModel >> when: anAnnouncementClass do: aValuable [
	^ self
		when: anAnnouncementClass
		do: aValuable
		for: self
]

{ #category : #announcer }
GtFiltersViewModel >> when: anAnnouncementClass do: aValuable for: aSubscriber [
	^ self announcer
		when: anAnnouncementClass
		do: aValuable
		for: aSubscriber
]

{ #category : #announcer }
GtFiltersViewModel >> when: anAnnouncementClass send: aSelector to: anObject [
	^ self announcer
		when: anAnnouncementClass
		send: aSelector
		to: anObject
]
