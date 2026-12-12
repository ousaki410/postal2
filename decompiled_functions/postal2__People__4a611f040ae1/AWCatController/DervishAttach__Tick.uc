Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.AWCatController.DervishAttach.Tick'
function Tick()
{
	local float DeltaTime;

	__NFUN_184__(AttachTime, DeltaTime);
	__NFUN_185__(TotalAttachTime, DeltaTime);
	// End:0x115
	if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_114__(AttachPawn, none), AttachPawn.bDeleteMe), __NFUN_152__(AttachPawn.Health, 0)), __NFUN_176__(float(AttachPawn.Health), TargetAttachHealth)), __NFUN_130__(__NFUN_130__(__NFUN_119__(AttachPawn.Controller, none), __NFUN_132__(__NFUN_132__(__NFUN_132__(AttachPawn.Controller.bGodMode, __NFUN_119__(AWZombie(AttachPawn), none)), AttachPawn.__NFUN_303__('AWCowBossPawn')), AttachPawn.__NFUN_303__('MadCowPawn'))), __NFUN_178__(TotalAttachTime, float(0)))))
	{
		// End:0x104
		if(__NFUN_177__(DervishTime, float(0)))
		{
			GotoStateSave('FallingStopDervish');			
		}
		else
		{
			TurnOffDervish();
			GotoStateSave('FallingStartDervish');
		}
	}
	// End:0x34E
	if(__NFUN_119__(AttachPawn, none))
	{
		// End:0x174
		if(__NFUN_177__(AttachTime, 0.4000000))
		{
			__NFUN_185__(AttachTime, 0.4000000);
			AttachPawn.TakeDamage(int(DervishDamageAmt), MyPawn, MyPawn.Location, __NFUN_213__(float(10000), __NFUN_252__()), DervishDamageClass);
		}
		AttachOffset = __NFUN_215__(AttachOffset, __NFUN_212__(AttachMoveVel, DeltaTime));
		CheckAttachVel(AttachMoveVel.X, AttachOffset.X, __NFUN_171__(0.2000000, AttachPawn.CollisionRadius), __NFUN_171__(-0.2000000, AttachPawn.CollisionRadius));
		CheckAttachVel(AttachMoveVel.Y, AttachOffset.Y, __NFUN_171__(0.2000000, AttachPawn.CollisionRadius), __NFUN_171__(-0.2000000, AttachPawn.CollisionRadius));
		CheckAttachVel(AttachMoveVel.Z, AttachOffset.Z, __NFUN_171__(0.3000000, AttachPawn.CollisionHeight), 0.0000000);
		// End:0x2A4
		if(__NFUN_119__(AWPerson(AttachPawn), none))
		{
			bcoords = AttachPawn.GetBoneCoords('MALE01 spine1');
			snaploc = __NFUN_215__(__NFUN_215__(bcoords.Origin, AttachOffset), __NFUN_212__(AttachPawn.Velocity, DeltaTime));			
		}
		else
		{
			snaploc = __NFUN_215__(__NFUN_215__(AttachPawn.Location, AttachOffset), __NFUN_212__(AttachPawn.Velocity, DeltaTime));
		}
		MyPawn.__NFUN_267__(snaploc);
		__NFUN_267__(snaploc);
		// End:0x34E
		if(__NFUN_155__(int(MyPawn.Physics), int(0)))
		{
			MyPawn.__NFUN_3970__(0);
			MyPawn.Velocity = vect(0.0000000, 0.0000000, 0.0000000);
			MyPawn.Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
		}
	}
	return;
}
