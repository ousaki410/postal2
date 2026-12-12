Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.MapScreen.SetupEndKeys'
function SetupEndKeys()
{
	local int i;

	EndKeys.Remove(0, EndKeys.Length);
	J0x0D:

	Key = int(ViewportOwner.Actor.ConsoleCommand(__NFUN_168__("BINDING2KEYVAL \"QuickUseMap\"", string(i))));
	// End:0x7C
	if(__NFUN_155__(Key, 0))
	{
		EndKeys.Insert(i, 1);
		EndKeys[i] = Key;
	}
	__NFUN_165__(i);
	// End:0x0D
	if(!(__NFUN_154__(Key, 0)))
		goto J0x0D;
	return;
}
