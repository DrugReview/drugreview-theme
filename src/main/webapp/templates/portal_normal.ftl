<!DOCTYPE html>

<#include init />

<html class="${root_css_class}" dir="<@liferay.language key="lang.dir" />" lang="${w3c_language_id}">

<#include "${full_templates_path}/portal_header.ftl" />

<body class="${css_class} drugreview-medicalcare">

<@liferay_ui["quick-access"] contentId="#main-content" />

<@liferay_util["include"] page=body_top_include />

<#assign brand_logo = (locale?string?starts_with("zh"))?then("${images_folder}/brand/logo-zh.svg", "${images_folder}/brand/logo-en.svg") />

<div class="d-flex flex-column min-vh-100">
	<@liferay.control_menu />

	<div id="page-top" class="clearfix"></div>

	<div class="d-flex flex-column flex-fill" id="wrapper">
		<#if show_header>
			<header id="banner" class="dr-header">
				<div class="navbar navbar-classic navbar-top py-3">
					<div class="container user-personal-bar">
						<div class="align-items-center autofit-row">
							<a class="${logo_css_class} align-items-center d-md-inline-flex d-sm-none d-none logo-md" href="${company_url}" title="<@liferay.language_format arguments="" key="go-to-x" />">
								<img alt="<@liferay.language key="site-name" />" class="mr-2 brand-logo" height="44" src="${brand_logo}" />
								<#if show_site_name>
									<span class="sr-only"><@liferay.language key="site-name" /></span>
								</#if>
							</a>

							<#assign preferences = freeMarkerPortletPreferences.getPreferences({"portletSetupPortletDecoratorId": "barebone", "destination": "/search"}) />

							<div class="autofit-col autofit-col-expand">
								<#if show_header_search>
									<div class="justify-content-md-end mr-4 navbar-form" role="search">
										<@liferay.search_bar default_preferences="${preferences}" />
									</div>
								</#if>
							</div>
							<div class="autofit-col">
								<#include "${full_templates_path}/language_selector.ftl" />
							</div>
							<div class="autofit-col">
								<@liferay.user_personal_bar />
							</div>
						</div>
					</div>
				</div>

				<div class="navbar navbar-classic navbar-expand-md navbar-light pb-2 dr-nav-bar">
					<div class="container">
						<a class="${logo_css_class} align-items-center d-inline-flex d-md-none logo-xs" href="${site_default_url}" rel="nofollow">
							<img alt="<@liferay.language key="site-name" />" class="mr-2 brand-logo" height="40" src="${brand_logo}" />
							<#if show_site_name>
								<span class="sr-only"><@liferay.language key="site-name" /></span>
							</#if>
						</a>

						<#include "${full_templates_path}/navigation.ftl" />
					</div>
				</div>
			</header>
		</#if>

		<div id="goto-top"><a href="#page-top" title="Go To Top"><@liferay.language key="goto-top" /></a></div>

		<section class="${portal_content_css_class} flex-fill" id="content">
			<#include "${full_templates_path}/breadcrumbs.ftl" />

			<h2 class="sr-only" role="heading" aria-level="1">${the_title}</h2>

			<#if selectable>
				<@liferay_util["include"] page=content_include />
			<#else>
				${portletDisplay.recycle()}
				${portletDisplay.setTitle(the_title)}
				<@liferay_theme["wrap-portlet"] page="portlet.ftl">
					<@liferay_util["include"] page=content_include />
				</@>
			</#if>
		</section>

		<#if show_footer>
			<#include "${full_templates_path}/portal_footer.ftl" />
		</#if>
	</div>
</div>

<@liferay_util["include"] page=body_bottom_include />
<@liferay_util["include"] page=bottom_include />

</body>
</html>
