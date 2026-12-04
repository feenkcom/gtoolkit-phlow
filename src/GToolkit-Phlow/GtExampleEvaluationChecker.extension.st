Extension { #name : #GtExampleEvaluationChecker }

{ #category : #'*GToolkit-Phlow' }
GtExampleEvaluationChecker classSide >> processStackOverflowChecker [
	"Register process stack overflow checker for example evaluations.
	
	Note: This method is extension of {{gtPackage:GToolkit-Phlow}} because
	there are GToolkit example packages that depends on GToolkit utility packages.
	It therefore generates circular dependency that is not allowed by
	`GtRlReleaserExportWorkflow buildGToolkitRelease`."

	<gtExampleEvaluationChecker>
	^ GtExampleEvaluationAvailableChecker new
		priority: 50;
		creator: [ GtProcessStackOverflowChecker currentCheckerClass ]
]
