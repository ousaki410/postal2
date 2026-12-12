Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.Sissy'
exec function Sissy()
{
	local @NULL PSG;

	PSG = P2GameInfoSingle(Level.Game);
	// End:0xDA
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(PSG.InLudicrousMode(), PSG.InMasochistMode()), PSG.InVeteranMode()), __NFUN_129__(PSG.InCustomMode())), __NFUN_129__(PSG.GetPlayer().DebugEnabled())))
	{
		SayTime = __NFUN_174__(MyPawn.Say(MyPawn.myDialog.lDude_GottaBeKidding), 0.5000000);
		__NFUN_280__(SayTime, false);
		bStillTalking = true;
		ClientMessage(SissyOffText);
		return;
	}
	// End:0x1F3
	if(__NFUN_119__(PSG, none))
	{
		// End:0x114
		if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
		{
			GetEntryLevel().EvaluateAchievement(self, 'Sissy');
		}
		PSG.bAllowCManager = __NFUN_129__(PSG.bAllowCManager);
		ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "Postal2Game.P2GameInfoSingle bAllowCManager"), string(PSG.bAllowCManager)));
		// End:0x1E8
		if(PSG.bAllowCManager)
		{
			SayTime = __NFUN_174__(MyPawn.Say(MyPawn.myDialog.lDude_PlayerSissy), 0.5000000);
			__NFUN_280__(SayTime, false);
			bStillTalking = true;
			ClientMessage(CheatsOnText);			
		}
		else
		{
			ClientMessage(CheatsOffText);
		}
	}
	return;
}
