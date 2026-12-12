Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.HUD.AddTextMessage'
function AddTextMessage()
{
	local string M;

	i = 0;
	J0x07:

	// End:0x6E [Loop If]
	if(__NFUN_150__(i, 4))
	{
		// End:0x64
		if(__NFUN_122__(TextMessages[i], ""))
		{
			TextMessages[i] = M;
			MessageLife[i] = __NFUN_174__(Level.TimeSeconds, float(MessageClass.default.Lifetime));
			return;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	i = 0;
	J0x75:

	// End:0xBF [Loop If]
	if(__NFUN_150__(i, 3))
	{
		TextMessages[i] = TextMessages[__NFUN_146__(i, 1)];
		MessageLife[i] = MessageLife[__NFUN_146__(i, 1)];
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x75;
	}
	TextMessages[3] = M;
	MessageLife[3] = __NFUN_174__(Level.TimeSeconds, float(MessageClass.default.Lifetime));
	return;
}
