<?php
/**
 * Displays forum statistics.
 *
 * @author Christoph Jahn <chris@tritanium-scripts.com>
 * @copyright Copyright (c) 2026 Tritanium Scripts
 * @license http://creativecommons.org/licenses/by-nc-sa/3.0/ Creative Commons 3.0 by-nc-sa
 * @package TBB1
 */
class AdminStats extends PublicModule
{
    use Singleton;

    /**
     * Displays various statistic values.
     */
    public function publicCall(): void
    {
        Functions::accessAdminPanel();
        NavBar::getInstance()->addElement(Language::getInstance()->getString('statistics'), INDEXFILE . '?faction=adminStats' . SID_AMPER);
        if(!isset($_SESSION['membersByRegYear']))
        {
            $membersByRegYear = [];
            foreach(Functions::glob(DATAPATH . 'members/[!0t]*.xbb') as $curMember)
            {
                $curRegYear = intval(substr(Functions::file($curMember, null, null, false)[6], 0, 4));
                $membersByRegYear[$curRegYear] ??= 0;
                $membersByRegYear[$curRegYear]++;
            }
            arsort($membersByRegYear, SORT_NUMERIC);
            //Cache into session
            $_SESSION['membersByRegYear'] = $membersByRegYear;
        }
        if(!isset($_SESSION['postsByYear']))
        {
            $postsByYear = [];
            foreach(array_map(fn($forum) => current(Functions::explodeByTab($forum)), Functions::file('vars/foren.var', FILE_IGNORE_NEW_LINES | FILE_SKIP_EMPTY_LINES)) as $curForumID)
            {
                $curTopicIndex = Functions::file('foren/' . $curForumID . '-threads.xbb') ?: [];
                foreach($curTopicIndex as $curTopicID)
                {
                    $curTopicFile = Functions::file('foren/' . $curForumID . '-' . $curTopicID . '.xbb');
                    $curTopicData = Functions::explodeByTab(array_shift($curTopicFile));
                    if($curTopicData[0] == 'm')
                        continue;
                    foreach($curTopicFile as $curPost)
                    {
                        $curPostYear = intval(substr(Functions::explodeByTab($curPost)[2], 0, 4));
                        $postsByYear[$curPostYear] ??= 0;
                        $postsByYear[$curPostYear]++;
                    }
                }
            }
            arsort($postsByYear, SORT_NUMERIC);
            //Cache into session
            $_SESSION['postsByYear'] = $postsByYear;
        }
        PlugIns::getInstance()->callHook(PlugIns::HOOK_ADMIN_STATS);
        Template::getInstance()->printPage('AdminStats', ['membersByRegYear' => $_SESSION['membersByRegYear'],
            'postsByYear' => $_SESSION['postsByYear']]);
    }
}
?>