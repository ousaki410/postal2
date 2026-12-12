Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSPawn.ConfigSizeByDrawScale'
function ConfigSizeByDrawScale()
{
	// End:0xDD
	if(__NFUN_181__(DrawScale, 1.0000000))
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(self), " rad "), string(CollisionRadius)), " height "), string(CollisionHeight)), " scale "), string(DrawScale)));
		__NFUN_283__(__NFUN_171__(CollisionRadius, DrawScale), __NFUN_171__(CollisionHeight, DrawScale));
		__NFUN_182__(CrouchHeight, DrawScale);
		__NFUN_182__(CrouchRadius, DrawScale);
		__NFUN_182__(BaseEyeHeight, DrawScale);
		__NFUN_182__(EyeHeight, DrawScale);
		__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(self), " rad "), string(CollisionRadius)), " height "), string(CollisionHeight)), " scale "), string(DrawScale)));		
	}
	else
	{
		// End:0x20A
		if(__NFUN_132__(__NFUN_132__(__NFUN_181__(DrawScale3D.X, 1.0000000), __NFUN_181__(DrawScale3D.Y, 1.0000000)), __NFUN_181__(DrawScale3D.Z, 1.0000000)))
		{
			__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(self), " rad "), string(CollisionRadius)), " height "), string(CollisionHeight)), " scale3d "), string(DrawScale3D)));
			__NFUN_283__(__NFUN_171__(CollisionRadius, DrawScale3D.X), __NFUN_171__(CollisionHeight, DrawScale3D.Z));
			__NFUN_182__(CrouchHeight, DrawScale3D.Z);
			__NFUN_182__(CrouchRadius, DrawScale3D.X);
			__NFUN_182__(BaseEyeHeight, DrawScale3D.Z);
			__NFUN_182__(EyeHeight, DrawScale3D.Z);
			__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(self), " rad "), string(CollisionRadius)), " height "), string(CollisionHeight)), " scale3d "), string(DrawScale)));
		}
	}
	return;
}
