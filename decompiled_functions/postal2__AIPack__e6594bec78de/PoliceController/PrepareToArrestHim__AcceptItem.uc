Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.PrepareToArrestHim.AcceptItem'
function AcceptItem()
{
	local @NULL Payer;

	// End:0x44
	if(__NFUN_114__(P2Player(Payer.Controller).InterestPawn, MyPawn))
	{
		P2Player(Payer.Controller).InterestPawn = none;
	}
	// End:0x5A
	if(__NFUN_129__(MyPawn.bTeamLeader))
	{
		return false;
	}
	// End:0x65
	if(bIgnoreFutureBribes)
	{
		return false;
	}
	// End:0x13B
	if(__NFUN_130__(__NFUN_114__(Payer, Attacker), __NFUN_114__(thisitem.Class, Class'Inventory.MoneyInv')))
	{
		bIgnoreFutureBribes = bRejectedBribe;
		// End:0x132
		if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bRejectedBribe), __NFUN_129__(OtherCopsAround())), __NFUN_179__(FullAmount, float(100))))
		{
			AmountTaken = FullAmount;
			__NFUN_113__('AcceptedBribe');
			// End:0x12D
			if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
			{
				PlayerController(Payer.Controller).GetEntryLevel().EvaluateAchievement(PlayerController(Payer.Controller), 'CopBribery');
			}
			return true;			
		}
		else
		{
			__NFUN_113__('RejectedBribe');
			return false;
		}
	}
	return;
}
