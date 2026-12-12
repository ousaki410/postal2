Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.ProtestorInfo.DisruptGroup'
singular function DisruptGroup()
{
	local @NULL TellerCont;

	pcont = PersonController(TellerCont);
	// End:0x29
	if(__NFUN_114__(Attacker, none))
	{
		Attacker = InterestPawn;		
	}
	else
	{
		// End:0x3F
		if(__NFUN_114__(InterestPawn, none))
		{
			InterestPawn = Attacker;
		}
	}
	// End:0x4C
	if(__NFUN_114__(Attacker, none))
	{
		return;
	}
	LambCheck = LambController(TellerCont);
	// End:0x77
	if(__NFUN_119__(LambCheck, none))
	{
		LambCheck.MyProtestInfo = none;
	}
	i = 0;
	J0x7E:

	// End:0xFC [Loop If]
	if(__NFUN_150__(i, PawnList.Length))
	{
		checkpawn = PawnList[i];
		LambCheck = LambController(checkpawn.Controller);
		// End:0xF2
		if(__NFUN_119__(LambCheck, none))
		{
			LambCheck.MyProtestInfo = none;
			LambCheck.ProtestingDisrupted(Attacker, InterestPawn, bKnowAttacker);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x7E;
	}
	// End:0x141
	foreach __NFUN_313__(Class'Postal2Game.ProtestorInfo', Pinfo, Tag)
	{
		// End:0x140
		if(__NFUN_119__(Pinfo, self))
		{
			Pinfo.DisruptGroup(TellerCont, Attacker, InterestPawn, bKnowAttacker);
		}		
	}	
	EndAllAudio();
	__NFUN_279__();
	return;
}
