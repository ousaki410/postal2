Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Decoration.Landed'
function Landed()
{
	local @NULL HitNormal;

	// End:0x40
	if(__NFUN_176__(Velocity.Z, float(-500)))
	{
		TakeDamage(100, Pawn(Owner), HitNormal, __NFUN_212__(HitNormal, float(10000)), Class'Engine.Crushed');
	}
	Velocity = vect(0.0000000, 0.0000000, 0.0000000);
	newRot = Rotation;
	newRot.Pitch = 0;
	newRot.Roll = 0;
	__NFUN_299__(newRot);
	return;
}
