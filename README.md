# NetLogo Web mirror

Unmodified copies of the standalone [NetLogo Web](https://www.netlogoweb.org) page, kept so that builds don't depend on old versions staying online. This is an unofficial mirror: NetLogo Web is made by Uri Wilensky and the [Center for Connected Learning](https://ccl.northwestern.edu) at Northwestern University.

Each [release](../../releases) has the page, its sha256 and links to the source it was built from.

## License

NetLogo Web is licensed under the GNU General Public License, version 2 or later; see [LICENSE.txt](LICENSE.txt).

The page also bundles third-party libraries under their own licenses. One of them, [Highcharts](https://www.highcharts.com/license), is proprietary and **not** covered by the GPL. You need your own license from Highsoft to use it.

## Adding a version

With the [GitHub CLI](https://cli.github.com) signed in:

```sh
./release.sh 2.16.3
```
