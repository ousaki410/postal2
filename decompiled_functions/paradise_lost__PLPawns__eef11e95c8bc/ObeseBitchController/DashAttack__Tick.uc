Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ObeseBitchController.DashAttack.Tick'
event Tick()
{
	local float DeltaTime;

	super(P2EAIController).Tick(DeltaTime);
	// End:0x1D
	if(__NFUN_129__(IsPostalDudeValid()))
	{
		__NFUN_113__('DashAttackEnd');
	}
	Pawn.__NFUN_260__(DashRunAnim.Anim,, AnimBlendTime);
	Pawn.__NFUN_299__(Rotator(__NFUN_216__(PostalDude.Location, Pawn.Location)));
	ObeseBitch.AirSpeed = DashSpeed;
	ObeseBitch.GroundSpeed = DashSpeed;
	Pawn.Velocity = __NFUN_212__(Vector(Pawn.Rotation), DashSpeed);
	Pawn.Velocity.Z = -1000.0000000;
	// End:0x10A
	if(__NFUN_132__(__NFUN_129__(IsInFacingAngle(PostalDude, 180.0000000)), IsCloseEnoughToHit()))
	{
		bEndDashWithSmash = IsInFacingAngle(PostalDude, DashHitAngle);
		__NFUN_113__('DashAttackEnd');
	}
	return;
}
