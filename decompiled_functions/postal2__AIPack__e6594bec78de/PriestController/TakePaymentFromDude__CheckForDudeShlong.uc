Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PriestController.TakePaymentFromDude.CheckForDudeShlong'
function CheckForDudeShlong()
{
	// End:0x90
	if(__NFUN_130__(CustomerPawn.Weapon.__NFUN_303__('UrethraWeapon'), __NFUN_119__(PlayerController(CustomerPawn.Controller), none)))
	{
		// End:0x90
		if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
		{
			PlayerController(CustomerPawn.Controller).GetEntryLevel().EvaluateAchievement(PlayerController(CustomerPawn.Controller), 'Confession');
		}
	}
	return;
}
