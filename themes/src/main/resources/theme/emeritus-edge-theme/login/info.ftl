<#import "template.ftl" as layout>
<@layout.registrationLayout displayMessage=false; section>
    <#if section = "header">
        <#if actionUri?has_content || pageRedirectUri?has_content>
            <span class="edge-sr-only">${msg("proceedWithAction")}</span>
        <#elseif messageHeader??>
            ${kcSanitize(msg("${messageHeader}"))?no_esc}
        <#else>
            ${kcSanitize(message.summary)?no_esc}
        </#if>
    <#elseif section = "form">
        <#-- Action tokens first render an info page with an actionUri. Redirect
             immediately so invitation and reset links go straight to the action. -->
        <#if actionUri?has_content>
            <meta http-equiv="refresh" content="0;url=${actionUri}">
            <p class="edge-sr-only">${msg("proceedWithAction")}</p>
        <#elseif pageRedirectUri?has_content>
            <#assign edgeLoginRedirectUri=pageRedirectUri>
            <#if !edgeLoginRedirectUri?ends_with("/")>
                <#assign edgeLoginRedirectUri=edgeLoginRedirectUri + "/">
            </#if>
            <meta http-equiv="refresh" content="0;url=${edgeLoginRedirectUri}login?reason=password-set">
            <p class="edge-sr-only">${kcSanitize(message.summary)?no_esc}</p>
        <#else>
            <div class="edge-instructions edge-instructions--result">
                <p>${kcSanitize(message.summary)?no_esc}</p>
            </div>

            <div class="edge-links">
                <#if skipLink??>
                <#elseif message.type == "error">
                    <a class="edge-button edge-button--green" href="${url.logoutConfirmAction}">
                        ${msg("edgeSignOutAndTryAgain")}
                    </a>
                <#elseif (client.baseUrl)?has_content>
                    <a href="${client.baseUrl}">${msg("backToApplication")}</a>
                </#if>
            </div>
        </#if>
    </#if>
</@layout.registrationLayout>
