class Referencevalidator < Formula
  desc "CLI for validating FHIR resources against gematik specifications"
  homepage "https://github.com/gematik/app-referencevalidator"
  url "https://github.com/gematik/app-referencevalidator/releases/download/2.16.9/referencevalidator-cli-2.16.9.jar"
  sha256 "3cfff2df09f2e15d4ef446b9a0b7e35cbdcb6565f81d0db7566fe742993ee907"
  license "Apache-2.0"

  depends_on "openjdk@21"

  def install
    jar = "referencevalidator-cli-#{version}.jar"
    libexec.install jar
    bin.write_jar_script libexec/jar, "referencevalidator", java_version: "21"
  end

  test do
    assert_match "VALIDATION_MODULE", shell_output("#{bin}/referencevalidator")
  end
end
