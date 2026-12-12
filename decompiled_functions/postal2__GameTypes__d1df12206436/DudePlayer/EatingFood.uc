Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.EatingFood'
function EatingFood()
{
	local @NULL UseLoc;

	// End:0x135
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(FPSGameInfo(Level.Game).bIsSingleplayer)), P2GameInfoSingle(Level.Game).xManager.bEatEffect))
	{
		checkc = Pawn.GetBoneCoords('MALE01 head');
		userot.Pitch = int(Pawn.Velocity.X);
		userot.Yaw = int(Pawn.Velocity.Y);
		userot.Roll = int(Pawn.Velocity.Z);
		UseLoc = __NFUN_215__(__NFUN_215__(checkc.Origin, __NFUN_213__(float(25), Vector(Pawn.Rotation))), __NFUN_213__(float(25), __NFUN_226__(Pawn.Velocity)));
		__NFUN_278__(Class'FX.FoodCrumbsMP', Pawn,, UseLoc, userot);
	}
	return;
}
