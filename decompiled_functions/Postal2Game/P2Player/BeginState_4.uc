Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.Dead.BeginState'
function BeginState()
{
	// End:0x1A
	if(__NFUN_176__(CameraDist, 3.0000000))
	{
		CameraDist = 3.0000000;
	}
	super.BeginState();
	ResetFOV();
	bGodMode = false;
	myHUD.bHideHUD = false;
	// End:0x7A
	if(__NFUN_119__(P2GameInfoSingle(Level.Game), none))
	{
		P2GameInfoSingle(Level.Game).SetGameSpeedNoSave(1.0000000);
	}
	// End:0xBE
	if(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(FPSGameInfo(Level.Game).bIsSingleplayer)))
	{
		__NFUN_280__(2.0000000, true);		
	}
	else
	{
		__NFUN_280__(0.5000000, true);
	}
	// End:0xF8
	if(FPSGameInfo(Level.Game).bIsSingleplayer)
	{
		TriggerEvent('PlayerDied', self, MyPawn);
	}
	return;
}
