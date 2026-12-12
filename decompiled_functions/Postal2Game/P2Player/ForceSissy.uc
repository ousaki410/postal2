Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.ForceSissy'
exec function ForceSissy()
{
	local @NULL PSG;

	PSG = P2GameInfoSingle(Level.Game);
	// End:0xBA
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(PSG.InLudicrousMode(), PSG.InMasochistMode()), PSG.InVeteranMode()), __NFUN_129__(PSG.InCustomMode())))
	{
		SayTime = __NFUN_174__(MyPawn.Say(MyPawn.myDialog.lDude_GottaBeKidding), 0.5000000);
		__NFUN_280__(SayTime, false);
		bStillTalking = true;
		ClientMessage(SissyOffText);
		return;
	}
	// End:0x188
	if(__NFUN_119__(PSG, none))
	{
		// End:0x128
		if(__NFUN_129__(PSG.bAllowCManager))
		{
			SayTime = __NFUN_174__(MyPawn.Say(MyPawn.myDialog.lDude_PlayerSissy), 0.5000000);
			__NFUN_280__(SayTime, false);
			bStillTalking = true;
			ClientMessage(CheatsOnText);
		}
		PSG.bAllowCManager = true;
		ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "Postal2Game.P2GameInfoSingle bAllowCManager"), string(PSG.bAllowCManager)));
	}
	return;
}
