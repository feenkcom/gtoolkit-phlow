"
I restore focus after an inline proposal closes when no attached element has already received it.
"
Class {
	#name : #GtEditorDiffProposalFocusHandler,
	#superclass : #BrPopoverGainFocusOnShowEventHandler,
	#category : #'GToolkit-Phlow-Diff-UI'
}

{ #category : #events }
GtEditorDiffProposalFocusHandler >> menuIsHiddenEvent: anEvent [
	anEvent currentTarget
		widgetDo: [ :anAnchor | 
			| aSpace |
			aSpace := anAnchor space ifNil: [ ^ self ].
			aSpace focusOwner
				ifNotNil: [ :anElement | anElement isAttachedToSceneGraph ifTrue: [ ^ self ] ].
			super menuIsHiddenEvent: anEvent ]
]
