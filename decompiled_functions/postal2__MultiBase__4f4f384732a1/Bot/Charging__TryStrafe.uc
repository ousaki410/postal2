Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.Charging.TryStrafe'
function TryStrafe()
{
	local @NULL SideDir;

	Extent = Pawn.GetCollisionExtent();
	HitActor = __NFUN_277__(HitLocation, HitNormal, __NFUN_215__(Pawn.Location, __NFUN_213__(float(200), SideDir)), Pawn.Location, false, Extent);
	// End:0xB2
	if(__NFUN_119__(HitActor, none))
	{
		__NFUN_221__(SideDir, float(-1));
		HitActor = __NFUN_277__(HitLocation, HitNormal, __NFUN_215__(Pawn.Location, __NFUN_213__(float(200), SideDir)), Pawn.Location, false, Extent);
	}
	// End:0xBF
	if(__NFUN_119__(HitActor, none))
	{
		return false;
	}
	// End:0x14A
	if(__NFUN_154__(int(Pawn.Physics), int(1)))
	{
		HitActor = __NFUN_277__(HitLocation, HitNormal, __NFUN_216__(__NFUN_215__(Pawn.Location, __NFUN_213__(float(200), SideDir)), __NFUN_213__(35.0000000, vect(0.0000000, 0.0000000, 1.0000000))), __NFUN_215__(Pawn.Location, __NFUN_213__(float(200), SideDir)), false, Extent);
		// End:0x14A
		if(__NFUN_114__(HitActor, none))
		{
			return false;
		}
	}
	Destination = __NFUN_215__(Pawn.Location, __NFUN_213__(float(__NFUN_144__(2, 200)), SideDir));
	__NFUN_113__('TacticalMove', 'DoStrafeMove');
	return true;
	return;
}
