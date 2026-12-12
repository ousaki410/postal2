Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitchController.SpitAttackBackfire.BeginState'
event BeginState()
{
	super(Object).BeginState();
	MyPawn.PlayInhale_TakeHit();
	MyPawn.TakeDamage(int(__NFUN_171__(InhaleHitDamagePct, MyPawn.HealthMax)), none, Location, vect(0.0000000, 0.0000000, 0.0000000), Class'BaseFX.P2Damage');
	return;
}
