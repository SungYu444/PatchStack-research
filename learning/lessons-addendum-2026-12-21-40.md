# Lessons addendum 40 (pass d275, worker-grade glm-5.3-flash/zai)

## L-073 — invariants.py S6 misses variable-path fwrite sinks (generalized)
- invariants.py reported 0 "candidate web-root write lines" on a plugin whose ONLY
  sinks are two `fwrite($handle, $decoded_image)` calls through a variable `$filepath`
  built at runtime. The S6 detector keys on literal destination paths; a sink reached
  through a variable built from helper return values is invisible to it.
- Rule: S6 = 0 is a claim about literal-path sinks only. On small targets, pair the
  instrument with a literal grep for `fwrite|file_put_contents|fopen` before writing
  "no writes to the web root" anywhere; the manual source read is the cross-check of
  record. (Same family as L-072: instrument coverage gaps that read as negative
  results.)

## Pattern note — signature-capture form plugins (generalized)
- A signature-capture field on a PUBLIC form is by design a write of arbitrary
  base64-decoded content from an anonymous actor. Triage order: (1) can the stored
  name carry an executable extension (who controls the name grammar)? (2) is there
  an overwrite path (which copy skips unique-naming)? (3) what third-party personal
  data becomes web-readable, and is the name guessable (fieldname + time() is a
  bounded enumeration)? Items (1)/(2) decide accepted-class eligibility; item (3)
  is the excluded attachment/PII vendor-note class.
