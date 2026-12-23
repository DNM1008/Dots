return {
	"MeanderingProgrammer/render-markdown.nvim",
	lazy = true, -- loaded by nvjup for notebook Markdown cells
	opts = {
		-- No in-buffer rendering of .md files (vellum's side preview, <leader>pt,
		-- replaces it); nvjup adds its own "nvjup" filetype when it attaches.
		file_types = {},
		-- Snacks.image already renders LaTeX as real typeset images via
		-- pdflatex; render-markdown's own latex2text path only substitutes
		-- unicode lookalikes and conflicts with it (checkhealth [conflicts]).
		latex = { enabled = false },
	},
}
