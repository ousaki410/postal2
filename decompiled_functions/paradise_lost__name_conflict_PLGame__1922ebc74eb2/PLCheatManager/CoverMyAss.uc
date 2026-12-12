Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.PLCheatManager.CoverMyAss'
exec function CoverMyAss()
{
	local @NULL partweap;

	// End:0x1A
	if(__NFUN_129__(RecordCheater("CoverMyAss", false)))
	{
		return;
	}
	partweap = PartnerRadioWeapon(P2Pawn(Outer.Pawn).CreateInventoryByClass(Class'PLPawns.PartnerRadioWeapon', bCreatedNow));
	// End:0x91
	if(__NFUN_132__(__NFUN_114__(partweap, none), __NFUN_154__(int(bCreatedNow), 0)))
	{
		DudePlayer(Outer).MyPawn.__NFUN_264__(WrongItemSound[__NFUN_167__(WrongItemSound.Length)]);		
	}
	else
	{
		P2Player(Outer).CommentOnCheating();
		i = 0;
		J0xAC:

		// End:0xDD [Loop If]
		if(__NFUN_150__(i, PossiblePartners.Length))
		{
			__NFUN_184__(MaxWeight, PossiblePartners[i].Weight);
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0xAC;
		}
		Seed = __NFUN_171__(__NFUN_195__(), MaxWeight);
		i = 0;
		J0xF3:

		// End:0x155 [Loop If]
		if(__NFUN_150__(i, PossiblePartners.Length))
		{
			__NFUN_185__(MaxWeight, PossiblePartners[i].Weight);
			// End:0x14B
			if(__NFUN_179__(Seed, MaxWeight))
			{
				partweap.PartnerClass = PossiblePartners[i].PawnClass;
				// [Explicit Break]
				goto J0x155;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0xF3;
		}
	}
	J0x155:

	return;
}
