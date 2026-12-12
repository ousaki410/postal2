Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:419 Names Offset:64 Exports Count:241 Exports Offset:71915 Imports Count:134 Imports Offset:70757
GUID:9D588C1345378DD43ECD38BEEB3320DA
Generations Count:1
Performing command: 'obj decompile AWEffects.InjuryFlowEffects.Flowing.Timer'
function Timer()
{
	local byte oldb;

	// End:0xC2
	if(__NFUN_151__(Emitters.Length, 0))
	{
		oldb = Emitters[0].ColorScale[1].Color.R;
		Emitters[0].ColorScale[1].Color.R = Emitters[0].ColorScale[1].Color.G;
		Emitters[0].ColorScale[1].Color.G = Emitters[0].ColorScale[1].Color.B;
		Emitters[0].ColorScale[1].Color.B = oldb;
	}
	return;
}
