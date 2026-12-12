Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Pawn.Dying.Landed'
function Landed()
{
	local @NULL HitNormal;

	LandBob = __NFUN_244__(50.0000000, __NFUN_171__(0.0550000, Velocity.Z));
	// End:0x6D
	if(__NFUN_176__(Velocity.Z, float(-500)))
	{
		TakeDamage(int(__NFUN_175__(float(1), __NFUN_172__(Velocity.Z, float(30)))), Instigator, Location, vect(0.0000000, 0.0000000, 0.0000000), Class'Engine.Crushed');
	}
	finalRot = Rotation;
	finalRot.Roll = 0;
	finalRot.Pitch = 0;
	__NFUN_299__(finalRot);
	__NFUN_3970__(0);
	__NFUN_262__(true, false, false);
	// End:0xB2
	if(__NFUN_129__(__NFUN_282__(0)))
	{
		LieStill();
	}
	return;
}
