Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2WeaponPickup.GetCopy'
function GetCopy()
{
	local @NULL Other;

	// End:0x68
	if(__NFUN_130__(__NFUN_130__(__NFUN_129__(Level.Game.bIsSingleplayer), P2Pawn(Other).bShortSleeves), __NFUN_119__(ShortSleeveType, none)))
	{
		Copy = __NFUN_278__(ShortSleeveType, Other,,, rot(0, 0, 0));		
	}
	else
	{
		Copy = __NFUN_278__(InventoryType, Other,,, rot(0, 0, 0));
	}
	return;
}
