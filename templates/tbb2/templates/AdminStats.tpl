{include file='AdminMenu.tpl'}
<!-- AdminStats -->
<table class="tableStd" cellpadding="{Config::getInstance()->getCfgVal('tpadding')}" cellspacing="{Config::getInstance()->getCfgVal('tspacing')}" style="width:100%;">
 <tr><th class="cellTitle" colspan="5"><span class="fontTitle">{Language::getInstance()->getString('registrations_by_year')}</span></th></tr>
 <tr>
  <td class="cellCat" style="text-align:right;"><span class="fontCat">{Language::getInstance()->getString('number_abbr')}</span></td>
  <td class="cellCat" style="text-align:right;"><span class="fontCat">{Language::getInstance()->getString('year')}</span></td>
  <td class="cellCat" style="text-align:right;"><span class="fontCat">{Language::getInstance()->getString('count')}</span></td>
{plugin_hook hook=PlugIns::HOOK_TPL_ADMIN_STATS_REG_YEARS_TABLE_HEAD}
 </tr>{foreach $membersByRegYear as $curRegYear => $curNumber}
 <tr>
  <td class="cellStd" style="text-align:right;"><span class="fontNorm">{$curNumber@iteration}</span></td>
  <td class="cellAlt" style="text-align:right;"><span class="fontNorm">{$curRegYear}</span></td>
  <td class="cellStd" style="text-align:right;"><span class="fontNorm">{$curNumber}</span></td>
{plugin_hook hook=PlugIns::HOOK_TPL_ADMIN_STATS_REG_YEARS_TABLE_BODY}
 </tr>
{/foreach}
</table>
{include file='AdminMenuTail.tpl'}