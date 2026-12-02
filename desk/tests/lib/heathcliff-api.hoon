/+  *test, ha=heathcliff-api, web=heathcliff-web
|%
++  test-markdown-left-the-api
  ::  Markdown renders on the file wire now; the API refuses the op.
  =/  fields=(map @t json)
    (malt ~[['op' s+'markdown'] ['text' s+'# Heading']])
  =/  answer  (dispatch:ha *bowl:gall fields ~ ~)
  ?.  ?=(%| -.answer)  (expect !>(|))
  (expect-eq !>(400) !>(status.p.answer))
::
++  test-file-wire-renders-markdown
  ::  The file policy offers urui-markdown's renderer, CPU-bounded.
  =/  markdown  markdown:file-policy:web
  ?~  markdown  (expect !>(|))
  ;:  weld
    (expect-eq !>(~s10) !>(limit.u.markdown))
    %+  expect-eq  !>(`'<div><h1>Heading</h1></div>')
    !>((render.u.markdown '# Heading'))
  ==
--
