Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.TravelPostAccept'
event TravelPostAccept()
{
	local @NULL Loc;

	// End:0x31
	if(__NFUN_152__(MyPawn.Health, 0))
	{
		MyPawn.Health = MyPawn.default.Health;
	}
	tpad = TelepadWeCameFrom(MyPawn.Location);
	// End:0x8C
	if(__NFUN_130__(__NFUN_119__(tpad, none), __NFUN_119__(tpad.TMarker, none)))
	{
		UseLoc = tpad.TMarker.Location;		
	}
	else
	{
		UseLoc = MyPawn.Location;
	}
	Loc = MyPawn.FindBestLocAfterTeleport(UseLoc, UseLoc, MyPawn.CollisionHeight);
	MyPawn.__NFUN_267__(Loc);
	// End:0x119
	if(__NFUN_119__(P2GameInfoSingle(Level.Game), none))
	{
		P2GameInfoSingle(Level.Game).PostTravel(MyPawn);
	}
	P2GameInfoSingle(Level.Game).BaseMod.ModifyPlayer(Pawn);
	// End:0x1BB
	if(__NFUN_132__(__NFUN_114__(P2GameInfoSingle(Level.Game), none), __NFUN_129__(P2GameInfoSingle(Level.Game).bLoadedSavedGame)))
	{
		MyPawn.AddDefaultInventory();
		P2GameInfoSingle(Level.Game).BaseMod.ModifyPlayerInventory(Pawn);
	}
	i = 0;
	J0x1C2:

	// End:0x21E [Loop If]
	if(__NFUN_150__(i, Player.LocalInteractions.Length))
	{
		screen = P2Screen(Player.LocalInteractions[i]);
		// End:0x214
		if(__NFUN_119__(screen, none))
		{
			screen.PostTravel();
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x1C2;
	}
	// End:0x22F
	if(__NFUN_281__('PlayerPrepSave'))
	{
		ExitPrepToSave();
	}
	// End:0x26F
	if(__NFUN_114__(MyPawn.MyUrethra, none))
	{
		__NFUN_232__(__NFUN_112__("I'm a p2pawn and I have no urethra ", string(self)));
	}
	ChangeAllWeaponSpeeds(1.0000000);
	bIsCool = false;
	return;
}
