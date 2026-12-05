-- insight — guided, agent-explained review of diffs / commits / PRs
-- :Insight (working tree) | :Insight <rev> | :Insight A..B | :Insight pr [N]
return {
	"HershelShah/insight.nvim",
	cmd = "Insight",
	keys = {
		{ "<leader>ii", "<cmd>Insight<cr>", desc = "Insight: review working tree" },
	},
	opts = {
		agent = {
			"claude",
			"-p",
			"--allowedTools",
			"Bash(git diff *),Bash(git show *),Bash(git status *),Read,Grep",
		},
	},
}
