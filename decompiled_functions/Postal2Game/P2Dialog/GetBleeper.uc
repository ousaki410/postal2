Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Dialog.GetBleeper'
function GetBleeper()
{
	local @NULL ReturnValue;

	i = 0;
	J0x07:

	// End:0x3C [Loop If]
	if(__NFUN_150__(i, Bleepers.Length))
	{
		// End:0x32
		if(Bleepers[i].IsAvailable())
		{
			// [Explicit Break]
			goto J0x3C;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	J0x3C:

	// End:0x6C
	if(__NFUN_154__(i, Bleepers.Length))
	{
		Bleepers.Insert(i, 1);
		Bleepers[i] = __NFUN_278__(Class'FPSGame.Bleeper');
	}
	return Bleepers[i];
	return;
}
