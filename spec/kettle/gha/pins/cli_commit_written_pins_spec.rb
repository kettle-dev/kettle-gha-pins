# frozen_string_literal: true

require "open3"
require "tmpdir"
require "fileutils"

RSpec.describe Kettle::Gha::Pins::CLI, "#commit_written_pins!" do
  let(:repo) { Dir.mktmpdir }
  let(:project) { File.join(repo, "gems", "g") }
  let(:workflows) { File.join(project, ".github", "workflows") }
  let(:ci) { File.join(workflows, "ci.yml") }
  let(:cli) do
    described_class.new([], err: StringIO.new).tap do |c|
      c.instance_variable_get(:@options)[:root] = workflows
    end
  end

  def git(*args)
    out, err, st = Open3.capture3("git", "-C", repo, *args)
    raise "git #{args.join(" ")} failed: #{err}" unless st.success?

    out
  end

  before do
    FileUtils.mkdir_p(workflows)
    # Toplevel has its own .github/workflows, like a monorepo.
    FileUtils.mkdir_p(File.join(repo, ".github", "workflows"))
    File.write(File.join(repo, ".github", "workflows", "root.yml"), "a\n")
    File.write(ci, "a\n")
    File.write(File.join(repo, "Gemfile.lock"), "a\n")
    git("init", "-q")
    git("config", "user.email", "t@example.com")
    git("config", "user.name", "t")
    git("config", "commit.gpgsign", "false")
    git("add", "-A")
    git("commit", "-qm", "init")
  end

  after { FileUtils.remove_entry(repo) }

  it "commits only the written workflow files when the project is nested below the repo toplevel" do
    File.write(ci, "b\n")
    File.write(File.join(repo, "Gemfile.lock"), "b\n")

    cli.send(:commit_written_pins!, [ci])

    expect(git("log", "-1", "--format=%s")).to include("Pin GitHub Actions SHAs")
    expect(git("show", "--name-only", "--format=", "HEAD").split).to eq(["gems/g/.github/workflows/ci.yml"])
    expect(git("status", "--porcelain")).to include("M Gemfile.lock")
  end

  it "does not sweep in unrelated already-staged files" do
    File.write(ci, "b\n")
    File.write(File.join(repo, "Gemfile.lock"), "b\n")
    git("add", "Gemfile.lock")

    cli.send(:commit_written_pins!, [ci])

    expect(git("show", "--name-only", "--format=", "HEAD").split).to eq(["gems/g/.github/workflows/ci.yml"])
  end

  it "stays quiet when there is nothing to commit" do
    expect(cli).not_to receive(:progress_message).with(/Could not commit/)

    cli.send(:commit_written_pins!, [ci])
  end
end
