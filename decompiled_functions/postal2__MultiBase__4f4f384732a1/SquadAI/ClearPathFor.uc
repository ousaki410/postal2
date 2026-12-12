Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.SquadAI.ClearPathFor'
function ClearPathFor()
{
	local @NULL C;

	bForceDefer = ShouldDeferTo(C);
	B = SquadMembers;
	J0x1D:

	// End:0x15A [Loop If]
	if(__NFUN_119__(B, none))
	{
		// End:0x143
		if(__NFUN_130__(__NFUN_119__(B, C), __NFUN_119__(B.Pawn, none)))
		{
			Dir = __NFUN_216__(B.Pawn.Location, C.Pawn.Location);
			DirZ = Dir.Z;
			Dir.Z = 0.0000000;
			// End:0x143
			if(__NFUN_130__(__NFUN_176__(__NFUN_186__(Dir.Z), __NFUN_174__(B.Pawn.CollisionHeight, C.Pawn.CollisionHeight)), __NFUN_176__(__NFUN_225__(Dir), __NFUN_171__(float(8), B.Pawn.CollisionRadius))))
			{
				// End:0x12F
				if(bForceDefer)
				{
					B.ClearPathFor(C);					
				}
				else
				{
					B.CancelCampFor(C);
				}
			}
		}
		B = B.NextSquadMember;
		// [Loop Continue]
		goto J0x1D;
	}
	return bForceDefer;
	return;
}
