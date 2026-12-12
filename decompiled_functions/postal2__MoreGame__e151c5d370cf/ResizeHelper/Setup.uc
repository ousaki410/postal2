Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ResizeHelper.Setup'
function Setup()
{
	local @NULL TargetActor;

	PercentToShrinkTarget = ResizePct;
	TimeToShrinkTarget = ResizeTime;
	HitActor = TargetActor;
	StartDrawScale = HitActor.DrawScale;
	StartCollisionRadius = HitActor.CollisionRadius;
	StartCollisionHeight = HitActor.CollisionHeight;
	// End:0xEE
	if(__NFUN_130__(__NFUN_119__(P2MoCapPawn(HitActor), none), __NFUN_119__(P2MoCapPawn(HitActor).myHead, none)))
	{
		HeadStartDrawScale = P2MoCapPawn(HitActor).myHead.DrawScale;
		HeadStartCollisionRadius = P2MoCapPawn(HitActor).myHead.CollisionRadius;
		HeadStartCollisionHeight = P2MoCapPawn(HitActor).myHead.CollisionHeight;
	}
	__NFUN_113__('ShrinkingTarget');
	return;
}
