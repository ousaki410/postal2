Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.AdjustView'
function AdjustView()
{
	local float DeltaTime;

	// End:0x9F
	if(__NFUN_181__(FovAngle, DesiredFOV))
	{
		// End:0x4F
		if(__NFUN_177__(FovAngle, DesiredFOV))
		{
			FovAngle = __NFUN_175__(FovAngle, __NFUN_245__(7.0000000, __NFUN_171__(__NFUN_171__(0.9000000, DeltaTime), __NFUN_175__(FovAngle, DesiredFOV))));			
		}
		else
		{
			FovAngle = __NFUN_175__(FovAngle, __NFUN_244__(-7.0000000, __NFUN_171__(__NFUN_171__(0.9000000, DeltaTime), __NFUN_175__(FovAngle, DesiredFOV))));
		}
		// End:0x9F
		if(__NFUN_178__(__NFUN_186__(__NFUN_175__(FovAngle, DesiredFOV)), float(10)))
		{
			FovAngle = DesiredFOV;
		}
	}
	// End:0xFA
	if(bZooming)
	{
		__NFUN_184__(ZoomLevel, __NFUN_171__(DeltaTime, 1.0000000));
		// End:0xD5
		if(__NFUN_177__(ZoomLevel, 0.9000000))
		{
			ZoomLevel = 0.9000000;
		}
		DesiredFOV = __NFUN_246__(__NFUN_175__(90.0000000, __NFUN_171__(ZoomLevel, 88.0000000)), 1.0000000, 170.0000000);
	}
	return;
}
