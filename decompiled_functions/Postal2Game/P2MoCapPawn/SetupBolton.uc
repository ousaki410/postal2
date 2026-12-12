Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.SetupBolton'
function SetupBolton()
{
	local int i;

	// End:0x2A0
	if(__NFUN_129__(Boltons[i].bInActive))
	{
		// End:0x72
		if(__NFUN_119__(Boltons[i].Mesh, none))
		{
			Boltons[i].part = __NFUN_278__(Class'Postal2Game.BoltonPart');
			Boltons[i].part.LinkMesh(Boltons[i].Mesh);			
		}
		else
		{
			// End:0xE7
			if(__NFUN_119__(Boltons[i].StaticMesh, none))
			{
				Boltons[i].part = __NFUN_278__(Class'Postal2Game.BoltonPart');
				Boltons[i].part.SetStaticMesh(Boltons[i].StaticMesh);
				Boltons[i].part.SetDrawType(8);
			}
		}
		// End:0x129
		if(__NFUN_119__(Boltons[i].Skin, none))
		{
			Boltons[i].part.Skins[0] = Boltons[i].Skin;
		}
		// End:0x2A0
		if(__NFUN_119__(Boltons[i].part, none))
		{
			// End:0x16F
			if(__NFUN_254__(Boltons[i].Bone, 'None'))
			{
				Boltons[i].Bone = 'MALE01 r hand';
			}
			// End:0x1D1
			if(__NFUN_132__(Boltons[i].bAttachToHead, __NFUN_254__(Boltons[i].Bone, 'NODE_Parent')))
			{
				myHead.AttachToBone(Boltons[i].part, Boltons[i].Bone);				
			}
			else
			{
				AttachToBone(Boltons[i].part, Boltons[i].Bone);
			}
			// End:0x239
			if(__NFUN_181__(Boltons[i].DrawScale, float(0)))
			{
				Boltons[i].part.SetDrawScale(Boltons[i].DrawScale);
			}
			Boltons[i].part.AmbientGlow = AmbientGlow;
			// End:0x2A0
			if(__NFUN_154__(HoldingCigarette, i))
			{
				CigaretteSmoke = __NFUN_278__(Class'BaseFX.CigaretteSmoke',,, Location);
				Boltons[i].part.AttachToBone(CigaretteSmoke, 'cig_end');
			}
		}
	}
	return;
}
