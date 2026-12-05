### All available options for this file are listed in
### https://sellout.github.io/project-manager/options.xhtml
{lib, ...}: {
  project = {
    name = "elisp-reader";
    summary = "A custom Lisp reader written in Elisp";
  };

  ## dependency management
  ## This repository is a fork, which Renovate skips unless told otherwise.
  services.renovate.settings.forkProcessing = "enabled";

  ## formatting
  project.file.".dir-locals.el".source = lib.mkForce ../emacs/.dir-locals.el;

  ## publishing
  services.github.settings.repository.private = false;
  services.github.settings.repository.topics = [];
}
