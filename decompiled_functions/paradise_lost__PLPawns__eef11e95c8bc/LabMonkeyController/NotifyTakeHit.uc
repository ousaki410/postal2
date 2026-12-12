Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.LabMonkeyController.NotifyTakeHit'
function NotifyTakeHit()
{
	local @NULL instigatedBy;

	PlayPainSound();
	// End:0x46
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(AnimalPawn(instigatedBy), none), __NFUN_114__(LabMonkey(instigatedBy), none)), __NFUN_114__(Enemy, none)))
	{
		Enemy = instigatedBy;
		SetupToAttackEnemy();
	}
	return;
}
