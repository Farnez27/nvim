local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local rep = require("luasnip.extras").rep

return {
	s("ff", { --\frac{}
		t("\\frac{"), i(1, "num"), t("}{"), i(2, "den"), t("}"), i(0)
	}),
	s("txt", { --\text{}
		t("\\text{"), i(1, "text"), t("}"), i(0)
	}),
	s("sq", { --\sqrt{}
		t("\\sqrt{"), i(1, "text"), t("}"), i(0)
	}),
	s("beg", { --\begin{}
		t("\\begin{"), i(1, "env"), t("}"),
		t({ "", "    " }), i(0),
		t({ "", "\\end{" }), rep(1), t("}"),
	}),
	s("figref", { --\ref{figure}
		t("figure~\\ref{fig:"), i(1, "label"), t("}"), i(0)
	}),
	s("tabref", { --\ref{table}
		t("table~\\ref{tab:"), i(1, "label"), t("}"), i(0)
	}),
	s("secref", { --\ref{section}
		t("section~\\ref{sec:"), i(1, "label"), t("}"), i(0)
	}),
	s("eqref", { --\ref{equation}
		t("Eq.~(\\ref{eq:"), i(1, "label"), t("})"), i(0)
	}),
	s("fig", { --\begin{figure}
		t({ "\\begin{figure}[H]", "    \\centering", "    \\includegraphics[width = 0.7\\textwidth]{" }),
		i(1, "file you want to include"),
		t("}"),
		t({ "", "    \\caption{" }),
		i(2, "caption"),
		t("}"),
		t({ "", "    \\label{fig:" }),
		i(3, "label"),
		t({ "}", "\\end{figure}" }),
		i(0)
	}),
	s("tab", { --\begin{table}
		t({ "\\begin{table}[!htbp]", "    \\centering", "    \\caption{" }),
		i(1, "caption"),
		t({ "}", "    \\label{tab:" }),
		i(2, "label"),
		t({ "}", "    \\vspace{5px}", "    \\begin{tabular}{" }),
		i(3, "c S[]"), t({ "}", "    " }),
		i(4, "table contents"),
		t({ "", "    \\end{tabular}", "\\end{table}" }),
		i(0)
	}),
	s("$", { -- inline math mode
		t("$"), i(1), t("$"), i(0)
	}),
	s("e", { -- scientific notation
		t("\\cdot 10^{"), i(1), t("}"), i(0)
	}),
	s("S[", { -- S alignment for tables
		t("S[table-format="), i(1, "(num).(num)e(exp)"), t("]"), i(0)
	}),
	s("eq", { --\begin{eq}
		t("\\begin{equation} \\label{eq:"),
		i(1, "label"),
		t({ "}", "    \\begin{aligned}", "    " }),
		i(2, "math"),
		t({ "", "    \\end{aligned}", "\\end{equation}" }),
		i(0)
	}),
	s("arc", { -- arc functions like arcsin
		t("\\operatorname{arc"), i(1), t("}"), i(0)
	}),
	s("bf", { -- \textbf{}
		t("\\textbf{"), i(1), t("}"), i(0)
	}),
	s("(", { --()
		t("("), i(1), t(")"), i(0)
	}),
	s("[", { --[]
		t("["), i(1), t("]"), i(0)
	}),
	s("{", { -- {}
		t("{"), i(1), t("}"), i(0)
	}),
	s("lft", { --\left \right
		t("\\left"), i(1), t("\\right"), i(0)
	}),
	s("ttt", { -- \texttt{}
		t("\\texttt{"), i(1), t("}"), i(0)
	}),
	s("mbf", { -- \mathbf{}
		t("\\mathbf{"), i(1), t("}"), i(0)
	}),
	s("wide", { -- \mathbf{}
		t("\\widehat{"), i(1), t("}"), i(0)
	}),
	s("cite", { -- \mathbf{}
		t("(\\cite{"), i(1), t("})"), i(0)
	}),
	s("aln", { --\begin{align}
		t("\\begin{align}"),
		t({ "", "    " }), i(1),
		t({ "", "\\end{align}" }),
		i(0)
	}),
	s("math", { --\[\] block
		t("\\["),
		t({ "", "    " }), i(1),
		t({ "", "\\]" }),
		i(0)
	}),
}
