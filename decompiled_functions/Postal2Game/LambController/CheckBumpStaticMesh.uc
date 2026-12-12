Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.CheckBumpStaticMesh'
function CheckBumpStaticMesh()
{
	local @NULL Other;

	// End:0x11B
	if(__NFUN_119__(LastBumpStaticMesh, Other))
	{
		LastBumpStaticMesh = Other;
		checkvec = __NFUN_215__(Pawn.Location, __NFUN_213__(__NFUN_174__(Pawn.CollisionRadius, float(5)), Vector(Rotation)));
		StartTrace = checkvec;
		StartTrace.Z = __NFUN_174__(checkvec.Z, Pawn.CollisionHeight);
		EndTrace = checkvec;
		__NFUN_185__(EndTrace.Z, Pawn.CollisionHeight);
		// End:0x11B
		if(__NFUN_114__(Other, __NFUN_277__(HitLoc, HitNorm, EndTrace, StartTrace, false)))
		{
			// End:0x11B
			if(__NFUN_177__(__NFUN_175__(Pawn.CollisionHeight, __NFUN_175__(Pawn.Location.Z, HitLoc.Z)), 30.0000000))
			{
				__NFUN_165__(LegMotionCaughtCount);
				// End:0x11B
				if(__NFUN_151__(LegMotionCaughtCount, int(LegMotionCaughtMax)))
				{
					NextStateAfterHangUp();
				}
			}
		}
	}
	return;
}
