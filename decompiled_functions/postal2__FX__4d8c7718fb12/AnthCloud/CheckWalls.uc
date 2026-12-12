Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.AnthCloud.CheckWalls'
function CheckWalls()
{
	local @NULL newhit;

	OldAcc = vect(0.0000000, 0.0000000, 0.0000000);
	vdist = __NFUN_225__(Velocity);
	// End:0xB5
	if(__NFUN_177__(vdist, float(0)))
	{
		colpt1 = CollisionLocation;
		colpt2 = __NFUN_213__(float(5), Velocity);
		__NFUN_223__(colpt2, CollisionLocation);
		// End:0x99
		if(__NFUN_119__(__NFUN_277__(newhit, newnormal, colpt2, colpt1, false), none))
		{
			Velocity = __NFUN_216__(Velocity, __NFUN_212__(__NFUN_213__(float(2), newnormal), __NFUN_219__(Velocity, newnormal)));
		}
		__NFUN_223__(MainAcc, NewAcc);
		ApplyWindEffects(NewAcc, OldAcc);
	}
	return;
}
