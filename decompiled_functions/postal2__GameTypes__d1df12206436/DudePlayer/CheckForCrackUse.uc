Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.CheckForCrackUse'
function CheckForCrackUse()
{
	local float TimePassed;

	// End:0x1D
	if(__NFUN_178__(P2Pawn(Pawn).CrackAddictionTime, float(0)))
	{
		return;
	}
	OldTime = P2Pawn(Pawn).CrackAddictionTime;
	__NFUN_185__(P2Pawn(Pawn).CrackAddictionTime, TimePassed);
	// End:0x117
	if(__NFUN_179__(OldTime, float(CrackHintTimes[0])))
	{
		i = 0;
		J0x6A:

		// End:0x114 [Loop If]
		if(__NFUN_150__(i, 3))
		{
			// End:0x10A
			if(__NFUN_130__(__NFUN_178__(P2Pawn(Pawn).CrackAddictionTime, float(CrackHintTimes[i])), __NFUN_177__(OldTime, float(CrackHintTimes[i]))))
			{
				P2Pawn(Pawn).Say(P2Pawn(Pawn).myDialog.lDude_NeedMoreCrackHealth);
				SwitchToThisPowerup(int(Class'Inventory.CrackInv'.default.InventoryGroup), int(Class'Inventory.CrackInv'.default.GroupOffset));
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x6A;
		}		
	}
	else
	{
		// End:0x1D4
		if(__NFUN_178__(P2Pawn(Pawn).CrackAddictionTime, float(0)))
		{
			// End:0x163
			if(P2GameInfo(Level.Game).InVeteranMode())
			{
				CrackDamagePercentage = __NFUN_171__(default.CrackDamagePercentage, float(3));
			}
			P2Pawn(Pawn).CrackAddictionTime = 0.0000000;
			P2Pawn(Pawn).TakeDamage(int(__NFUN_171__(CrackDamagePercentage, float(Pawn.Health))), MyPawn, Pawn.Location, vect(0.0000000, 0.0000000, 0.0000000), Class'BaseFX.CrackSmokingDamage');
			ResetHeart();
		}
	}
	return;
}
