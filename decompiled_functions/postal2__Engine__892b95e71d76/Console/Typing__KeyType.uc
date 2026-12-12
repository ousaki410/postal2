Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Console.Typing.KeyType'
function KeyType()
{
	local byte Key;

	// End:0x16
	if(__NFUN_132__(bIgnoreKeys, bTypingKey))
	{
		return true;
	}
	// End:0x5B
	if(__NFUN_153__(int(Key), 32))
	{
		// End:0x45
		if(__NFUN_123__(Unicode, ""))
		{
			TypedStr = __NFUN_112__(TypedStr, Unicode);			
		}
		else
		{
			TypedStr = __NFUN_112__(TypedStr, __NFUN_236__(int(Key)));
		}
	}
	return true;
	return;
}
