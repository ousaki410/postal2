Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.AnthTrailPoint.MoveCenters'
function MoveCenters()
{
	local float DeltaTime;

	__NFUN_223__(SuperSpriteEmitter(Emitters[0]).LineStart, __NFUN_212__(Velocity, DeltaTime));
	i = 1;
	J0x2A:

	// End:0x73 [Loop If]
	if(__NFUN_150__(i, Emitters.Length))
	{
		SuperSpriteEmitter(Emitters[i]).LineStart = SuperSpriteEmitter(Emitters[0]).LineStart;
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x2A;
	}
	__NFUN_267__(SuperSpriteEmitter(Emitters[0]).LineStart);
	CollisionLocation = Location;
	// End:0xEA
	if(__NFUN_119__(Next, none))
	{
		i = 0;
		J0xA8:

		// End:0xEA [Loop If]
		if(__NFUN_150__(i, Emitters.Length))
		{
			SuperSpriteEmitter(Emitters[i]).LineEnd = Next.Location;
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0xA8;
		}
	}
	return;
}
