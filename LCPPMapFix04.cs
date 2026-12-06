using System;
using System.IO;
using System.Diagnostics;
using Rage;
using Rage.Native;

[assembly: Rage.Attributes.Plugin("LCPP Map Fix 04", Author="LCPP Map Fix", EntryPoint="EntryPoint.Main", ShouldTickInPauseMenu=true)]

public static class EntryPoint
{
    // The build script replaces this placeholder with the local game log path.
    private const string LogPath = @"__WORLDTRAVEL_LOG_PATH__";

    static bool InLC()
    {
        try
        {
            using (var f = new FileStream(LogPath, FileMode.Open, FileAccess.Read, FileShare.ReadWrite))
            using (var r = new StreamReader(f))
            {
                string s = r.ReadToEnd();
                return s.LastIndexOf("CreateMinimap: entered Liberty City", StringComparison.Ordinal) >
                    Math.Max(s.LastIndexOf("CreateMinimap: left Liberty City", StringComparison.Ordinal),
                             s.LastIndexOf("Farlods Patch Done!", StringComparison.Ordinal));
            }
        }
        catch (IOException) { return false; }
    }

    public static void Main()
    {
        bool active = false;
        var t = Stopwatch.StartNew();
        long next = 0;
        Game.LogTrivial("[LCPP04] START");
        try
        {
            while (true)
            {
                if (t.ElapsedMilliseconds >= next)
                {
                    next = t.ElapsedMilliseconds + 1000;
                    bool lc = InLC();
                    if (lc != active)
                    {
                        active = lc;
                        Game.LogTrivial("[LCPP04] Active: " + active);
                    }
                }
                if (active)
                {
                    NativeFunction.CallByHash<int>(0x75A9A10948D1DEA6UL, 14, true, -1);
                    NativeFunction.CallByHash<int>(0xE81B7D2A3DAB2D81UL);
                    NativeFunction.CallByHash<int>(0x59E727A1C9D3E31AUL, 0xF9DFB975U, 5490.0f, -2697.0f, 0, 0);
                }
                GameFiber.Yield();
            }
        }
        catch (Exception e) { Game.LogTrivial("[LCPP04] ERROR: " + e); }
    }
}
