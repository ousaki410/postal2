Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.ChamelHead.pick'
function pick()
{
	local @NULL P;

	// End:0x49
	if(Find(P, ReqGender, ReqRace, ReqBody, FoundSkin, FoundMesh, FoundID))
	{
		Assign(P, FoundSkin, FoundMesh, FoundID);		
	}
	else
	{
		__NFUN_232__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("No matching or valid skins found (requested ", string(ReqGender)), string(ReqRace)), string(ReqBody)), "), using default mesh and no skin for "), string(P)));
		P.HeadSkin = none;
		P.HeadMesh = DefaultMesh;
	}
	return;
}
