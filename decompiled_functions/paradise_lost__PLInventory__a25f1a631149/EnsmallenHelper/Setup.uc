Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.EnsmallenHelper.Setup'
function Setup()
{
	local @NULL Attacker;

	hitpawn = TargetPawn;
	MyPawn = Attacker;
	StartDrawScale = hitpawn.DrawScale;
	StartCollisionRadius = hitpawn.CollisionRadius;
	StartCollisionHeight = hitpawn.CollisionHeight;
	// End:0xE3
	if(__NFUN_130__(__NFUN_119__(P2MoCapPawn(hitpawn), none), __NFUN_119__(P2MoCapPawn(hitpawn).myHead, none)))
	{
		HeadStartDrawScale = P2MoCapPawn(hitpawn).myHead.DrawScale;
		HeadStartCollisionRadius = P2MoCapPawn(hitpawn).myHead.CollisionRadius;
		HeadStartCollisionHeight = P2MoCapPawn(hitpawn).myHead.CollisionHeight;
	}
	__NFUN_113__('StunningTarget');
	return;
}
