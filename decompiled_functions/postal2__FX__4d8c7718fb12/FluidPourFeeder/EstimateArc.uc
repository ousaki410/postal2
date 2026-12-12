Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidPourFeeder.EstimateArc'
function EstimateArc()
{
	local int i;

	usetime = SpawnDripTime;
	useacc = Emitters[0].Acceleration;
	used = __NFUN_212__(CollisionVelocity, usetime);
	i = 0;
	J0x3A:

	// End:0x128 [Loop If]
	if(__NFUN_150__(i, ArcPos.Length))
	{
		timesqr = __NFUN_171__(usetime, usetime);
		// End:0x89
		if(__NFUN_151__(i, 0))
		{
			__NFUN_223__(used, __NFUN_216__(ArcPos[i], ArcPos[__NFUN_147__(i, 1)]));
		}
		usedir = __NFUN_296__(__NFUN_226__(CollisionVelocity), __NFUN_296__(CollisionVelocity, CollisionVelocity));
		usedir = __NFUN_215__(usedir, __NFUN_296__(useacc, used));
		ArcVel[i] = __NFUN_213__(__NFUN_193__(__NFUN_225__(usedir)), __NFUN_226__(usedir));
		ArcPos[i] = __NFUN_215__(__NFUN_215__(CollisionStart, __NFUN_212__(CollisionVelocity, usetime)), __NFUN_212__(__NFUN_213__(0.5000000, useacc), timesqr));
		__NFUN_184__(usetime, SpawnDripTime);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x3A;
	}
	LastArcIndex = 0;
	return;
}
