Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Weapon.DrawMuzzleFlash'
simulated function DrawMuzzleFlash()
{
	local @NULL Canvas;

	Scale = __NFUN_172__(__NFUN_171__(MuzzleScale, Canvas.ClipX), 640.0000000);
	Canvas.Style = 3;
	ULength = float(MFTexture.USize);
	// End:0x72
	if(__NFUN_176__(__NFUN_195__(), 0.5000000))
	{
		UStart = ULength;
		ULength = __NFUN_171__(-1.0000000, ULength);
	}
	VLength = float(MFTexture.VSize);
	// End:0xB1
	if(__NFUN_176__(__NFUN_195__(), 0.5000000))
	{
		VStart = VLength;
		VLength = __NFUN_171__(-1.0000000, VLength);
	}
	Canvas.__NFUN_466__(MFTexture, __NFUN_171__(Scale, float(MFTexture.USize)), __NFUN_171__(Scale, float(MFTexture.VSize)), UStart, VStart, ULength, VLength);
	Canvas.Style = 1;
	return;
}
