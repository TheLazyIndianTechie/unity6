using System;
using UnityEngine;
using UnityEditor;
using UnityEngine.Profiling;
using Unity.Pipeline.Commands;

namespace Unity6Skill.Editor
{
    /// <summary>
    /// Native Unity Pipeline CLI commands for profiling, memory snapshots, and performance analysis.
    /// Exposed directly to the modern `unity` CLI via com.unity.pipeline attributes.
    /// </summary>
    public static class PipelineProfilerCommands
    {
        [CliCommand("profile-analyze", "Analyze active frame rate, memory usage, and draw calls natively inside Unity.")]
        public static string AnalyzePerformance(
            [CliArg("platform", "Target platform (Mobile, Standalone, WebGL)", Required = false)] string platform = "Mobile")
        {
            long totalAllocatedMemory = Profiler.GetTotalAllocatedMemoryLong() / (1024 * 1024);
            long totalReservedMemory = Profiler.GetTotalReservedMemoryLong() / (1024 * 1024);
            long unusedReservedMemory = Profiler.GetTotalUnusedReservedMemoryLong() / (1024 * 1024);
            long monoHeapSize = Profiler.GetMonoHeapSizeLong() / (1024 * 1024);
            long monoUsedSize = Profiler.GetMonoUsedSizeLong() / (1024 * 1024);

            string report = $"=== Unity 6 Pipeline Native Profiler Diagnostics ===\n" +
                            $"Target Platform:       {platform}\n" +
                            $"Total Allocated RAM:  {totalAllocatedMemory} MB\n" +
                            $"Total Reserved RAM:   {totalReservedMemory} MB\n" +
                            $"Unused Reserved RAM:  {unusedReservedMemory} MB\n" +
                            $"Mono Heap Size:       {monoHeapSize} MB\n" +
                            $"Mono Used Size:       {monoUsedSize} MB\n" +
                            $"Target Frame Rate:    {Application.targetFrameRate} FPS\n";

            Debug.Log(report);
            return report;
        }

        [CliCommand("profile-snapshot", "Take a native memory snapshot and save to project folder.")]
        public static bool TakeMemorySnapshot(
            [CliArg("outputPath", "Path to save memory snapshot file", Required = true)] string outputPath)
        {
            try
            {
                System.IO.Directory.CreateDirectory(System.IO.Path.GetDirectoryName(outputPath));
                MemoryProfiler.TakeSnapshot(outputPath, (path, result) =>
                {
                    Debug.Log($"[Pipeline] Memory snapshot result for '{path}': {result}");
                });
                return true;
            }
            catch (Exception ex)
            {
                Debug.LogError($"[Pipeline] Failed to capture memory snapshot: {ex.Message}");
                return false;
            }
        }
    }
}
