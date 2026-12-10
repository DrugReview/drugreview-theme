#!/bin/bash
# Verifies the packaged drugreview-theme WAR contains compiled CSS, FreeMarker templates,
# bilingual SVG brand assets, Liferay 7.3 look-and-feel descriptor, and no stale branding.
set -euo pipefail

here=$(cd "$(dirname "$(readlink -f "$0")")" && pwd)
war="$here/target/drugreview-theme-1.0.0.war"
[ -f "$war" ] || { echo "ERROR: $war not built yet (run: JAVA_HOME=/usr/lib/jvm/java-8 mvn -o package)" >&2; exit 1; }

entries=$(jar tf "$war")
for req in \
	WEB-INF/web.xml \
	WEB-INF/liferay-look-and-feel.xml \
	WEB-INF/liferay-plugin-package.properties \
	css/main.css \
	css/clay.css \
	css/drugreview_custom.css \
	templates/portal_normal.ftl \
	templates/portal_header.ftl \
	templates/portal_footer.ftl \
	templates/portlet.ftl \
	templates/language_selector.ftl \
	images/brand/logo-en.svg \
	images/brand/logo-zh.svg \
	images/brand/favicon.svg; do
	echo "$entries" | grep -qx "$req" || { echo "FAIL: missing $req in $war" >&2; exit 1; }
done

unzip -p "$war" WEB-INF/liferay-look-and-feel.xml | grep -q 'id="drugreview"'
unzip -p "$war" templates/portlet.ftl | grep -q 'message="return-to-full-page"'
unzip -p "$war" templates/portal_normal.ftl | grep -q 'brand/logo-en.svg'

if unzip -p "$war" templates/portal_normal.ftl templates/portal_header.ftl templates/portal_footer.ftl | grep -qiE 'crowdinvesting|amwaysupport'; then
	echo "FAIL: stale branding reference found in theme templates" >&2
	exit 1
fi

echo "OK: drugreview-theme WAR verified ($(du -h "$war" | cut -f1))"
