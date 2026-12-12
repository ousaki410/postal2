Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.Aspect'
exec function Aspect()
{
	local float Aspect;

	X = 1600.0000000;
	Y = __NFUN_172__(X, Aspect);
	J0x1D:

	// End:0x49 [Loop If]
	if(__NFUN_177__(Y, float(900)))
	{
		__NFUN_182__(X, 0.9000000);
		__NFUN_182__(Y, 0.9000000);
		// [Loop Continue]
		goto J0x1D;
	}
	ConsoleCommand(__NFUN_112__(__NFUN_112__(__NFUN_168__("SETRES", string(int(X))), "x"), string(int(Y))));
	return;
}
