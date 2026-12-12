Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfo.GetChameleon'
function GetChameleon()
{
	local @NULL ReturnValue;

	// End:0x40
	if(__NFUN_114__(myChameleon, none))
	{
		myChameleon = __NFUN_278__(ChameleonClass);
		// End:0x40
		if(__NFUN_114__(myChameleon, none))
		{
			__NFUN_232__(__NFUN_112__("Couldn't spawn ", string(ChameleonClass)));
		}
	}
	return myChameleon;
	return;
}
