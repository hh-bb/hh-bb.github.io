# hh-bb.github.io

My blog. Hugo + [bearblog](https://github.com/janraasch/hugo-bearblog), deployed to GitHub Pages on push.

```
git clone --recursive https://github.com/hh-bb/hh-bb.github.io
hugo server -D
```

New post: `hugo new blog/<slug>/index.md`, then `scripts/publish.sh content/blog/<slug>/index.md` when it's ready.
