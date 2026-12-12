Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.Possess'
function Possess()
{
	local @NULL aPawn;

	super.Possess(aPawn);
	MyPawn = P2MoCapPawn(Pawn);
	// End:0x56
	if(__NFUN_114__(MyPawn, none))
	{
		__NFUN_232__("P2Player.Possess(): Error! MyPawn is None");		
	}
	else
	{
		SetHeartBeatBasedOnHealth();
	}
	MyPawn.TimeTillStasis = 0.0000000;
	MyPawn.StartTimeTillStasis = 0.0000000;
	MyPawn.bAllowStasis = false;
	MyPawn.bPlayer = true;
	MyPawn.bKeepForMovie = true;
	Pawn.__NFUN_262__(true, true, true);
	MyPawn.myHead.LODBias = 1.5000000;
	// End:0x162
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Pawn.Weapon, none), __NFUN_129__(Pawn.Weapon.bDeleteMe)), __NFUN_254__(Pawn.Weapon.__NFUN_284__(), Pawn.Weapon.Tag)))
	{
		Pawn.Weapon.__NFUN_113__('Idle');
	}
	StuckCheckRadius = 2048.0000000;
	SetupCatnipUseage(CatnipUseTime);
	SetupDualWielding(DualWieldUseTime);
	SetupScreens();
	// End:0x1E7
	if(__NFUN_130__(__NFUN_154__(int(Role), int(ROLE_Authority)), __NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(FPSGameInfo(Level.Game).bIsSingleplayer))))
	{
		P2Pawn(Pawn).PlayerStartingFinished();
	}
	return;
}
