Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.BotAdvanced.PlayBotMoan'
function PlayBotMoan()
{
	local byte MoanType;

	// End:0x31
	if(__NFUN_132__(__NFUN_114__(P2Pawn(Pawn), none), __NFUN_114__(P2Pawn(Pawn).myDialog, none)))
	{
		return 0.0000000;
	}
	usepawn = P2Pawn(Pawn);
	switch(MoanType)
	{
		// End:0x87
		case 0:
			fSayTime = __NFUN_174__(usepawn.Say(usepawn.myDialog.lGotHit), __NFUN_171__(0.1000000, __NFUN_195__()));
			// End:0xD0
			break;
		// End:0xCA
		case 1:
			BotMoanFiringTime = __NFUN_171__(default.BotMoanFiringTime, __NFUN_195__());
			fSayTime = usepawn.Say(usepawn.myDialog.lGetDownMP);
			// End:0xD0
			break;
		// End:0xFFFF
		default:
			// End:0xD0
			break;
			break;
	}
	return fSayTime;
	return;
}
