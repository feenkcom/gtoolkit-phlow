"
I store metadata for this package. These meta data are used by other tools such as the SmalllintManifestChecker and the critics Browser


"
Class {
	#name : #ManifestGToolkitPhlow,
	#superclass : #PackageManifest,
	#category : #'GToolkit-Phlow-Manifest'
}

{ #category : #accessing }
ManifestGToolkitPhlow class >> mustNotDependOn [
	"Do not bring these dependencies back!"

	^ { 
		'GToolkit-TreePager'.
		'GToolkit-Pager'.
		'GToolkit-CommonPager'.
	}
]

{ #category : #dependencies }
ManifestGToolkitPhlow class >> mustOnlyDependOn [
	^ {
		'Announcements-Core'.
		'Beacon-Signals'.
		'Bloc'.
		'Bloc-Layout'.
		'Bloc-Scripter'.
		'Bloc-Sparta'.
		'Bloc-Text'.
		'BlocPac-Infinite'.
		'BlocPac-Resizable'.
		'Brick'.
		'Brick-Core'.
		'Brick-Editor'.
		'Collections-Sequenceable'.
		'Collections-Strings'.
		'Collections-Support'.
		'Collections-Unordered'.
		'Collections-Weak'.
		'Colors'.
		'Debugging-Utils'.
		'Futures'.
		'GToolkit-Phlow-Diff'.
		'GToolkit-Phlow-Filters'.
		'GToolkit-Phlow-Model'.
		'GToolkit-Utility-StackOverflow'.
		'Kernel'.
		'Kernel-CodeModel'.
		'Ring-Definitions-Core'.
		'System-Announcements'.
		'System-Time'.
		'Transcript-NonInteractive'.
	}
]

{ #category : #'code-critics' }
ManifestGToolkitPhlow class >> ruleRBBadMessageRuleV1FalsePositive [
	^ #(#(#(#RGMethodDefinition #(#GtPhlowView #performSecurely:on: #false)) #'2018-08-10T16:44:21.086354-04:00') #(#(#RGClassDefinition #(#GtPhlowViewMixedExamples)) #'2018-08-10T17:05:22.387313-04:00') )
]

{ #category : #'code-critics' }
ManifestGToolkitPhlow class >> ruleRBMissingTranslationsInMenusRuleV1FalsePositive [
	^ #(#(#(#RGPackage #(#'GToolkit-Phlow')) #'2018-11-20T15:59:19.040176-03:00') )
]

{ #category : #testing }
ManifestGToolkitPhlow class >> shouldValidateBaseline [
	^ true
]
