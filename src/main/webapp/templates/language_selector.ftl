<#assign cur_language_id = theme_display.getLanguageId() />
<#assign language_redirect = theme_display.getURLCurrent()?url('UTF-8') />
<#assign site_languages = [
	{"id": "en_US", "label": "English", "lang": "en"},
	{"id": "zh_CN", "label": "中文", "lang": "zh-CN"}
] />

<nav id="languages" class="language-links" aria-label="Language">
	<#list site_languages as site_language>
		<#if site_language.id == cur_language_id>
			<span class="language-link active" lang="${site_language.lang}" aria-current="true">${site_language.label}</span>
		<#else>
			<a class="language-link" lang="${site_language.lang}" hreflang="${site_language.lang}"
				href="/c/portal/update_language?p_l_id=${theme_display.getPlid()}&amp;redirect=${language_redirect}&amp;languageId=${site_language.id}">${site_language.label}</a>
		</#if>
		<#sep><span class="language-separator" aria-hidden="true">|</span></#sep>
	</#list>
</nav>
