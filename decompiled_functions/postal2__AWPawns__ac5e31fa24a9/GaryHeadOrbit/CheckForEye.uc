Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.GaryHeadOrbit.CheckForEye'
function CheckForEye()
{
	local @NULL findeye;

	// End:0x4F
	foreach __NFUN_313__(bigeyeclass, findeye)
	{
		// End:0x4E
		if(__NFUN_130__(__NFUN_119__(AWBossEye(findeye), none), __NFUN_129__(AWBossEye(findeye).bDying)))
		{
			BigEye = AWBossEye(findeye);
			// End:0x4F
			break;
		}		
	}	
	// End:0xC8
	if(__NFUN_114__(BigEye, none))
	{
		BigEye = __NFUN_278__(bigeyeclass, Owner,, Owner.Location);
		// End:0xC8
		if(__NFUN_119__(AWCowBossPawn(Owner), none))
		{
			AWCowBossPawn(Owner).GreatEye = BigEye;
			BigEye.BossOffset = AWCowBossPawn(Owner).EyeOffset;
		}
	}
	// End:0xED
	if(__NFUN_119__(BigEye, none))
	{
		BigEye.HeadAdded();
		SetTarget(BigEye);
	}
	return;
}
