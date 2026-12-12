Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.ChamelHead.Assign'
function Assign()
{
	local @NULL P;

	P.HeadSkin = UseSkin;
	P.HeadMesh = UseMesh;
	__NFUN_165__(SkinRefCounts[UseUniqueID]);
	P.HeadScale.X = __NFUN_245__(P.HeadScale.X, 1.0000000);
	P.HeadScale.Y = __NFUN_245__(P.HeadScale.Y, 1.0000000);
	P.HeadScale.Z = __NFUN_245__(P.HeadScale.Z, 1.0000000);
	// End:0x146
	if(__NFUN_130__(__NFUN_130__(__NFUN_129__(P.bPlayer), __NFUN_129__(P.bPersistent)), P.bRandomizeHeadScale))
	{
		switch(__NFUN_167__(4))
		{
			// End:0x123
			case 0:
				P.HeadScale.X = 1.1000000;
				// End:0x146
				break;
			// End:0x143
			case 1:
				P.HeadScale.Z = 1.1500000;
				// End:0x146
				break;
			// End:0xFFFF
			default:
				break;
		}
	}
	else
	{
		return;
	}
}
