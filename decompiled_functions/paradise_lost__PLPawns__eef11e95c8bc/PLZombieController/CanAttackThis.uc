Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PLZombieController.CanAttackThis'
function CanAttackThis()
{
	local @NULL AttackMe;

	// End:0x0D
	if(__NFUN_114__(AttackMe, none))
	{
		return false;
	}
	// End:0x1E
	if(__NFUN_114__(AttackMe, Pawn))
	{
		return false;
	}
	// End:0x3B
	if(__NFUN_130__(__NFUN_119__(AttackMe, none), SameGang(AttackMe)))
	{
		return false;
	}
	// End:0x4D
	if(__NFUN_119__(PLBossPawn(AttackMe), none))
	{
		return false;
	}
	// End:0xBF
	if(__NFUN_130__(__NFUN_132__(__NFUN_132__(ZPawn.bPlayerIsFriend, __NFUN_154__(P2GameInfoSingle(Level.Game).GetCurrentDay(), 2)), __NFUN_154__(P2GameInfoSingle(Level.Game).GetCurrentDay(), 9)), __NFUN_119__(PLDude(AttackMe), none)))
	{
		return false;
	}
	return true;
	return;
}
