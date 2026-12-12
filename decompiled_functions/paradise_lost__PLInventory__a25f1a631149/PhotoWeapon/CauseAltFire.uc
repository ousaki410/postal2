Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.PhotoWeapon.CauseAltFire'
function CauseAltFire()
{
	AmmoType.AddAmmo(1);
	P2GameInfoSingle(Level.Game).CheckForErrandCompletion(self, none, none, P2Player(Pawn(Owner).Controller), false);
	// End:0x7E
	if(__NFUN_130__(__NFUN_119__(AmmoType, none), __NFUN_154__(AmmoType.AmmoAmount, AmmoType.MaxAmmo)))
	{
		__NFUN_113__('ReturnToIdle');
	}
	return;
}
