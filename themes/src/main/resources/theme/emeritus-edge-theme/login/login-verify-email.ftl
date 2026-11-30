<#import "template.ftl" as layout>
<@layout.registrationLayout displayMessage=false displayInfo=false; section>
    <#if section = "header">
        ${msg("emailVerifyTitle")}
    <#elseif section = "form">
        <div class="edge-instructions">
            <p>${msg("emailVerifyInstruction1", user.email)}</p>
            <p>${msg("emailVerifyInstruction2")}</p>
        </div>

        <#if url.loginAction?has_content>
            <form id="kc-verify-email-form" class="edge-form" action="${url.loginAction}" method="post">
                <button id="kc-verify-email" class="edge-button edge-button--green" type="submit">
                    ${msg("doClickHere")}
                </button>
            </form>
        </#if>
    </#if>
</@layout.registrationLayout>
