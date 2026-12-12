Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.DialogPhraud.FillInLines'
function FillInLines()
{
	super.FillInLines();
	Clear(lDecideToFight);
	AddTo(lDecideToFight, "AWDialog.Phraud.Phraud_NotShooting", 1);
	AddTo(lDecideToFight, "AWDialog.Phraud.Phraud_DontHaveGun", 1);
	AddTo(lDecideToFight, "AWDialog.Phraud.Phraud_CountOf3", 2);
	Clear(lDoHeroics);
	AddTo(lDoHeroics, "AWDialog.Phraud.Phraud_NotShooting", 1);
	AddTo(lDoHeroics, "AWDialog.Phraud.Phraud_DontHaveGun", 1);
	AddTo(lDoHeroics, "AWDialog.Phraud.Phraud_CountOf3", 2);
	AddTo(lDoHeroics, "WMaleDialog.wm_youthinkimscared", 3);
	Clear(lGotHit);
	AddTo(lGotHit, "AWDialog.Phraud.Phraud_Help", 1);
	AddTo(lGotHit, "WMaleDialog.wm_argh", 1);
	AddTo(lGotHit, "WMaleDialog.wm_ow", 1);
	AddTo(lGotHit, "WMaleDialog.wm_shit", 2);
	AddTo(lGotHit, "WMaleDialog.wm_aghk", 2);
	AddTo(lGotHit, "WMaleDialog.wm_gak", 3);
	Clear(lAttacked);
	AddTo(lAttacked, "AWDialog.Phraud.Phraud_Help", 1);
	AddTo(lAttacked, "WMaleDialog.wm_ow", 1);
	AddTo(lAttacked, "WMaleDialog.wm_shit", 2);
	AddTo(lAttacked, "WMaleDialog.wm_aghk", 2);
	AddTo(lAttacked, "WMaleDialog.wm_gak", 3);
	Clear(lTrashTalk);
	AddTo(lTrashTalk, "AWDialog.Phraud.Phraud_DontHaveGun", 1);
	AddTo(lTrashTalk, "AWDialog.Phraud.Phraud_CountOf3", 1);
	AddTo(lTrashTalk, "AWDialog.Phraud.Phraud_NotShooting", 2);
	AddTo(lTrashTalk, "AWDialog.Phraud.Phraud_Promise", 2);
	Clear(lWhileFighting);
	AddTo(lWhileFighting, "AWDialog.Phraud.Phraud_NotShooting", 1);
	AddTo(lWhileFighting, "AWDialog.Phraud.Phraud_DontHaveGun", 1);
	AddTo(lWhileFighting, "AWDialog.Phraud.Phraud_Promise", 2);
	AddTo(lWhileFighting, "AWDialog.Phraud.Phraud_CountOf3", 2);
	return;
}
