Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.DiveKickUpdate'
function DiveKickUpdate()
{
	local int i;

	PlayAnimInfo(DiveKickLoopAnim, DiveKickBlendTime);
	i = 0;
	J0x17:

	// End:0xAC [Loop If]
	if(__NFUN_150__(i, DashCollisionChecks.Length))
	{
		StartTrace = __NFUN_215__(Pawn.Location, Class'Postal2Extras.P2EMath'.static.GetOffset(Pawn.Rotation, DiveKickCollisionChecks[i]));
		EndTrace = __NFUN_215__(StartTrace, __NFUN_212__(Vector(Pawn.Rotation), DiveKickCollisionCheckDist));
		// End:0xA2
		if(__NFUN_129__(__NFUN_548__(EndTrace, StartTrace)))
		{
			__NFUN_113__('DiveKickWallHit');
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x17;
	}
	return;
}
