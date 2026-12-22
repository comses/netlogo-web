# NetLogo Web mirror

Unmodified copies of the standalone [NetLogo Web](https://www.netlogoweb.org) page, kept so that builds don't depend on old versions staying online. This is an unofficial mirror: NetLogo Web is made by Uri Wilensky and the [Center for Connected Learning](https://ccl.northwestern.edu) at Northwestern University.

Each [release](../../releases) has the page and the source it was built from.

| Version | Original | sha256 |
| --- | --- | --- |
| 2.16.3 | https://www.netlogoweb.org/versions/2.16.3.html | `88ebf04d9fb86d532f8bcc95eacc3ae571633cfeb94dc124d6ce7b18c8a05a1e` |

## License

NetLogo Web is licensed under the GNU General Public License, version 2 or later; see [LICENSE.txt](LICENSE.txt).

The page also bundles third-party libraries under their own licenses. One of them, [Highcharts](https://www.highcharts.com/license), is proprietary and **not** covered by the GPL. You need your own license from Highsoft to use it.

## Adding a version

1. Download `https://www.netlogoweb.org/versions/<version>.html` and add its sha256 to the table above.
2. Find its source: the [Galapagos](https://github.com/NetLogo/Galapagos) tag `v<version>`, the [Tortoise](https://github.com/NetLogo/Tortoise) commit in that tag's `build.sbt` (`tortoiseVersion`), and the [NetLogo](https://github.com/NetLogo/NetLogo) commit in Tortoise's `build.sbt` (`nlDependencyVersion`).
3. Create a release named after the version with the page, `LICENSE.txt` and the three source archives.
