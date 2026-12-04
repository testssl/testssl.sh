### Naming scheme

* 00-05:  Does the bare testssl.sh work at all?
* 10-29:  Do scans work fine (client side)?
* 30-39:  Does reporting work?
* 50-69:  Are the results what I expect (server side)?

Please help to write CI tests! Documentation can be found [here](https://perldoc.perl.org/Test/More.html).
You can consult the existing code here. Feel free to use `10_baseline_ipv4_http.t` or `12_diff_opensslversions.t` as a
template. The latter is newer and code is cleaner.


* `03_debug.t.DISABLED` is a handy tool when the runner is not in line with checks outside github. It provides debugging means
* IPv6 was (status 2025) not allowed, thus the file `11_baseline_ipv6_http.t.DISABLED` which can be renamed if that will change.

### Running tests concurrently

Run from the repository root. For serial execution use `prove --timer -v t`;
CI uses `prove -j8 --timer -v t` to run up to eight `.t` files concurrently.
Scans and assertions inside each file still run sequentially, including the
STARTTLS baseline. All existing remote integration scans remain enabled.

Report-producing tests use a separate `File::Temp::tempdir(CLEANUP => 1)`
directory per test process. New tests should keep all generated reports there,
use those paths for reading and cleanup, and remove reports between scans when
reusing a filename. Keep the repository root as the working directory.
The CA-hash test uses `utils/create_ca_hashes.sh --output FILE` to compare
regenerated hashes without changing `etc/ca_hashes.txt` or its backup. Running
the generator without arguments retains its normal update-and-backup behavior.
Alternatively, set `CA_HASHES_OUTPUT` to generate an isolated output file; an
explicit `--output FILE` takes precedence over this environment variable.
