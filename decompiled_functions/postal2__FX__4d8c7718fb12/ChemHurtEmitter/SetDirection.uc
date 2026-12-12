Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.ChemHurtEmitter.SetDirection'
function SetDirection()
{
	local @NULL Dir;

	usedir = Vector(Rotation);
	i = 0;
	J0x14:

	// End:0x14B [Loop If]
	if(__NFUN_150__(i, Emitters.Length))
	{
		Emitters[i].StartLocationOffset = __NFUN_213__(20.0000000, usedir);
		__NFUN_184__(Emitters[i].StartVelocityRange.X.Max, Dir.X);
		__NFUN_184__(Emitters[i].StartVelocityRange.X.Min, Dir.X);
		__NFUN_184__(Emitters[i].StartVelocityRange.Y.Max, Dir.Y);
		__NFUN_184__(Emitters[i].StartVelocityRange.Y.Min, Dir.Y);
		__NFUN_184__(Emitters[i].StartVelocityRange.Z.Max, Dir.Z);
		__NFUN_184__(Emitters[i].StartVelocityRange.Z.Min, Dir.Z);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x14;
	}
	return;
}
