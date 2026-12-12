Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.RecognizeNearbyShooter.HandleSuspect'
function HandleSuspect()
{
	local @NULL ThisGuy;

	// End:0xE6
	if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_154__(NumberOfPeopleAround(ThisGuy.Location), 1), __NFUN_119__(AnimalPawn(ThisGuy), none)), __NFUN_129__(WeaponTurnedToUs(ThisGuy, MyPawn))), __NFUN_130__(__NFUN_119__(P2Weapon(ThisGuy.Weapon), none), __NFUN_151__(int(P2Weapon(ThisGuy.Weapon).ViolenceRank), 0))))
	{
		// End:0xCD
		if(__NFUN_129__(DudeDressedAsCop(ThisGuy)))
		{
			InterestPawn = ThisGuy;
			SetAttacker(InterestPawn);
			UsePatience = MyPawn.Patience;
			GotoStateSave(GetAggressiveState());			
		}
		else
		{
			InterestPawn = ThisGuy;
			GotoStateSave('WatchACop');
		}		
	}
	else
	{
		GiveUpLooking();
	}
	return;
}
