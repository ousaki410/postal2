Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfo.GetDialogObj'
function GetDialogObj()
{
	local string strClass;

	dialog = none;
	i = 0;
	J0x0E:

	// End:0x5B [Loop If]
	if(__NFUN_150__(i, Dialogs.Length))
	{
		// End:0x51
		if(__NFUN_122__(Dialogs[i].strClass, strClass))
		{
			dialog = Dialogs[i].dialog;
			// [Explicit Break]
			goto J0x5B;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x0E;
	}
	J0x5B:

	// End:0x15A
	if(__NFUN_114__(dialog, none))
	{
		DialogClass = Class<P2Dialog>(DynamicLoadObject(strClass, Class'Core.Class'));
		// End:0x118
		if(__NFUN_119__(DialogClass, none))
		{
			dialog = __NFUN_278__(DialogClass);
			// End:0xE0
			if(__NFUN_119__(dialog, none))
			{
				Dialogs.Insert(i, 1);
				Dialogs[i].dialog = dialog;
				Dialogs[i].strClass = strClass;				
			}
			else
			{
				__NFUN_232__(__NFUN_112__("GetDialogObj() - spawn failed for class ", string(DialogClass)));
			}			
		}
		else
		{
			__NFUN_232__(__NFUN_112__("GetDialogObj() - DynamicLoadObject() failed using name ", strClass));
		}
	}
	return dialog;
	return;
}
