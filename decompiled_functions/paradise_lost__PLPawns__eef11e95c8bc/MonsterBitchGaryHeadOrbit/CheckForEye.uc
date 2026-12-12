Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitchGaryHeadOrbit.CheckForEye'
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
		if(__NFUN_119__(MonsterBitch(Owner), none))
		{
			MonsterBitch(Owner).GreatEye = BigEye;
			BigEye.BossOffset = MonsterBitch(Owner).EyeOffset;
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
