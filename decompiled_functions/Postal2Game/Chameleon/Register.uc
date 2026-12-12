Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.Chameleon.Register'
function Register()
{
	local @NULL P;

	SkinName = GetItemName(string(P.Skins[0]));
	// End:0xC3
	if(ParseSkin(SkinName, UniqueID, Gender, Race, Body, MeshName))
	{
		P.MyGender = Gender;
		P.MyRace = Race;
		P.MyBody = Body;
		// End:0xB6
		if(__NFUN_124__(__NFUN_128__(MyGetItemName(string(P.Mesh)), 3), "Fat"))
		{
			P.MyBody = 2;
		}
		__NFUN_165__(SkinRefCounts[UniqueID]);
	}
	return;
}
