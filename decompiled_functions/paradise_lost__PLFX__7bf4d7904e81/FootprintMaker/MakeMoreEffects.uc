Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:754 Names Offset:64 Exports Count:603 Exports Offset:167208 Imports Count:315 Imports Offset:164446
GUID:CB346BEE48D661248F5864B94904ABA7
Generations Count:1
Performing command: 'obj decompile PLFX.FootprintMaker.MakeMoreEffects'
simulated function MakeMoreEffects()
{
	local @NULL newRot;

	// End:0xE7
	if(__NFUN_119__(mysplatclass, none))
	{
		TraceStart = Location;
		TraceEnd = __NFUN_215__(TraceStart, vect(0.0000000, 0.0000000, -99999.0000000));
		// End:0xE7
		if(__NFUN_119__(__NFUN_277__(HitLocation, HitNormal, TraceEnd, TraceStart), none))
		{
			newRot = Rotator(HitNormal);
			newRot.Yaw = int(__NFUN_174__(float(Rotation.Yaw), YawDiff));
			__NFUN_162__(newRot.Pitch, 32768);
			XAxis = Rotation;
			__NFUN_161__(XAxis.Yaw, 16384);
			newloc = Location;
			__NFUN_223__(newloc, __NFUN_212__(__NFUN_226__(Vector(XAxis)), XDiff));
			Spawned = __NFUN_278__(mysplatclass, Owner,, newloc, newRot);
		}
	}
	return;
}
