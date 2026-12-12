Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.SetupTempBolton'
function SetupTempBolton()
{
	local int i;

	// End:0x1CE
	if(__NFUN_130__(__NFUN_129__(TempBolton.bInActive), __NFUN_114__(TempBolton.part, none)))
	{
		// End:0x66
		if(__NFUN_119__(TempBolton.Mesh, none))
		{
			TempBolton.part = __NFUN_278__(Class'Postal2Game.BoltonPart');
			TempBolton.part.LinkMesh(TempBolton.Mesh);			
		}
		else
		{
			// End:0xBD
			if(__NFUN_119__(TempBolton.StaticMesh, none))
			{
				TempBolton.part = __NFUN_278__(Class'Postal2Game.BoltonPart');
				TempBolton.part.SetStaticMesh(TempBolton.StaticMesh);
				TempBolton.part.SetDrawType(8);
			}
		}
		// End:0xED
		if(__NFUN_119__(TempBolton.Skin, none))
		{
			TempBolton.part.Skins[0] = TempBolton.Skin;
		}
		// End:0x1CE
		if(__NFUN_119__(TempBolton.part, none))
		{
			// End:0x121
			if(__NFUN_254__(TempBolton.Bone, 'None'))
			{
				TempBolton.Bone = 'MALE01 r hand';
			}
			// End:0x16B
			if(__NFUN_132__(TempBolton.bAttachToHead, __NFUN_254__(TempBolton.Bone, 'NODE_Parent')))
			{
				myHead.AttachToBone(TempBolton.part, TempBolton.Bone);				
			}
			else
			{
				AttachToBone(TempBolton.part, TempBolton.Bone);
			}
			// End:0x1B5
			if(__NFUN_181__(TempBolton.DrawScale, float(0)))
			{
				TempBolton.part.SetDrawScale(TempBolton.DrawScale);
			}
			TempBolton.part.AmbientGlow = AmbientGlow;
		}
	}
	return;
}
