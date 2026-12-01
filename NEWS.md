# qcTAF (development)

* Improved qc.only.relative.paths() to include Rnw files when scanning code. It
  now has a lower false-positive rate, by ignoring #comment and %comment lines,
  URLs such as https:// and ftp:// (but not file://), and README files. It
  returns TRUE when no scripts are found.

* Changed qc.only.relative.paths() to also check scripts in subfolders, such as
  boot, except folders containing data, software, or results.

* Fixed qc.initial.data() so it compares files inside folder entries, instead
  of returning NA when DATA.bib contains folder entries.

* Added function qc.validate() to run checks in a validation profile ("pre-run"
  or "post-run"), where some checks are optional. A failed optional check is a
  warning rather than a failure. SOFTWARE.bib is optional, but if it exists it
  must be valid. Added helper functions qc.checks(), qc.passed(), qc.summary(),
  and qc.markdown().




# qcTAF 2026.05.23

* Added function qc.any.scripts.exist().

* Renamed function qc.scripts.exist() to qc.all.scripts.exist() and
  qc.relative.paths() to qc.only.relative.paths().

* Changed function qc.only.relative.paths() to identify /home/ as absolute path.




# qcTAF 2026.02.21

* Added functions qc.data.declared(), qc.software.declared(), and
  qc.initial.data().

* Renamed function qc.data.bib.entries() to qc.data.bib.processed() and
  qc.software.bib.entries() to qc.software.bib.processed().

* Added two new TAF complete criteria: identical files in initial data and boot
  data, files in boot/data must be declared in DATA.bib.




# qcTAF 2026.02.13

* Added functions qc.relative.paths() and qc.scripts.exist().




# qcTAF 2026.02.06

* Initial release, with eight functions: qc(), qc.boot.exists(),
  qc.data.bib.exists(), qc.data.bib.valid(), qc.data.bib.entries(),
  qc.software.bib.exists(), qc.software.bib.valid(), and
  qc.software.bib.entries().

* README.md lists ten criteria that characterize TAF complete analyses.
