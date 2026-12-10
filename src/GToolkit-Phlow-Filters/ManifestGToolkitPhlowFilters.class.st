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
