
## Contributing / participating

Contributing / participating is always welcome! Please note the following.

#### General

* Please read the [coding convention](https://github.com/testssl/testssl.sh/blob/3.3dev/Coding_Convention.md).
* If you have something new and / or bigger which you like to contribute, better open an issue first before you get frustrated.
* Please use one pull request per feature or bug fix or improvement. Please do not mix issues.
* Putting comments in the code is important. Please document functions with passed and returned arguments and return values properly. Add comments if the logic of the code is not self explanatory or if bash expressions are not easy to understand for an average developer. 
* Please test your changes thoroughly as reliability is important for this project. You may want to check different servers with different settings.
* GitHub actions are running automatically when anything is committed. Please inspect any complaints and fix them. Beforehand you could also check using `prove -v` from the "root dir" of this project for the complete run, a single (perl) script with `./t/NR_NAME.t`. You need to have Perl and modules like `Test::More` installed .
* If it's a new feature, please consider writing a unit test for it. You can use e.g. `t/10_baseline_ipv4_http.t` or `t/61_diff_testsslsh.t` as a template. The general documentation for [Test::More](https://perldoc.perl.org/Test/More.html) is a good start.
* New features would need to be documented in the appropriate section in `help()` and in `~/doc/testssl.1.md` . Normally the corresponding ROFF and HTML files should be generated automatically.

#### LLM section
* Using an LLM as a helper is fine. Please tick the boxes in the PR template. 
* Still, the person behind the account remains responsible: they must understand and verify everything the LLM produces. This applies to both documentation and code.
* As it is a frequent issue when using an LLM: Documentation in a PR should go beyond one sentence — briefly explain what the change does and why it is beneficial. Conversely, we don't need 10+ lines of text when one or two sentences will do.
* Self-tests/harnesses which prove e.g. code fixes are much appreciated as it makes the review easier. However refrain from submitting those in `t/` . This is the place for unit tests which run on every PR/commit. Attach self-tests instead in the description.
* Also if we ask which model you used, don't add backlinks to the code. This repo should not be used as a marketing vehicle.

If you're interested in contributing and wonder how you can help, you can search for different tags in the issues (somewhat increasing degree of difficulty):
* [documentation](https://github.com/testssl/testssl.sh/issues?q=is:issue%20state:open%20label:documentation)
* [good first issue](https://github.com/testssl/testssl.sh/issues?q=is:issue%20state:open%20label:%22good%20first%20issue%22)
* [help wanted](https://github.com/testssl/testssl.sh/issues?q=is:issue%20state:open%20label:%22help%20wanted%22)
* [for grabs](https://github.com/testssl/testssl.sh/issues?q=is:issue%20state:open%20label:%22good%20first%20issue%22)

For questions just open an issue.  Thanks for reading this!


