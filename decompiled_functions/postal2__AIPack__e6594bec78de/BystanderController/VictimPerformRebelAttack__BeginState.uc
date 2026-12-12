Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.VictimPerformRebelAttack.BeginState'
function BeginState()
{
	local @NULL p2weap;

	super.BeginState();
	SwitchToBestWeapon();
	p2weap = P2Weapon(MyPawn.Weapon);
	// End:0x7C
	if(__NFUN_151__(int(p2weap.ViolenceRank), 0))
	{
		MyPawn.bHasViolentWeapon = true;
		MyPawn.ShouldCrouch(false);
		Say(MyPawn.myDialog.lDecideToFight);		
	}
	else
	{
		__NFUN_113__('PerformBegForLifeOnKnees');
	}
	return;
}
