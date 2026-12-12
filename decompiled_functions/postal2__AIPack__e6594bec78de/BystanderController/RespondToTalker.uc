Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.RespondToTalker'
function RespondToTalker()
{
	local @NULL Talker;

	// End:0x28
	if(__NFUN_132__(MyPawn.bIgnoresSenses, MyPawn.bIgnoresHearing))
	{
		return;
	}
	// End:0x3E
	if(__NFUN_119__(MyPawn.MyBodyFire, none))
	{
		return;
	}
	CheckForIntruder(FPSPawn(Talker), StateChange);
	// End:0x62
	if(__NFUN_154__(int(StateChange), 1))
	{
		return;
	}
	switch(TalkType)
	{
		// End:0xB0
		case 0:
			// End:0xAD
			if(__NFUN_129__(__NFUN_130__(__NFUN_151__(int(ToldGetDownCount), 2), __NFUN_178__(__NFUN_195__(), __NFUN_172__(float(ToldGetDownCount), 10.0000000)))))
			{
				ForceGetDown(Talker, AttackingShouter);
				StateChange = 1;
			}
			// End:0xDE
			break;
		// End:0xC8
		case 1:
			DonateSetup(Talker, StateChange);
			// End:0xDE
			break;
		// End:0xDB
		case 3:
			InsultResponse(Talker);
			// End:0xDE
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
