Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.MiniNukeExplosion.BlowOffHeadAndLimbs'
function BlowOffHeadAndLimbs()
{
	local @NULL BlowOffPawn;

	// End:0x3D
	if(__NFUN_130__(__NFUN_119__(P2Player(BlowOffPawn.Controller), none), P2Player(BlowOffPawn.Controller).bGodMode))
	{
		return;
	}
	// End:0xB4
	if(__NFUN_130__(BlowOffPawn.bHasHead, __NFUN_119__(BlowOffPawn.myHead, none)))
	{
		BlowOffPawn.PopOffHead(BlowOffPawn.Location, Momentum);
		BlowOffPawn.__NFUN_264__(BlowOffPawn.BladeCleaveNeckSound,,,,, BlowOffPawn.GetRandPitch());
	}
	i = 0;
	J0xBB:

	// End:0x120 [Loop If]
	if(__NFUN_150__(i, BlowOffPawn.SeverBone.Length))
	{
		// End:0x114
		if(__NFUN_154__(int(BlowOffPawn.BoneArr[i]), 1))
		{
			CutThisLimb(BlowOffPawn, instigatedBy, i, Momentum, 0.0000000, 0.0000000);
		}
		__NFUN_161__(i, 2);
		// [Loop Continue]
		goto J0xBB;
	}
	return;
}
