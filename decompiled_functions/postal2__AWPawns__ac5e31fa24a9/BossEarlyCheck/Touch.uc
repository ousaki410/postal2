Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.BossEarlyCheck.Touch'
function Touch()
{
	local @NULL Other;

	// End:0x47
	if(__NFUN_130__(__NFUN_119__(Projectile(Other), none), __NFUN_119__(AWDude(Other.Owner), none)))
	{
		AWCowBossPawn(Owner).ProjectileComing(Other);		
	}
	else
	{
		// End:0x70
		if(__NFUN_119__(AWCatPawn(Other), none))
		{
			AWCowBossPawn(Owner).DervishComing(Other);
		}
	}
	return;
}
