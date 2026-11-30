<#--
  Shared Emeritus Edge login layout.

  Keycloak login pages call this macro and provide the page-specific content
  through the nested "header", "form", and "info" sections. Keeping that
  contract means login, reset-password, and verification pages can share one
  branded shell while retaining Keycloak's page flow.
-->
<#macro registrationLayout bodyClass="" displayInfo=false displayMessage=true displayRequiredFields=false>
<#assign edgeCommonResourcesPath=url.resourcesPath?replace("/login/", "/common/")>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>${msg("loginTitle", (realm.displayNameHtml!''))}</title>
    <link rel="stylesheet" href="${edgeCommonResourcesPath}/css/edge-theme.css">
    <#if properties.stylesCommon?has_content>
        <#list properties.stylesCommon?split(' ') as style>
            <link rel="stylesheet" href="${url.resourcesCommonPath}/${style}">
        </#list>
    </#if>
    <#if properties.styles?has_content>
        <#list properties.styles?split(' ') as style>
            <link rel="stylesheet" href="${url.resourcesPath}/${style}">
        </#list>
    </#if>
</head>
<body class="${bodyClass}">
    <a class="edge-sr-only" href="#kc-content">${msg("edgeSkipToContent")}</a>
    <div class="edge-page">
        <aside class="edge-brand-panel" aria-label="Emeritus Edge">
            <a class="edge-brand" href="${url.loginUrl! '#'}">
                <img
                    class="edge-brand-mark"
                    src="${edgeCommonResourcesPath}/img/edge-placeholder-logo.svg"
                    alt="Emeritus Edge"
                >
                <span class="edge-brand-accent" aria-hidden="true"></span>
            </a>

            <div class="edge-brand-copy">
                <h1>${msg("edgeBrandHeadline")}</h1>
                <p>${msg("edgeBrandDescription")}</p>
            </div>

            <div class="edge-brand-steps" aria-label="Learning platform steps">
                <span class="edge-brand-step"><strong>1</strong>${msg("edgeBrandStep1")}</span>
                <span class="edge-brand-step"><strong>2</strong>${msg("edgeBrandStep2")}</span>
                <span class="edge-brand-step"><strong>3</strong>${msg("edgeBrandStep3")}</span>
            </div>
        </aside>

        <main id="kc-content" class="edge-main">
            <div id="kc-content-wrapper" class="edge-card">
                <h2 class="edge-heading"><#nested "header"></h2>

                <#if displayRequiredFields>
                    <p class="edge-help">${msg("requiredFields")}</p>
                </#if>

                <#if displayMessage && message?has_content>
                    <div class="edge-alert edge-alert--${message.type! 'info'}" role="status">
                        ${kcSanitize(message.summary)?no_esc}
                    </div>
                </#if>

                <#nested "form">

                <#if displayInfo>
                    <div class="edge-footer">
                        <#nested "info">
                    </div>
                </#if>
            </div>
        </main>
    </div>
</body>
</html>
</#macro>
