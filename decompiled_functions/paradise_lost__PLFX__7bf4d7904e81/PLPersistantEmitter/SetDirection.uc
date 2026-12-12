Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:754 Names Offset:64 Exports Count:603 Exports Offset:167208 Imports Count:315 Imports Offset:164446
GUID:CB346BEE48D661248F5864B94904ABA7
Generations Count:1
Performing command: 'obj decompile PLFX.PLPersistantEmitter.SetDirection'
simulated function SetDirection()
{
	local @NULL Dir;

	ParticleDir.X = __NFUN_172__(float(Rotator(Dir).Yaw), 65536.0000000);
	ParticleDir.Y = __NFUN_172__(float(Rotator(Dir).Pitch), 65536.0000000);
	Emitters[0].StartSpinRange.X.Min = ParticleDir.X;
	Emitters[0].StartSpinRange.X.Max = ParticleDir.X;
	Emitters[0].StartSpinRange.Y.Min = ParticleDir.Y;
	Emitters[0].StartSpinRange.Y.Max = ParticleDir.Y;
	return;
}
