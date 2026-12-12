Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowBossController.SaveNewAttacker'
function SaveNewAttacker()
{
	local @NULL AttackMe;

	// End:0x52
	if(__NFUN_130__(__NFUN_119__(AttackMe, none), __NFUN_114__(AWZombie(AttackMe), none)))
	{
		MyPawn.SetMood(4, 1.0000000);
		SetAttacker(AttackMe);
		DangerPos = AttackMe.Location;
	}
	return;
}
