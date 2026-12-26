<!-- AdminStats -->
<table class="tbl" cellpadding="{Config::getInstance()->getCfgVal('tpadding')}" cellspacing="{Config::getInstance()->getCfgVal('tspacing')}" style="width:{Config::getInstance()->getCfgVal('twidth')}; margin:auto;">
 <tr><th class="thnorm" colspan="3"><span class="thnorm">{Language::getInstance()->getString('registrations_by_year')}</span></th></tr>
 <tr>
  <td class="kat" style="text-align:right;"><span class="kat">{Language::getInstance()->getString('number_abbr')}</span></td>
  <td class="kat" style="text-align:right;"><span class="kat">{Language::getInstance()->getString('year')}</span></td>
  <td class="kat" style="text-align:right;"><span class="kat">{Language::getInstance()->getString('count')}</span></td>
{plugin_hook hook=PlugIns::HOOK_TPL_ADMIN_STATS_REG_YEARS_TABLE_HEAD}
 </tr>{foreach $membersByRegYear as $curRegYear => $curNumber}
 <tr>
  <td class="td1" style="text-align:right;"><span class="norm">{$curNumber@iteration}</span></td>
  <td class="td2" style="text-align:right;"><span class="norm">{$curRegYear}</span></td>
  <td class="td1" style="text-align:right;"><span class="norm">{$curNumber}</span></td>
{plugin_hook hook=PlugIns::HOOK_TPL_ADMIN_STATS_REG_YEARS_TABLE_BODY}
 </tr>
{/foreach}
 <tr><th class="thnorm" colspan="3"><span class="thnorm">{Language::getInstance()->getString('posts_by_year')}</span></th></tr>
 <tr>
  <td class="kat" style="text-align:right;"><span class="kat">{Language::getInstance()->getString('number_abbr')}</span></td>
  <td class="kat" style="text-align:right;"><span class="kat">{Language::getInstance()->getString('year')}</span></td>
  <td class="kat" style="text-align:right;"><span class="kat">{Language::getInstance()->getString('count')}</span></td>
{plugin_hook hook=PlugIns::HOOK_TPL_ADMIN_STATS_POST_YEARS_TABLE_HEAD}
 </tr>{foreach $postsByYear as $curPostYear => $curNumber}
 <tr>
  <td class="td1" style="text-align:right;"><span class="norm">{$curNumber@iteration}</span></td>
  <td class="td2" style="text-align:right;"><span class="norm">{$curPostYear}</span></td>
  <td class="td1" style="text-align:right;"><span class="norm">{$curNumber}</span></td>
{plugin_hook hook=PlugIns::HOOK_TPL_ADMIN_STATS_POST_YEARS_TABLE_BODY}
 </tr>
{foreachelse}
 <tr><td class="td1" colspan="3" style="text-align:center;"><span class="norm" style="font-weight:bold;">{Language::getInstance()->getString('no_topics_available')}</span></td></tr>
{/foreach}
</table>