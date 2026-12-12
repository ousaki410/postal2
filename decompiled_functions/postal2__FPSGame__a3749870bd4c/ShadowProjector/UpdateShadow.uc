Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ShadowProjector.UpdateShadow'
function UpdateShadow()
{
	local @NULL ShadowLocation;

	DetachProjector(true);
	__NFUN_262__(false, false, false);
	// End:0x1A6
	if(__NFUN_130__(__NFUN_119__(ShadowActor, none), __NFUN_129__(ShadowActor.bHidden)))
	{
		BoundingSphere = ShadowActor.GetRenderBoundingSphere();
		FOV = int(__NFUN_174__(__NFUN_172__(__NFUN_171__(__NFUN_190__(__NFUN_172__(__NFUN_171__(BoundingSphere.W, float(2)), LightDistance)), float(180)), 3.1415927), float(5)));
		// End:0xC8
		if(__NFUN_130__(__NFUN_154__(int(ShadowActor.DrawType), int(2)), __NFUN_119__(ShadowActor.Mesh, none)))
		{
			ShadowLocation = ShadowActor.GetBoneCoords('None').Origin;			
		}
		else
		{
			ShadowLocation = ShadowActor.Location;
		}
		__NFUN_267__(ShadowLocation);
		__NFUN_299__(Rotator(__NFUN_226__(__NFUN_211__(LightDirection))));
		SetDrawScale(__NFUN_172__(__NFUN_171__(LightDistance, __NFUN_189__(__NFUN_172__(__NFUN_171__(__NFUN_171__(0.5000000, float(FOV)), 3.1415927), float(180)))), __NFUN_171__(0.5000000, float(ShadowTexture.USize))));
		ShadowTexture.ShadowActor = ShadowActor;
		ShadowTexture.LightDirection = __NFUN_226__(LightDirection);
		ShadowTexture.LightDistance = LightDistance;
		ShadowTexture.LightFOV = float(FOV);
		ShadowTexture.Dirty = true;
		AttachProjector();
		__NFUN_262__(true, false, false);
	}
	return;
}
