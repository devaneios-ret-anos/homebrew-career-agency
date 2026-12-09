class CareerAgency < Formula
  desc "Instala e abre a Career Agency (agencia de recolocacao com IA local)"
  homepage "https://github.com/devaneios-ret-anos/homebrew-career-agency"
  url "https://github.com/devaneios-ret-anos/homebrew-career-agency/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "5ad495519383e9dfd7ff986f23814d60dbebf544a8b4aec0d7b53274492d2f06"

  depends_on "gh"
  depends_on "git"

  def install
    bin.install "bin/career-agency"
  end

  def caveats
    <<~EOS
      Para instalar a agencia, rode (sem sudo):
        career-agency

      Na primeira vez ele entra na sua conta do GitHub pelo navegador (aceite
      antes o convite do repositorio), baixa a agencia para ~/career_agency e
      abre a janela do instalador. Depois, o mesmo comando abre o painel.

      Atualizar a agencia: career-agency atualizar
      Ajuda:               career-agency ajuda

      O "brew uninstall" tira so o comando: a pasta ~/career_agency e os seus
      dados ficam no computador.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/career-agency --version")
    assert_match "career-agency atualizar", shell_output("#{bin}/career-agency ajuda")
    assert_equal testpath.to_s, shell_output("CA_PASTA=#{testpath} #{bin}/career-agency pasta").strip
  end
end
