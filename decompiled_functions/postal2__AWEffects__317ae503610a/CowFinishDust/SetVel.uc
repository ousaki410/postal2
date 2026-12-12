Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:419 Names Offset:64 Exports Count:241 Exports Offset:71915 Imports Count:134 Imports Offset:70757
GUID:9D588C1345378DD43ECD38BEEB3320DA
Generations Count:1
Performing command: 'obj decompile AWEffects.CowFinishDust.SetVel'
function SetVel()
{
	local @NULL Vel;

	// End:0xB8
	if(__NFUN_151__(Emitters.Length, 0))
	{
		Emitters[0].StartVelocityRange.X.Min = __NFUN_175__(Vel.X, float(50));
		Emitters[0].StartVelocityRange.X.Max = __NFUN_174__(Vel.X, float(50));
		Emitters[0].StartVelocityRange.Y.Min = __NFUN_175__(Vel.Y, float(50));
		Emitters[0].StartVelocityRange.Y.Max = __NFUN_174__(Vel.Y, float(50));
	}
	return;
}
