Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:160 Names Offset:64 Exports Count:174 Exports Offset:29388 Imports Count:35 Imports Offset:29079
GUID:DF8743104616A45C88925187AE710A70
Generations Count:1
Performing command: 'obj decompile UWeb.HelloWeb.Query'
event Query()
{
	local @NULL Request;

	// End:0x4F
	if(__NFUN_132__(__NFUN_123__(Request.Username, "test"), __NFUN_123__(Request.Password, "test")))
	{
		Response.FailAuthentication("HelloWeb");
		return;
	}
	switch(Request.URI)
	{
		// End:0x23E
		case "/form.html":
			Response.SendText("<form method=post action=submit.html>");
			Response.SendText("<input type=edit name=TestEdit>");
			Response.SendText("<p><select multiple name=selecter>");
			Response.SendText("<option value=\"one\">Number One");
			Response.SendText("<option value=\"two\">Number Two");
			Response.SendText("<option value=\"three\">Number Three");
			Response.SendText("<option value=\"four\">Number Four");
			Response.SendText("</select><p>");
			Response.SendText("<input type=submit name=Submit value=Submit>");
			Response.SendText("</form>");
			// End:0x4C1
			break;
		// End:0x368
		case "/submit.html":
			Response.SendText("Thanks for submitting the form.<br>");
			Response.SendText(__NFUN_112__(__NFUN_112__("TestEdit was \"", Request.GetVariable("TestEdit")), "\"<p>"));
			Response.SendText("You selected these items:<br>");
			i = __NFUN_147__(Request.GetVariableCount("selecter"), 1);
			J0x315:

			// End:0x365 [Loop If]
			if(__NFUN_153__(i, 0))
			{
				Response.SendText(__NFUN_112__(__NFUN_112__("\"", Request.GetVariableNumber("selecter", i)), "\"<br>"));
				__NFUN_166__(i);
				// [Loop Continue]
				goto J0x315;
			}
			// End:0x4C1
			break;
		// End:0x428
		case "/include.html":
			Response.Subst("variable1", "This is variable 1");
			Response.Subst("variable2", "This is variable 2");
			Response.Subst("variable3", "This is variable 3");
			Response.IncludeUHTM("testinclude.html");
			// End:0x4C1
			break;
		// End:0xFFFF
		default:
			Response.SendText(__NFUN_112__("Hello web!  The current level is ", Level.Title));
			Response.SendText("<br>Click <a href=\"form.html\">this link</a> to go to a test form");
			// End:0x4C1
			break;
			break;
	}
	return;
}
