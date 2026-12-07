Extension { #name : #GtExampleEvaluationChecker }

{ #category : #'*GToolkit-Phlow-Extensions' }
GtExampleEvaluationChecker class >> gtAvailableCheckersFor: aView [
	<gtView>
	<gtClassView>
	^ aView columnedList
		title: 'Available checkers';
		priority: 10;
		question: 'Which example evaluation checkers are available, and in what priority order?';
		items: [ self availableCheckers ];
		actionUpdateButton;
		column: 'Priority' text: #priority;
		column: 'Checker'
			text: [ :provider | [ provider create ] on: Error do: [ :exception | exception ] ]
			weight: 4;
		send: [ :provider | [ provider create ] on: Error do: [ :exception | exception ] ]
]

{ #category : #'*GToolkit-Phlow-Extensions' }
GtExampleEvaluationChecker class >> processStackOverflowChecker [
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
