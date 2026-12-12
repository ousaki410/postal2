Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.AIController.AdjustView'
function AdjustView()
{
	local float DeltaTime;

	super.AdjustView(DeltaTime);
	// End:0x21
	if(__NFUN_129__(Pawn.bUpdateEyeheight))
	{
		return;
	}
	ViewRotation = Rotation;
	OldViewRotation = Rotation;
	// End:0x20F
	if(__NFUN_114__(Enemy, none))
	{
		ViewRotation.Roll = 0;
		// End:0x20F
		if(__NFUN_176__(DeltaTime, 0.2000000))
		{
			OldViewRotation.Yaw = __NFUN_156__(OldViewRotation.Yaw, 65535);
			OldViewRotation.Pitch = __NFUN_156__(OldViewRotation.Pitch, 65535);
			TargetYaw = float(__NFUN_156__(Rotation.Yaw, 65535));
			// End:0x104
			if(__NFUN_177__(__NFUN_186__(__NFUN_175__(TargetYaw, float(OldViewRotation.Yaw))), float(32768)))
			{
				// End:0xF6
				if(__NFUN_176__(TargetYaw, float(OldViewRotation.Yaw)))
				{
					__NFUN_184__(TargetYaw, float(65536));					
				}
				else
				{
					__NFUN_185__(TargetYaw, float(65536));
				}
			}
			TargetYaw = __NFUN_174__(__NFUN_171__(float(OldViewRotation.Yaw), __NFUN_175__(float(1), __NFUN_171__(float(5), DeltaTime))), __NFUN_171__(__NFUN_171__(TargetYaw, float(5)), DeltaTime));
			ViewRotation.Yaw = int(TargetYaw);
			TargetPitch = float(__NFUN_156__(Rotation.Pitch, 65535));
			// End:0x1BD
			if(__NFUN_177__(__NFUN_186__(__NFUN_175__(TargetPitch, float(OldViewRotation.Pitch))), float(32768)))
			{
				// End:0x1AF
				if(__NFUN_176__(TargetPitch, float(OldViewRotation.Pitch)))
				{
					__NFUN_184__(TargetPitch, float(65536));					
				}
				else
				{
					__NFUN_185__(TargetPitch, float(65536));
				}
			}
			TargetPitch = __NFUN_174__(__NFUN_171__(float(OldViewRotation.Pitch), __NFUN_175__(float(1), __NFUN_171__(float(5), DeltaTime))), __NFUN_171__(__NFUN_171__(TargetPitch, float(5)), DeltaTime));
			ViewRotation.Pitch = int(TargetPitch);
			__NFUN_299__(ViewRotation);
		}
	}
	return;
}
