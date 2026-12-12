Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitchInhaleEmitter.Timer'
event Timer()
{
	local float MinAngle;

	// End:0x0D
	if(__NFUN_114__(MyBitch, none))
	{
		return;
	}
	i = 0;
	Other = MyBitch.GetSnaggedActor(i);
	J0x2E:

	// End:0xB9 [Loop If]
	if(__NFUN_119__(Other, none))
	{
		TargetDir = __NFUN_226__(__NFUN_216__(Other.Location, Location));
		MinAngle = __NFUN_175__(1.0000000, __NFUN_172__(angle, float(180)));
		// End:0x9A
		if(__NFUN_176__(__NFUN_219__(TargetDir, Vector(Rotation)), MinAngle))
		{
			MyBitch.LostSnaggedActor(Other);
		}
		Other = MyBitch.GetSnaggedActor(__NFUN_163__(i));
		// [Loop Continue]
		goto J0x2E;
	}
	// End:0x130
	foreach __NFUN_312__(Class'Engine.Actor', Other, Range)
	{
		TargetDir = __NFUN_226__(__NFUN_216__(Other.Location, Location));
		MinAngle = __NFUN_175__(1.0000000, __NFUN_172__(angle, float(180)));
		// End:0x12F
		if(__NFUN_179__(__NFUN_219__(TargetDir, Vector(Rotation)), MinAngle))
		{
			MyBitch.SnagThisActor(Other);
		}		
	}	
	return;
}
