Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:592 Names Offset:64 Exports Count:592 Exports Offset:132804 Imports Count:150 Imports Offset:131488
GUID:48F43ABE4F01A97DE494FB914F5C7E7C
Generations Count:1
Performing command: 'obj decompile BaseFX.Fluid.SetFluidColors'
function SetFluidColors()
{
	local byte newtype;

	switch(newtype)
	{
		// End:0x47
		case 7:
			Tinting.X = 200.0000000;
			Tinting.Y = 0.0000000;
			Tinting.Z = 0.0000000;
			bDoTint = true;
			// End:0xD4
			break;
		// End:0x87
		case 5:
			Tinting.X = 200.0000000;
			Tinting.Y = 0.0000000;
			Tinting.Z = 0.0000000;
			bDoTint = true;
			// End:0xD4
			break;
		// End:0xD1
		case 6:
			Tinting.X = __NFUN_174__(105.0000000, __NFUN_171__(__NFUN_195__(), float(70)));
			Tinting.Y = 255.0000000;
			Tinting.Z = 0.0000000;
			bDoTint = true;
			// End:0xD4
			break;
		// End:0xFFFF
		default:
			break;
	}
	// End:0x1D8
	if(bDoTint)
	{
		i = 0;
		J0xE4:

		// End:0x1D8 [Loop If]
		if(__NFUN_150__(i, Emitters.Length))
		{
			Emitters[i].UseColorScale = true;
			j = 0;
			J0x112:

			// End:0x1CE [Loop If]
			if(__NFUN_150__(j, Emitters[i].ColorScale.Length))
			{
				Emitters[i].ColorScale[j].Color.R = byte(Tinting.X);
				Emitters[i].ColorScale[j].Color.G = byte(Tinting.Y);
				Emitters[i].ColorScale[j].Color.B = byte(Tinting.Z);
				__NFUN_165__(j);
				// [Loop Continue]
				goto J0x112;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0xE4;
		}
	}
	return;
}
