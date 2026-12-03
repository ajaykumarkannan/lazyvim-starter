syntax match groqMlirOperation /\<\%(gten\|gstruct\|lattice\|groq\w*\|lpu\|lpu_sf\|intra\|runtime\|lazycst\|constraints\)\.[[:alnum:]_.]\+/
syntax match groqMlirOperation /"[[:alpha:]_][[:alnum:]_]*\.[[:alnum:]_.]\+"\ze\s*(/

highlight default link groqMlirOperation Statement
