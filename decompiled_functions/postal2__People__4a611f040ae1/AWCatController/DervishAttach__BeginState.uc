Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.AWCatController.DervishAttach.BeginState'
function BeginState()
{
	PrintThisState();
	OldAttachPawn = AttachPawn;
	AttachOffset = vect(0.0000000, 0.0000000, 0.0000000);
	AttachMoveVel.X = __NFUN_175__(__NFUN_171__(__NFUN_171__(2.0000000, __NFUN_195__()), 40.0000000), 40.0000000);
	AttachMoveVel.Y = __NFUN_175__(__NFUN_171__(__NFUN_171__(2.0000000, __NFUN_195__()), 40.0000000), 40.0000000);
	AttachMoveVel.Z = __NFUN_174__(__NFUN_171__(__NFUN_171__(0.5000000, __NFUN_195__()), 60.0000000), 60.0000000);
	MyPawn.__NFUN_299__(AttachPawn.Rotation);
	// End:0xE1
	if(__NFUN_132__(__NFUN_114__(AWPerson(AttachPawn), none), __NFUN_179__(AWPerson(AttachPawn).TakesDervishDamage, 1.0000000)))
	{
		TargetAttachHealth = 0.0000000;		
	}
	else
	{
		TargetAttachHealth = __NFUN_175__(float(AttachPawn.Health), __NFUN_171__(AttachPawn.HealthMax, AWPerson(AttachPawn).TakesDervishDamage));
	}
	TotalAttachTime = default.TotalAttachTime;
	MakePeopleScared(Class'MoreGame.AnimalAttackMarker');
	return;
}
