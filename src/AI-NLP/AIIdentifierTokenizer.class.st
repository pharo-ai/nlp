"
I split program identifiers into the words they are made of: class, method, package or variable names, one per line or separated by blanks.

## Collaborators & Context
- My superclass, AIWordTokenizer, cuts the text at blanks, line ends and special characters, which here also include $_ (snake_case) and $- and $: (package names, keyword selectors).
- String>>#piecesCutWhereCamelCase (CollectionExtensions) cuts each piece where its case changes, keeping acronyms whole.

## Assumptions & Invariants
- I keep the case of the words: lowercasing is up to my user (AIBagOfWords does it).
- Digits form words of their own: 'Pharo13' gives 'Pharo' and '13'.

## Main API
- tokenize: aString — answers the words of the identifiers in aString, in order.
  AIIdentifierTokenizer new tokenize: 'MiExportToJSONCommand
moose-ide' answers #('Mi' 'Export' 'To' 'JSON' 'Command' 'moose' 'ide')
"
Class {
	#name : 'AIIdentifierTokenizer',
	#superclass : 'AIWordTokenizer',
	#category : 'AI-NLP-Tokenizer',
	#package : 'AI-NLP',
	#tag : 'Tokenizer'
}

{ #category : 'defaults' }
AIIdentifierTokenizer >> defaultSpecialCharset [
	"My superclass's special characters, and $_ that separates the words of snake_case identifiers"

	^ super defaultSpecialCharset , '_'
]

{ #category : 'tokenizing' }
AIIdentifierTokenizer >> tokenize: aString [
	"Answer the words of the identifiers in aString, cut at special characters and where the case changes"

	^ (super tokenize: aString) flatCollect: [ :piece | piece piecesCutWhereCamelCase ]
]
