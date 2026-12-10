Class {
	#name : #GtFiltersModel,
	#superclass : #Object,
	#instVars : [
		'announcer',
		'availableFiltersBuilder'
	],
	#category : #'GToolkit-Phlow-Filters-Models'
}

{ #category : #'add / remove' }
GtFiltersModel >> addFilterModel: aFilterModel [
	self subclassResponsibility
]

{ #category : #announcer }
GtFiltersModel >> announce: anAnnouncement [
	^ self announcer announce: anAnnouncement
]

{ #category : #announcer }
GtFiltersModel >> announcer [
	<return: #Announcer>
	^ announcer ifNil: [ announcer := Announcer new ]
]

{ #category : #converting }
GtFiltersModel >> asFiltersElement [
	<return: #BlElement>
	^ self asFiltersViewModel asFiltersElement
]

{ #category : #converting }
GtFiltersModel >> asFiltersViewModel [
	<return: #GtFilterViewModel>
	^ self filtersViewModelClass new filtersModel: self
]

{ #category : #accessing }
GtFiltersModel >> availableFilters [
	"Return a collection of available filters"

	<return: #Collection of: #GtFilterModel>
	^ availableFiltersBuilder ifNotNil: [ :v | v availableFilters ] ifNil: [ #() ]
]

{ #category : #accessing }
GtFiltersModel >> availableFiltersBuilder [
	^ availableFiltersBuilder
]

{ #category : #accessing }
GtFiltersModel >> availableFiltersBuilder: aBuilder [
	availableFiltersBuilder := aBuilder
]

{ #category : #accessing }
GtFiltersModel >> filtersViewModelClass [
	<return: #'GtFiltersViewModel class'>
	^ self subclassResponsibility
]

{ #category : #'gt - extensions' }
GtFiltersModel >> gtLiveFor: aView [
	<gtView>
	^ aView explicit
		title: 'Live';
		stencil: [ self asFiltersElement margin: (BlInsets all: 10) ]
]

{ #category : #announcer }
GtFiltersModel >> hasSubscriber: anObject [
	^ self announcer hasSubscriber: anObject
]

{ #category : #announcer }
GtFiltersModel >> unsubscribe: anObject [
	^ self announcer unsubscribe: anObject
]

{ #category : #announcer }
GtFiltersModel >> weak [
	^ self announcer weak
]

{ #category : #announcer }
GtFiltersModel >> when: anAnnouncementClass do: aValuable [
	^ self
		when: anAnnouncementClass
		do: aValuable
		for: self
]

{ #category : #announcer }
GtFiltersModel >> when: anAnnouncementClass do: aValuable for: aSubscriber [
	^ self announcer
		when: anAnnouncementClass
		do: aValuable
		for: aSubscriber
]

{ #category : #announcer }
GtFiltersModel >> when: anAnnouncementClass send: aSelector to: anObject [
	^ self announcer
		when: anAnnouncementClass
		send: aSelector
		to: anObject
]
