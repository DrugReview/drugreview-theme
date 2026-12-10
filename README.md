# drugreview-theme

Liferay 7.3.4 GA5 medicalcare theme WAR for the DrugReview portal (`net.drugreview.hook:drugreview-theme:1.0.0`).

## Features
- Built against Liferay `7.3.4` BOM (`com.liferay.portal.tools.theme.builder:1.1.8` + `com.liferay.css.builder:3.0.3`).
- Clean healthcare/medicalcare styling (`css/drugreview_custom.css` & `css/_custom.scss`):
  - FDA Recall severity badges (Class I / II / III)
  - Human Rx / Human OTC / Veterinary scope badges + veterinary warning banner
  - Bilingual `English | 中文` switcher (`templates/language_selector.ftl`)
  - Bilingual SVG brand logos (`images/brand/logo-en.svg`, `logo-zh.svg`, `favicon.svg`)
  - Medical disclaimer footer and accessible `portlet.ftl` back-link label.

## Build (Requires JDK 8)
Liferay's `theme-builder` / `css-builder` plugins require JDK 8:
```bash
JAVA_HOME=/usr/lib/jvm/java-8 mvn -o clean package
```
Output: `target/drugreview-theme-1.0.0.war`.
