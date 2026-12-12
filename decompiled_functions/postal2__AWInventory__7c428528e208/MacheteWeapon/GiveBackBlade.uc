Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.MacheteWeapon.GiveBackBlade'
function GiveBackBlade()
{
	local bool ReturnValue;

	// End:0x6E
	if(__NFUN_130__(__NFUN_281__('WaitingOnBlade'), __NFUN_129__(bBladey)))
	{
		Instigator.__NFUN_264__(WeaponCatchSound);
		// End:0x5F
		if(__NFUN_119__(P2Player(Instigator.Controller), none))
		{
			P2Player(Instigator.Controller).CaughtMachete();
		}
		__NFUN_113__('CatchingBlade');
		ClientCatchMachete();
		return true;
	}
	return false;
	return;
}
