Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.xMuzzleFlashEmitter.SetEmitterSpin'
simulated function SetEmitterSpin()
{
	local @NULL SpinRan;

	// End:0xB9
	if(__NFUN_181__(SpinsPerSec.Max, float(0)))
	{
		Emitters[0].SpinParticles = true;
		Emitters[0].StartSpinRange.X.Min = SpinRan.Min;
		Emitters[0].SpinsPerSecondRange.X.Min = SpinsPerSec.Min;
		Emitters[0].StartSpinRange.X.Max = SpinRan.Max;
		Emitters[0].SpinsPerSecondRange.X.Max = SpinsPerSec.Max;
	}
	return;
}
