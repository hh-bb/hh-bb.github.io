# hh-bb.github.io

My blog. Hugo + [bearblog](https://github.com/janraasch/hugo-bearblog), deployed to GitHub Pages on push.

```
git clone --recursive https://github.com/hh-bb/hh-bb.github.io
hugo server -D
```

New post: `hugo new blog/<slug>/index.md`. Give it a future date and it goes live that day: the deploy workflow rebuilds every morning, and Hugo skips posts dated in the future.
