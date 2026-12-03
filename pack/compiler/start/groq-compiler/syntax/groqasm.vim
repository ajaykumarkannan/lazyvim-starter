if exists('b:current_syntax')
  finish
endif

syntax match groqAsmDirective /\.\h\w*/
syntax match groqAsmInstruction /\<\h\w*\%(::\h\w*\)\+\ze\s*(/
syntax match groqAsmSlice /@\h\w*/
syntax match groqAsmNumber /\<\%(0x[[:xdigit:]_]\+\|\d\+\)\>/
syntax region groqAsmString start=/"/ skip=/\\./ end=/"/
syntax match groqAsmComment +//.*+

highlight default link groqAsmDirective PreProc
highlight default link groqAsmInstruction Function
highlight default link groqAsmSlice Identifier
highlight default link groqAsmNumber Number
highlight default link groqAsmString String
highlight default link groqAsmComment Comment

let b:current_syntax = 'groqasm'
