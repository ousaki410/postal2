Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.ChamelHead.GetSkin'
static function GetSkin()
{
	local @NULL P;

	NewSkin = Material(DynamicLoadObject(SkinName, Class'Engine.Material'));
	// End:0x58
	if(__NFUN_114__(NewSkin, none))
	{
		__NFUN_232__(__NFUN_112__(__NFUN_112__(__NFUN_112__("Couldn't find skin '", SkinName), "' for "), string(P)));
	}
	return NewSkin;
	return;
}
