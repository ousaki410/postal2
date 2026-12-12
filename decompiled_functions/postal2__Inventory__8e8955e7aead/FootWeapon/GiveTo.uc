Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.FootWeapon.GiveTo'
function GiveTo()
{
	local @NULL Other;

	Instigator = Other;
	__NFUN_113__('None');
	bTossedOut = false;
	ClientWeaponSet(true);
	bHidden = true;
	// End:0x7B
	if(__NFUN_130__(bMeleeWeapon, __NFUN_119__(P2Pawn(Other), none)))
	{
		// End:0x70
		if(__NFUN_119__(P2Player(P2Pawn(Other).Controller), none))
		{
			UseMeleeDist = PlayerMeleeDist;			
		}
		else
		{
			UseMeleeDist = NPCMeleeDist;
		}
	}
	return;
}
