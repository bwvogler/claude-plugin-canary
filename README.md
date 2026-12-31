# claude-plugin-canary

A test marketplace holding one harmless plugin, `repo-canary`. It answers two
questions about plugins installed from a Git repository:

1. Does Claude accept a marketplace at the repository root that names a plugin
   in a folder beside it?
2. Does a push to this repository reach a plugin that is already installed?

The plugin's hooks only report that they fired, with a build number and a
random token. At session start they also request one public health URL and
report the HTTP status, to show whether a hook can reach the network. They
never read or record message text or tool contents, and never block anything.

## Try it

1. In Claude: Customize, Plugins, Add, Add marketplace, and enter
   `bwvogler/claude-plugin-canary`. Install `repo-canary`.
2. Start a new chat and say "repo canary check". Note the build number.
3. After `BUILD` in `plugin/hooks/canary.sh` is raised and pushed, start
   another new chat and check again.

Remove the plugin and the marketplace when done.
