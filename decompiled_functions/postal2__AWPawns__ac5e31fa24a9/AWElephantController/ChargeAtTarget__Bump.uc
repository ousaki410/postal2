Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWElephantController.ChargeAtTarget.Bump'
event Bump()
{
	local @NULL Other;

	// End:0x53
	if(__NFUN_130__(__NFUN_119__(TreeKActor(Other), none), __NFUN_129__(TreeKActor(Other).bFallen)))
	{
		// End:0x45
		if(__NFUN_176__(__NFUN_195__(), 0.5000000))
		{
			GotoStateSave('StompArea');			
		}
		else
		{
			GotoStateSave('Rearup');
		}		
	}
	else
	{
		Rot = Vector(Pawn.Rotation);
		dmom = __NFUN_216__(Other.Location, Pawn.Location);
		dmom.Z = 0.0000000;
		dmom = __NFUN_226__(dmom);
		dot1 = __NFUN_219__(Rot, dmom);
		// End:0xD6
		if(__NFUN_177__(dot1, 0.9000000))
		{
			super.Bump(Other);
		}
	}
	return;
}
