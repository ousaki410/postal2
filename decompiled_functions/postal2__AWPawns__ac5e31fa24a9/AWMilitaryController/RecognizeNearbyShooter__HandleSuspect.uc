Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWMilitaryController.RecognizeNearbyShooter.HandleSuspect'
function HandleSuspect()
{
	local @NULL ThisGuy;

	// End:0xF8
	if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_154__(NumberOfPeopleAround(ThisGuy.Location), 1), __NFUN_119__(AnimalPawn(ThisGuy), none)), __NFUN_119__(AWZombie(ThisGuy), none)), __NFUN_129__(WeaponTurnedToUs(ThisGuy, MyPawn))), __NFUN_130__(__NFUN_119__(P2Weapon(ThisGuy.Weapon), none), __NFUN_151__(int(P2Weapon(ThisGuy.Weapon).ViolenceRank), 0))))
	{
		// End:0xDF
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
