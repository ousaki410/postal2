Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ObeseBitch.SetupHead'
function SetupHead()
{
	local @NULL Rot;

	super(P2MoCapPawn).SetupHead();
	// End:0x125
	if(__NFUN_119__(HeadClass, none))
	{
		// End:0x70
		if(__NFUN_114__(myHead, none))
		{
			myHead = __NFUN_278__(HeadClass, self,, Location);
			// End:0x70
			if(__NFUN_119__(myHead, none))
			{
				__NFUN_231__(__NFUN_168__("Attaching bitch head to", string('Bip001 Head')));
				AttachToBone(myHead, 'Bip001 Head');
			}
		}
		// End:0x122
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
