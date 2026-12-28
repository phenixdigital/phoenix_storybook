defmodule PhoenixStorybook.MixProject do
  use Mix.Project

  @version "1.5.0"

  def project do
    [
      app: :phoenix_storybook,
      version: @version,
      elixir: "~> 1.15",
      start_permanent: Mix.env() == :prod,
      elixirc_paths: elixirc_paths(Mix.env()),
      name: "phoenix_storybook",
      description: "A pluggable storybook for your Phoenix components.",
      source_url: "https://github.com/phenixdigital/phoenix_storybook",
      aliases: aliases(),
      deps: deps(),
      package: package(),
      docs: docs(),
      test_coverage: [tool: ExCoveralls, export: "excoveralls"],
      dialyzer: [
        plt_add_apps: [:mix],
        plt_local_path: ".plts",
        plt_core_path: ".plts",
        plt_file: {:no_warn, ".plts/storybook.plt"}
      ],
      prune_code_paths: false
    ]
  end

  def cli do
    [preferred_envs: [coveralls: :test, "coveralls.lcov": :test, coverage: :test]]
  end

  # Run "mix help compile.app" to learn about applications.
  def application do
    [
      mod: {PhoenixStorybook.Application, []},
      extra_applications: [:logger]
    ]
  end

  defp elixirc_paths(:test), do: ["lib", "test/fixtures"]
  defp elixirc_paths(_), do: ["lib"]

  # Run "mix help deps" to learn about dependencies.
  defp deps do
    [
      {:phoenix, "~> 1.8.1"},
      {:phoenix_live_view, "~> 1.1.21 or ~> 1.2.0"},
      {:makeup_eex, "~> 2.0.2"},
      {:makeup_html, "~> 0.2.0 or ~> 1.0"},
      {:heroicons, "~> 0.5", only: [:test]},
      {:igniter, "~> 0.8", optional: true},
      {:jason, "~> 1.3", optional: true},
      {:phx_new, "~> 1.8", only: :test},
      {:mdex, "~> 0.13"},
      # The parser for mdex, which no longer depends on it since 0.16.
      {:mdex_native, "~> 0.2"},
      {:credo, "~> 1.6", only: [:dev, :test], runtime: false},
      {:ex_doc, "~> 0.30", only: :dev, runtime: false},
      {:excoveralls, "~> 0.10", only: :test},
      {:lazy_html, ">= 0.1.0", only: :test},
      {:mox, "~> 1.0", only: :test},
      {:dialyxir, "~> 1.0", only: [:dev, :test], runtime: false}
    ]
  end

  defp docs do
    [
      main: "PhoenixStorybook",
      source_ref: "v#{@version}",
      source_url: "https://github.com/phenixdigital/phoenix_storybook",
      extra_section: "GUIDES",
      extras: extras(),
      nest_modules_by_prefix: [PhoenixStorybook]
    ]
  end

  defp extras do
    [
      "guides/color_modes.md",
      "guides/components.md",
      "guides/icons.md",
      "guides/sandboxing.md",
      "guides/setup.md",
      "guides/testing.md",
      "guides/theming.md"
    ]
  end

  defp package do
    [
      maintainers: ["Christian Blavier"],
      files:
        ~w(mix.exs priv lib guides README.md LICENSE.md CHANGELOG.md CONTRIBUTING.md .formatter.exs),
      licenses: ["MIT"],
      links: %{"GitHub" => "https://github.com/phenixdigital/phoenix_storybook"}
    ]
  end

  defp aliases do
    [
      coverage: "coveralls.lcov",
      "assets.watch": "cmd npm run watch --prefix assets",
      "assets.build": [
        "cmd npm run build --prefix assets",
        "phx.digest",
        "phx.digest.clean"
      ],
      publish: [
        "assets.build",
        "hex.publish"
      ]
    ]
  end
end
