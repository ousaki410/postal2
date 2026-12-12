Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowBase.BuildObjectWithProperties'
static function BuildObjectWithProperties()
{
	local string Text;

	i = __NFUN_126__(Text, ",");
	// End:0x35
	if(__NFUN_154__(i, -1))
	{
		ObjectClass = Text;
		Text = "";		
	}
	else
	{
		ObjectClass = __NFUN_128__(Text, i);
		Text = __NFUN_127__(Text, __NFUN_146__(i, 1));
	}
	C = Class<Object>(DynamicLoadObject(ObjectClass, Class'Core.Class'));
	o = new C;
	J0x86:

	// End:0x296 [Loop If]
	if(__NFUN_123__(Text, ""))
	{
		i = __NFUN_126__(Text, "=");
		// End:0xF9
		if(__NFUN_154__(i, -1))
		{
			__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__("Missing value for property ", ObjectClass), "."), Text));
			PropertyName = Text;
			PropertyValue = "";			
		}
		else
		{
			PropertyName = __NFUN_128__(Text, i);
			Text = __NFUN_127__(Text, __NFUN_146__(i, 1));
		}
		// End:0x21E
		if(__NFUN_122__(__NFUN_128__(Text, 1), "\""))
		{
			i = InStrAfter(Text, "\"", 1);
			// End:0x183
			if(__NFUN_154__(i, -1))
			{
				__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__("Missing quote for ", ObjectClass), "."), PropertyName));
				return o;
			}
			PropertyValue = __NFUN_127__(Text, 1, __NFUN_147__(i, 1));
			temp = __NFUN_127__(Text, __NFUN_146__(i, 1), 1);
			// End:0x205
			if(__NFUN_130__(__NFUN_123__(temp, ""), __NFUN_123__(temp, ",")))
			{
				__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__("Missing comma after close quote for ", ObjectClass), "."), PropertyName));
			}
			Text = __NFUN_127__(Text, __NFUN_146__(i, 2));			
		}
		else
		{
			i = __NFUN_126__(Text, ",");
			// End:0x253
			if(__NFUN_154__(i, -1))
			{
				PropertyValue = Text;
				Text = "";				
			}
			else
			{
				PropertyValue = __NFUN_128__(Text, i);
				Text = __NFUN_127__(Text, __NFUN_146__(i, 1));
			}
		}
		o.SetPropertyText(PropertyName, PropertyValue);
		// [Loop Continue]
		goto J0x86;
	}
	return o;
	return;
}
