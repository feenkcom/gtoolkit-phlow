"
Filters widgets to the tools.
"
Class {
	#name : #ManifestGToolkitPhlowFilters,
	#superclass : #PackageManifest,
	#category : #'GToolkit-Phlow-Filters-Manifest'
}

{ #category : #accessing }
ManifestGToolkitPhlowFilters class >> mustNotDependOn [
	^ {'GToolkit-Coder-UI'.
		'GToolkit-Phlow'.
		'GToolkit-Phlow-Diff'.
		'GToolkit-Pager'}
]

{ #category : #dependencies }
ManifestGToolkitPhlowFilters class >> mustOnlyDependOn [
	^ {'Announcements-Core'.
		'Beacon-Signals'.
		'Bloc'.
		'Bloc-Layout'.
		'Bloc-Scripter'.
		'Bloc-Text'.
		'BlocPac-FocusFinder'.
		'Brick'.
		'Brick-Core'.
		'Brick-Editor'.
		'Collections-Sequenceable'.
		'Collections-Unordered'.
		'Colors'.
		'Futures'.
		'GToolkit-Completer'.
		'Kernel'.
		'Kernel-CodeModel'.
		'System-Finalization'}
]
