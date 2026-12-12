Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FoodCrumbsMP.PostBeginPlay'
simulated function PostBeginPlay()
{
	local int i;

	super(Actor).PostBeginPlay();
	usevel.X = float(Rotation.Pitch);
	// End:0x46
	if(__NFUN_177__(usevel.X, float(32768)))
	{
		__NFUN_185__(usevel.X, float(65536));
	}
	usevel.Y = float(Rotation.Yaw);
	// End:0x86
	if(__NFUN_177__(usevel.Y, float(32768)))
	{
		__NFUN_185__(usevel.Y, float(65536));
	}
	usevel.Z = float(Rotation.Roll);
	// End:0xC6
	if(__NFUN_177__(usevel.Z, float(32768)))
	{
		__NFUN_185__(usevel.Z, float(65536));
	}
	i = 0;
	J0xCD:

	// End:0x1E3 [Loop If]
	if(__NFUN_150__(i, Emitters.Length))
	{
		__NFUN_184__(Emitters[i].StartVelocityRange.X.Min, usevel.X);
		__NFUN_184__(Emitters[i].StartVelocityRange.X.Max, usevel.X);
		__NFUN_184__(Emitters[i].StartVelocityRange.Y.Min, usevel.Y);
		__NFUN_184__(Emitters[i].StartVelocityRange.Y.Max, usevel.Y);
		__NFUN_184__(Emitters[i].StartVelocityRange.Z.Min, usevel.Z);
		__NFUN_184__(Emitters[i].StartVelocityRange.Z.Max, usevel.Z);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xCD;
	}
	return;
}
