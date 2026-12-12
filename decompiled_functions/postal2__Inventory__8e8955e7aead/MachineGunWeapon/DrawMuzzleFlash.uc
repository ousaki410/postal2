Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.MachineGunWeapon.DrawMuzzleFlash'
simulated function DrawMuzzleFlash()
{
	local @NULL Canvas;

	MuzzleScale = __NFUN_171__(__NFUN_195__(), default.MuzzleScale);
	__NFUN_184__(MuzzleScale, 1.0000000);
	// End:0x4A
	if(__NFUN_132__(__NFUN_154__(CatOnGun, 0), __NFUN_129__(Class'Postal2Game.P2Player'.static.BloodMode())))
	{
		super(Weapon).DrawMuzzleFlash(Canvas);		
	}
	else
	{
		Scale = __NFUN_172__(__NFUN_171__(MuzzleScale, Canvas.ClipX), 640.0000000);
		Canvas.Style = 5;
		ULength = float(MFTexture.USize);
		// End:0xBC
		if(__NFUN_178__(__NFUN_195__(), 0.5000000))
		{
			UStart = ULength;
			ULength = __NFUN_171__(-1.0000000, ULength);
		}
		VLength = float(MFTexture.VSize);
		// End:0xFB
		if(__NFUN_178__(__NFUN_195__(), 0.5000000))
		{
			VStart = VLength;
			VLength = __NFUN_171__(-1.0000000, VLength);
		}
		Canvas.__NFUN_466__(MFTexture, __NFUN_171__(Scale, float(MFTexture.USize)), __NFUN_171__(Scale, float(MFTexture.VSize)), UStart, VStart, ULength, VLength);
		Canvas.Style = 1;
	}
	return;
}
