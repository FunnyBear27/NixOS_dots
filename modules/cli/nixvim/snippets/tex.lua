local ls  = require("luasnip")
local s   = ls.snippet
local t   = ls.text_node
local i   = ls.insert_node
local fmt = require("luasnip.extras.fmt").fmt

-- small helper so we don't repeat the delimiters option everywhere
local function F(str, args)
  return fmt(str, args, { delimiters = "<>" })
end

return {

  ------------------------------------------------------------
  -- Inline / display math
  ------------------------------------------------------------
  s("mm", F("\\( <> \\)", { i(1) })),
  s("dm", F("\\[ <> \\]", { i(1) })),

  ------------------------------------------------------------
  -- Core math environments
  ------------------------------------------------------------
  s("eq", F([[
\begin{equation}
    <>
\end{equation}]], { i(1) })),

  s("eql", F([[
\begin{equation}
    \label{eq:<>}
    <>
\end{equation}]], { i(1), i(2) })),

  s("aln", F([[
\begin{align}
    <>
\end{align}]], { i(1) })),

  s("al*", F([[
\begin{align*}
    <>
\end{align*}]], { i(1) })),

  s("gat", F([[
\begin{gather}
    <>
\end{gather}]], { i(1) })),

  s("cases", F([[
\begin{cases}
    <>, & \text{if } <> \\
    <>, & \text{if } <>
\end{cases}]], { i(1), i(2), i(3), i(4) })),

  s("spe", F([[
\begin{equation}
    \begin{split}
        <>
    \end{split}
\end{equation}]], { i(1) })),

  s("pmat", F([[
\begin{pmatrix}
    <> \\ 
	<>
\end{pmatrix}]], { i(1), i(2) })),


  ------------------------------------------------------------
  -- Lecture note environments
  ------------------------------------------------------------
  s("thm", F([[
\begin{theorem}
    <>
\end{theorem}]], { i(1) })),

  s("dfn", F([[
\begin{definition}
    <>
\end{definition}]], { i(1) })),

  s("lem", F([[
\begin{lemma}
    <>
\end{lemma}]], { i(1) })),

  s("exm", F([[
\begin{example}
    <>
\end{example}]], { i(1) })),

  s("rmk", F([[
\begin{remark}
    <>
\end{remark}]], { i(1) })),

  s("prf", F([[
\begin{proof}
    <>
\end{proof}]], { i(1) })),

  ------------------------------------------------------------
  -- Physics operators: bras, kets, derivatives, etc.
  ------------------------------------------------------------
  s("br",  F("\\bra{<>}", { i(1) })),
  s("kt",  F("\\ket{<>}", { i(1) })),
  s("bk",  F("\\braket{<> \\mid <>}", { i(1), i(2) })),
  s("ev",  F("\\expval{<>}", { i(1) })),
  s("eval",  F("\\eval_{<>}^{<>}", { i(1), i(2) })),
  s("avg", F("\\left\\langle <> \\right\\rangle", { i(1) })),

  s("comm",  F("\\left[ <> , <> \\right]", { i(1), i(2) })),
  s("acomm", F("\\left\\{ <> , <> \\right\\}", { i(1), i(2) })),

  s("op",   F("\\hat{<>}", { i(1) })),
  s("vec",  F("\\vec{<>}", { i(1) })),

  s("pd",   F("\\partial_{<>}", { i(1) })),
  s("pdx",  F("\\frac{\\partial <>}{\\partial <>}", { i(1), i(2) })),
  s("ddt",  F("\\frac{\\mathrm{d} <>}{\\mathrm{d} <>}", { i(1), i(2) })),
  s("I",   F("\\int_{<>}^{<>}", { i(1), i(2) })),

  s("lap",  t("\\nabla^{2}")),
  s("grad", F("\\nabla <>", { i(1) })),
  s("div",  F("\\nabla \\cdot <>", { i(1) })),
  s("curl", F("\\nabla \\times <>", { i(1) })),
  s(";h",   t("\\hbar")),
  

  ------------------------------------------------------------
  -- \left ... \right autopairs
  ------------------------------------------------------------
  s("lr(",  F("\\left( <> \\right)", { i(1) })),
  s("lr[",  F("\\left[ <> \\right]", { i(1) })),
  s("lr{",  F("\\left\\{ <> \\right\\}", { i(1) })),
  s("lr<",  F("\\left\\langle <> \\right\\rangle", { i(1) })),
  s("lr|",  F("\\left\\lvert <> \\right\\rvert", { i(1) })),
  s("lr||", F("\\left\\lVert <> \\right\\rVert", { i(1) })),

  ------------------------------------------------------------
  -- Greek letters (short ;x triggers)
  ------------------------------------------------------------
  s(";a",  t("\\alpha")),
  s(";b",  t("\\beta")),
  s(";g",  t("\\gamma")),
  s(";G",  t("\\Gamma")),
  s(";d",  t("\\delta")),
  s(";D",  t("\\Delta")),
  s(";e",  t("\\epsilon")),
  s(";ve", t("\\varepsilon")),
  s(";t",  t("\\theta")),
  s(";T",  t("\\Theta")),
  s(";l",  t("\\lambda")),
  s(";L",  t("\\Lambda")),
  s(";m",  t("\\mu")),
  s(";p",  t("\\pi")),
  s(";P",  t("\\Pi")),
  s(";r",  t("\\rho")),
  s(";s",  t("\\sigma")),
  s(";S",  t("\\Sigma")),
  s(";f",  t("\\phi")),
  s(";vf", t("\\varphi")),
  s(";F",  t("\\Phi")),
  s(";w",  t("\\omega")),
  s(";W",  t("\\Omega")),
  s(";Y",  t("\\Psi")),
  s(";k",  t("\\kappa")),
  s(";U",  t("\\Upsilon")),
  s(";c",  t("\\chi")),
}

