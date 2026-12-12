Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.MpHUD.Tick'
simulated function Tick()
{
	local float DeltaTime;

	super(P2HUD).Tick(DeltaTime);
	IdentityFadeTime = __NFUN_245__(0.0000000, __NFUN_175__(IdentityFadeTime, DeltaTime));
	__NFUN_184__(BlinkVal, __NFUN_171__(BlinkDir, DeltaTime));
	// End:0x60
	if(__NFUN_179__(BlinkVal, float(1)))
	{
		__NFUN_182__(BlinkDir, float(-1));
		BlinkVal = 1.0000000;		
	}
	else
	{
		// End:0x86
		if(__NFUN_178__(BlinkVal, float(0)))
		{
			__NFUN_182__(BlinkDir, float(-1));
			BlinkVal = 0.0040000;
		}
	}
	// End:0xC1
	if(__NFUN_176__(MessageFadeTime, 1.0000000))
	{
		__NFUN_184__(MessageFadeTime, __NFUN_171__(DeltaTime, float(8)));
		// End:0xC1
		if(__NFUN_177__(MessageFadeTime, 1.0000000))
		{
			MessageFadeTime = 1.0000000;
		}
	}
	return;
}
