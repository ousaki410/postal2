Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.PersonPawn.SetupHead'
function SetupHead()
{
	local @NULL Rot;

	super(P2MoCapPawn).SetupHead();
	// End:0x101
	if(__NFUN_119__(HeadClass, none))
	{
		// End:0x4C
		if(__NFUN_114__(myHead, none))
		{
			myHead = __NFUN_278__(HeadClass, self,, Location);
			// End:0x4C
			if(__NFUN_119__(myHead, none))
			{
				AttachToBone(myHead, 'MALE01 head');
			}
		}
		// End:0xFE
		if(__NFUN_119__(myHead, none))
		{
			myHead.Setup(HeadMesh, HeadSkin, HeadScale, AmbientGlow);
			Rot.Pitch = 0;
			Rot.Yaw = -16384;
			Rot.Roll = 16384;
			myHead.SetRelativeRotation(Rot);
			V.X = ADJUST_RELATIVE_HEAD_X;
			V.Y = ADJUST_RELATIVE_HEAD_Y;
			V.Z = ADJUST_RELATIVE_HEAD_Z;
			myHead.SetRelativeLocation(V);
		}		
	}
	else
	{
		__NFUN_232__(__NFUN_112__("No HeadClass defined for ", string(self)));
	}
	return;
}
