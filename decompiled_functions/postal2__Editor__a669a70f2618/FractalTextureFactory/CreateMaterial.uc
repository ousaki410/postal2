Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:300 Names Offset:64 Exports Count:391 Exports Offset:581290 Imports Count:43 Imports Offset:580906
GUID:47ACC35840BF50665B227C9B5872924A
Generations Count:1
Performing command: 'obj decompile Editor.FractalTextureFactory.CreateMaterial'
function CreateMaterial()
{
	local @NULL InOuter;

	switch(width)
	{
		// End:0x16
		case 0:
			W = 1;
			// End:0x9C
			break;
		// End:0x26
		case 1:
			W = 2;
			// End:0x9C
			break;
		// End:0x36
		case 2:
			W = 4;
			// End:0x9C
			break;
		// End:0x46
		case 3:
			W = 8;
			// End:0x9C
			break;
		// End:0x56
		case 4:
			W = 16;
			// End:0x9C
			break;
		// End:0x66
		case 5:
			W = 32;
			// End:0x9C
			break;
		// End:0x76
		case 6:
			W = 64;
			// End:0x9C
			break;
		// End:0x86
		case 7:
			W = 128;
			// End:0x9C
			break;
		// End:0x99
		case 8:
			W = 256;
			// End:0x9C
			break;
		// End:0xFFFF
		default:
			break;
	}
	switch(Height)
	{
		// End:0xB2
		case 0:
			H = 1;
			// End:0x138
			break;
		// End:0xC2
		case 1:
			H = 2;
			// End:0x138
			break;
		// End:0xD2
		case 2:
			H = 4;
			// End:0x138
			break;
		// End:0xE2
		case 3:
			H = 8;
			// End:0x138
			break;
		// End:0xF2
		case 4:
			H = 16;
			// End:0x138
			break;
		// End:0x102
		case 5:
			H = 32;
			// End:0x138
			break;
		// End:0x112
		case 6:
			H = 64;
			// End:0x138
			break;
		// End:0x122
		case 7:
			H = 128;
			// End:0x138
			break;
		// End:0x135
		case 8:
			H = 256;
			// End:0x138
			break;
		// End:0xFFFF
		default:
			break;
	}
	ConsoleCommand(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("TEXTURE NEW NAME=\"", InName), "\" CLASS=\""), string(Class)), "\" GROUP=\""), InGroup), "\" PACKAGE=\""), InPackage), "\" USIZE="), string(W)), " VSIZE="), string(H)));
	// End:0x1F3
	if(__NFUN_122__(InGroup, ""))
	{
		return Material(FindObject(__NFUN_112__(__NFUN_112__(InPackage, "."), InName), Class'Engine.Material'));		
	}
	else
	{
		return Material(FindObject(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(InPackage, "."), InGroup), "."), InName), Class'Engine.Material'));
	}
	return;
}
