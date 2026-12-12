Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PartnerRadioWeapon.GetOffset'
function GetOffset()
{
	local @NULL Dir;

	__NFUN_229__(Dir, X, Y, Z);
	return __NFUN_215__(__NFUN_215__(__NFUN_212__(X, offset.X), __NFUN_212__(Y, offset.Y)), __NFUN_212__(Z, offset.Z));
	return;
}
