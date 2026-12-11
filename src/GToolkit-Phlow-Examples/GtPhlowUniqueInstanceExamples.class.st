"
I check that classes using {{gtClass:TGtPhlowUniqueInstance}} answer one unique instance, and release it on `cleanUp`.
"
Class {
	#name : #GtPhlowUniqueInstanceExamples,
	#superclass : #Object,
	#category : #'GToolkit-Phlow-Examples-Examples'
}

{ #category : #examples }
GtPhlowUniqueInstanceExamples >> cleanUpReleasesUniqueInstance [
	<gtExample>
	<return: #Array>
	| someClasses |
	someClasses := self uniqueInstanceClasses.
	someClasses
		do: [ :eachClass | 
			| anInstance |
			anInstance := eachClass default.
			eachClass cleanUp.
			self assert: eachClass hasUniqueInstance not.
			self assert: eachClass default ~~ anInstance ].
	^ someClasses
]

{ #category : #examples }
GtPhlowUniqueInstanceExamples >> defaultIsUniqueInstance [
	<gtExample>
	<return: #Array>
	| someClasses |
	someClasses := self uniqueInstanceClasses.
	someClasses
		do: [ :eachClass | 
			eachClass cleanUp.
			self assert: eachClass hasUniqueInstance not.
			self assert: eachClass default isNotNil.
			self assert: eachClass default class equals: eachClass.
			self assert: eachClass default == eachClass uniqueInstance.
			self assert: eachClass hasUniqueInstance ].
	^ someClasses
]

{ #category : #support }
GtPhlowUniqueInstanceExamples >> uniqueInstanceClasses [
	^ {GtPhlowNullTool.
		GtPhlowChangeEmptyUpdateAction.
		GtPhlowToolSelectionStateNotAppliedResponse.
		GtPhlowToolSelectionStateAppliedResponse.
		GtPhlowBuildNullContext.
		GtPhlowChangeNoAction.
		GtPhlowSidebarEmptyContentStencil.
		GtPhlowToolNullSelectionState.
		GtPhlowChangeBasicActionExecutor.
		GtPhlowNullTabIdentifier.
		GtPhlowTreeNodeNoExpander.
		GtPhlowChangeLackOfInterestCondition.
		GtPhlowNoTitleLabelBuilder.
		GtPhlowToolNullTabIdentifier.
		GtPhlowActionUniqueTarget.
		GtPhlowTooltipNullBuilder}
]

{ #category : #examples }
GtPhlowUniqueInstanceExamples >> usersDoNotDependOnUtilityBasic [
	<gtExample>
	<return: #Array>
	| someClasses |
	someClasses := self uniqueInstanceClasses.
	someClasses
		do: [ :eachClass | 
			self assert: (eachClass traits includes: TGtPhlowUniqueInstance).
			self assert: (eachClass traits includes: TGtUniqueInstance) not ].
	^ someClasses
]
