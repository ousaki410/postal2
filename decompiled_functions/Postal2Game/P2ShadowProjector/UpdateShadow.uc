Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2ShadowProjector.UpdateShadow'
function UpdateShadow()
{
	local @NULL ShadowLocation;

	// End:0x0D
	if(__NFUN_114__(Owner, none))
	{
		return;
	}
	DetachProjector(true);
	// End:0x130
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(ShadowActor, none), __NFUN_129__(ShadowActor.bHidden)), __NFUN_155__(int(ShadowActor.DrawType), int(10))), __NFUN_176__(__NFUN_175__(Level.TimeSeconds, ShadowActor.LastRenderTime), float(3))), __NFUN_119__(ShadowTexture, none)))
	{
		// End:0x9E
		if(ShadowTexture.Invalid)
		{
			__NFUN_279__();			
		}
		else
		{
			// End:0xEF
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
			ShadowTexture.Dirty = true;
			AttachProjector();
		}
	}
	return;
}
