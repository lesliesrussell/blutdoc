~~~sh
#!/usr/bin/env sh
# Compile and test
just run -f markdown -t html -o page.html notes.md
printf '%s\n' "$HOME" | sed 's/a/b/'
if [ "$STATUS" -gt 0 ]; then
  echo "Error: $STATUS"
fi
~~~
