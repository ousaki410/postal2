Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:388 Names Offset:64 Exports Count:799 Exports Offset:57079 Imports Count:17 Imports Offset:56927
GUID:DC90201245F52505F48B139058777584
Generations Count:1
Performing command: 'obj decompile Core.SimpleCommandlet.Main'
function Main()
{
	local string Parms;

	__NFUN_231__("Simple commandlet says hi.");
	__NFUN_231__("Testing function calling.");
	temp = TestFunction();
	__NFUN_231__(__NFUN_168__("Function call returned", string(temp)));
	__NFUN_231__("Testing cast to int.");
	floattemp = 3.0000000;
	temp = int(floattemp);
	__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__("Temp is cast from ", string(floattemp)), " to "), string(temp)));
	__NFUN_231__("Testing min()");
	temp = __NFUN_249__(32, TestFunction());
	__NFUN_231__(__NFUN_112__("Temp is min(32, 666): ", string(temp)));
	textstring = "wookie";
	__NFUN_231__(__NFUN_112__("3 is a ", __NFUN_128__(textstring, 3)));
	otherstring = "skywalker";
	otherstring = __NFUN_127__(otherstring, __NFUN_126__(otherstring, "a"));
	__NFUN_231__(__NFUN_168__("otherstring:", otherstring));
	return 0;
	return;
}
