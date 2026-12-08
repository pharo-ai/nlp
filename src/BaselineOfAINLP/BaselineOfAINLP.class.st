Class {
	#name : 'BaselineOfAINLP',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfAINLP',
	#package : 'BaselineOfAINLP'
}

{ #category : 'baselines' }
BaselineOfAINLP >> baseline: spec [
  <baseline>
	spec
		for: #(common)
		do: [ 
			"External dependencies"
			spec
				baseline: 'AIStopwords'
				with: [ spec repository: 'github://pharo-ai/stopwords/src' ];
				baseline: 'AILinearAlgebra'
				with: [ spec repository: 'github://pharo-ai/linear-algebra/src' ];
				baseline: 'DataFrame'
				with: [ spec repository: 'github://PolyMathOrg/DataFrame/src' ];
				baseline: 'CollectionExtensions'
				with: [ spec repository: 'github://pharo-contributions/CollectionExtensions:v1.x.x/src' ].

			"Packages"
				spec 
					package: 'AI-NLP'					with: [ spec requires: #('AIStopwords' 'AILinearAlgebra' 'DataFrame' 'CollectionExtensions') ];
					package: 'AI-NLP-Tests'			with: [ spec requires: #('AI-NLP') ].
		
				spec
					group: 'Core' 						with: #('AI-NLP');
					group: 'Tests' 						with: #('AI-NLP' 'AI-NLP-Tests');
					group: 'default' 					with: #('Core' 'Tests') ]
]
