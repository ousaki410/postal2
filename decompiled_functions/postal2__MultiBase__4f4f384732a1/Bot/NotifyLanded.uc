Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.NotifyLanded'
function NotifyLanded()
{
	local @NULL HitNormal;

	// End:0x83
	if(__NFUN_119__(MoveTarget, none))
	{
		Vel2D = Pawn.Velocity;
		Vel2D.Z = 0.0000000;
		// End:0x83
		if(__NFUN_176__(__NFUN_219__(Vel2D, __NFUN_216__(MoveTarget.Location, Pawn.Location)), float(0)))
		{
			Pawn.Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
			MoveTimer = -1.0000000;
		}
	}
	return false;
	return;
}
