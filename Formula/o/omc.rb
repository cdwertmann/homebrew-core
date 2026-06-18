class Omc < Formula
  desc "OpenShift Must-Gather Client"
  homepage "https://github.com/gmeghnag/omc"
  url "https://github.com/gmeghnag/omc.git",
      tag:      "v3.15.0",
      revision: "d2ee0f4bc577dc630019901a32daca99ba77977d"
  license "Apache-2.0"
  head "https://github.com/gmeghnag/omc.git", branch: "main"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "go" => :build

  def install
    ldflags = %W[
      -s -w
      -X github.com/gmeghnag/omc/vars.OMCVersionTag=v#{version}
      -X github.com/gmeghnag/omc/vars.OMCVersionHash=#{Utils.git_short_head}
    ]
    system "go", "build", "-mod=vendor", *std_go_args(ldflags:), "./main.go"
    generate_completions_from_executable(bin/"omc", shell_parameter_format: :cobra)
  end

  test do
    assert_match "omc version: v#{version}", shell_output("#{bin}/omc version")
  end
end
