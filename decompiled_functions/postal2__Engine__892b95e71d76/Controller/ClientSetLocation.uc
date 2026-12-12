Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Controller.ClientSetLocation'
function ClientSetLocation()
{
	local @NULL NewLocation;

	__NFUN_299__(NewRotation);
	// End:0x8B
	if(__NFUN_130__(__NFUN_151__(Rotation.Pitch, RotationRate.Pitch), __NFUN_150__(Rotation.Pitch, __NFUN_147__(65536, RotationRate.Pitch))))
	{
		// End:0x6F
		if(__NFUN_150__(Rotation.Pitch, 32768))
		{
			NewRotation.Pitch = RotationRate.Pitch;			
		}
		else
		{
			NewRotation.Pitch = __NFUN_147__(65536, RotationRate.Pitch);
		}
	}
	// End:0xC4
	if(__NFUN_119__(Pawn, none))
	{
		NewRotation.Roll = 0;
		Pawn.__NFUN_299__(NewRotation);
		Pawn.__NFUN_267__(NewLocation);
	}
	return;
}
