{**
 * plugins/themes/gcassTheme/templates/frontend/pages/submissions.tpl
 *
 * 1.2.2: copy of the OJS 3.5.0-5 submissions page (app + core templates) with
 *  - "Autorské práva a licencia" / "Copyright and licence" instead of "Oznámenie o copyrightu",
 *    plus the CC BY-NC-ND 4.0 licence line,
 *  - "Ochrana osobných údajov" with a short note and a link to the full statement (about/privacy).
 *}
{capture assign="submissionChecklistAfterContent"}
    {foreach from=$sections item="section"}
        {if $section->getLocalizedPolicy()}
            <div class="section_policy">
                <h2>{$section->getLocalizedTitle()|escape}</h2>
                {$section->getLocalizedPolicy()}
                {if $isUserLoggedIn}
                    {capture assign="sectionSubmissionUrl"}{url page="submission" sectionId=$section->getId()}{/capture}
                    <p>
                        {translate key="about.onlineSubmissions.submitToSection" name=$section->getLocalizedTitle()|escape url=$sectionSubmissionUrl}
                    </p>
                {/if}
            </div>
        {/if}
    {/foreach}
{/capture}

{include file="frontend/components/header.tpl" pageTitle="about.submissions"}

<div class="page page_submissions">
	{include file="frontend/components/breadcrumbs.tpl" currentTitleKey="about.submissions"}
	<h1>
		{translate key="about.submissions"}
	</h1>

	<div class="cmp_notification">
		{if $sections|@count == 0 || $currentContext->getData('disableSubmissions')}
			{translate key="author.submit.notAccepting"}
		{else}
			{if $isUserLoggedIn}
				{capture assign="newSubmission"}<a href="{url page="submission"}">{translate key="about.onlineSubmissions.newSubmission"}</a>{/capture}
				{capture assign="viewSubmissions"}<a href="{url page="submissions"}">{translate key="about.onlineSubmissions.viewSubmissions"}</a>{/capture}
				{translate key="about.onlineSubmissions.submissionActions" newSubmission=$newSubmission viewSubmissions=$viewSubmissions}
			{else}
				{capture assign="login"}<a href="{url page="login"}">{translate key="about.onlineSubmissions.login"}</a>{/capture}
				{capture assign="register"}<a href="{url page="user" op="register"}">{translate key="about.onlineSubmissions.register"}</a>{/capture}
				{translate key="about.onlineSubmissions.registrationRequired" login=$login register=$register}
			{/if}
		{/if}
	</div>

	{if $currentContext->getLocalizedData('authorGuidelines')}
	<div class="author_guidelines" id="authorGuidelines">
		<h2>
			{translate key="about.authorGuidelines"}
			{include file="frontend/components/editLink.tpl" page="management" op="settings" path="workflow" anchor="submission/instructions" sectionTitleKey="about.authorGuidelines"}
		</h2>
		{$currentContext->getLocalizedData('authorGuidelines')}
	</div>
	{/if}

	{if $submissionChecklist}
		<div class="submission_checklist">
			<h2>
				{translate key="about.submissionPreparationChecklist"}
				{include file="frontend/components/editLink.tpl" page="management" op="settings" path="workflow" anchor="submission/instructions" sectionTitleKey="about.submissionPreparationChecklist"}
			</h2>
			{$submissionChecklist}
		</div>
	{/if}

	{if isset($submissionChecklistAfterContent)}
		{$submissionChecklistAfterContent}
	{/if}

	{if $currentContext->getLocalizedData('copyrightNotice')}
		<div class="copyright_notice">
			<h2>
				{translate key="plugins.themes.gcass.copyrightTitle"}
				{include file="frontend/components/editLink.tpl" page="management" op="settings" path="workflow" anchor="submission/instructions" sectionTitleKey="plugins.themes.gcass.copyrightTitle"}
			</h2>
			{$currentContext->getLocalizedData('copyrightNotice')}
			{if $currentContext->getData('licenseUrl')|regex_replace:'#.*by-nc-nd/4\.0.*#':'GC_CC' == 'GC_CC'}
				<p class="gc-licence-line">
					<a class="gc-cc-badge" href="{$currentContext->getData('licenseUrl')|escape}" rel="license"><img src="https://licensebuttons.net/l/by-nc-nd/4.0/88x31.png" alt="CC BY-NC-ND 4.0" width="88" height="31"></a>
					<span>{translate key="plugins.themes.gcass.copyrightLicence"} <a href="{url page="otvoreny-pristup"}">{translate key="plugins.themes.gcass.oa.more"}</a></span>
				</p>
			{/if}
		</div>
	{/if}

	{if $currentContext->getLocalizedData('privacyStatement')}
	<div class="privacy_statement" id="privacyStatement">
		<h2>
			{translate key="plugins.themes.gcass.privacyTitle"}
			{include file="frontend/components/editLink.tpl" page="management" op="settings" path="website" anchor="setup/privacy" sectionTitleKey="plugins.themes.gcass.privacyTitle"}
		</h2>
		<p>{translate key="plugins.themes.gcass.privacyShort"} <a href="{url page="about" op="privacy"}">{translate key="plugins.themes.gcass.privacyMore"} <span aria-hidden="true">→</span></a></p>
	</div>
	{/if}

</div><!-- .page -->

{include file="frontend/components/footer.tpl"}
