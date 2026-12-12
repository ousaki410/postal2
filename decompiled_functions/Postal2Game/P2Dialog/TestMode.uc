Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Dialog.TestMode'
function TestMode()
{
	local int i;

	// End:0x147
	if(__NFUN_130__(__NFUN_119__(P2GameInfo(Level.Game), none), __NFUN_129__(P2GameInfo(Level.Game).bDialogTestMode)))
	{
		P2GameInfo(Level.Game).bDialogTestMode = true;
		Preload = true;
		MemUsage = 3;
		__NFUN_231__(__NFUN_168__(string(self), "TestMode(): BEGIN"));
		i = 0;
		J0x8D:

		// End:0x12F [Loop If]
		if(__NFUN_150__(i, TestModeClasses.Length))
		{
			DialogClass = Class<P2Dialog>(DynamicLoadObject(string(TestModeClasses[i]), Class'Core.Class', true));
			// End:0xDD
			if(__NFUN_119__(DialogClass, none))
			{
				dialog = __NFUN_278__(DialogClass);
				// [Explicit Continue]
				goto J0x125;
			}
			__NFUN_231__(__NFUN_112__(__NFUN_168__(string(self), "TestMode(): ERROR: Couldn't load P2Dialog class "), string(TestModeClasses[i])));
			J0x125:

			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x8D;
		}
		__NFUN_231__(__NFUN_168__(string(self), "TestMode(): END"));
	}
	return;
}
