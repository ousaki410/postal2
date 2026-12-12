Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2ShadowProjector.InitShadow'
function InitShadow()
{
	local @NULL BoundingSphere;

	// End:0x0D
	if(__NFUN_114__(Owner, none))
	{
		return;
	}
	// End:0x188
	if(__NFUN_119__(ShadowActor, none))
	{
		BoundingSphere = ShadowActor.GetRenderBoundingSphere();
		FOV = int(__NFUN_174__(__NFUN_172__(__NFUN_171__(__NFUN_190__(__NFUN_172__(__NFUN_171__(BoundingSphere.W, float(2)), LightDistance)), float(180)), 3.1415927), float(5)));
		ShadowTexture = ShadowBitmapMaterial(Level.ObjectPool.AllocateObject(Class'Engine.ShadowBitmapMaterial'));
		ProjTexture = ShadowTexture;
		// End:0x151
		if(__NFUN_119__(ShadowTexture, none))
		{
			SetDrawScale(__NFUN_172__(__NFUN_171__(LightDistance, __NFUN_189__(__NFUN_172__(__NFUN_171__(__NFUN_171__(0.5000000, float(FOV)), 3.1415927), float(180)))), __NFUN_171__(0.5000000, float(ShadowTexture.USize))));
			ShadowTexture.Invalid = false;
			ShadowTexture.ShadowActor = ShadowActor;
			ShadowTexture.LightDirection = __NFUN_226__(LightDirection);
			ShadowTexture.LightDistance = LightDistance;
			ShadowTexture.LightFOV = float(FOV);
			__NFUN_117__('Tick');			
		}
		else
		{
			__NFUN_231__(__NFUN_112__(string(Name), ".InitShadow: Failed to allocate texture"));
		}		
	}
	else
	{
		__NFUN_231__(__NFUN_112__(string(Name), ".InitShadow: No actor"));
	}
	return;
}
