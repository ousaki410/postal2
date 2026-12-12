Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.AdjustAround'
function AdjustAround()
{
	local @NULL Other;

	speed = __NFUN_225__(Pawn.Acceleration);
	// End:0x40
	if(__NFUN_176__(speed, __NFUN_171__(Pawn.WalkingPct, Pawn.GroundSpeed)))
	{
		return false;
	}
	// End:0x68
	if(__NFUN_181__(speed, float(0)))
	{
		VelDir = __NFUN_214__(Pawn.Acceleration, speed);
	}
	VelDir.Z = 0.0000000;
	otherdir = __NFUN_216__(Other.Location, Pawn.Location);
	otherdir.Z = 0.0000000;
	otherdir = __NFUN_226__(otherdir);
	// End:0x16A
	if(__NFUN_177__(__NFUN_219__(VelDir, otherdir), 0.8000000))
	{
		bAdjusting = true;
		SideDir.X = VelDir.Y;
		SideDir.Y = __NFUN_171__(-1.0000000, VelDir.X);
		// End:0x12A
		if(__NFUN_177__(__NFUN_219__(SideDir, otherdir), float(0)))
		{
			__NFUN_221__(SideDir, float(-1));
		}
		AdjustLoc = __NFUN_215__(Pawn.Location, __NFUN_213__(__NFUN_171__(1.5000000, Other.CollisionRadius), __NFUN_215__(__NFUN_213__(0.5000000, VelDir), SideDir)));
	}
	return;
}
