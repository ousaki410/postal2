Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.NPCUrethraWeapon.Timer'
function Timer()
{
	// End:0x79
	if(__NFUN_130__(IsInfected(), __NFUN_129__(bMentionedPee)))
	{
		// End:0x68
		if(__NFUN_130__(__NFUN_119__(P2Pawn(Instigator), none), __NFUN_119__(P2Player(P2Pawn(Instigator).Controller), none)))
		{
			P2Player(P2Pawn(Instigator).Controller).CommentOnNeedingToPee();
		}
		__NFUN_280__(__NFUN_174__(float(__NFUN_167__(40)), 40.0000000), false);
	}
	return;
}
