Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.GameObject.SetHolder'
function SetHolder()
{
	local @NULL C;

	LogTaken(C);
	Holder = MpPawn(C.Pawn);
	Holder.SpawnTime = -100000.0000000;
	HolderPRI = MpPlayerReplicationInfo(Holder.PlayerReplicationInfo);
	C.PlayerReplicationInfo.HasFlag = self;
	__NFUN_113__('Held');
	C.MoveTimer = -1.0000000;
	Holder.__NFUN_512__(2.0000000);
	// End:0xAC
	if(__NFUN_114__(FirstTouch, none))
	{
		FirstTouch = C;
	}
	i = 0;
	J0xB3:

	// End:0xE4 [Loop If]
	if(__NFUN_150__(i, Assists.Length))
	{
		// End:0xDA
		if(__NFUN_114__(Assists[i], C))
		{
			return;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xB3;
	}
	Assists.Length = __NFUN_146__(Assists.Length, 1);
	Assists[__NFUN_147__(Assists.Length, 1)] = C;
	return;
}
