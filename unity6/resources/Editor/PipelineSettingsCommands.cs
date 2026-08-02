using System;
using UnityEngine;
using UnityEditor;
using Unity.Pipeline.Commands;

namespace Unity6Skill.Editor
{
    /// <summary>
    /// Native Unity Pipeline CLI commands for project settings and graphics API configuration.
    /// </summary>
    public static class PipelineSettingsCommands
    {
        [CliCommand("set-color-space", "Set project active color space (Linear or Gamma).")]
        public static bool SetColorSpace(
            [CliArg("space", "Color space name: Linear or Gamma", Required = true)] string space)
        {
            if (space.Equals("Linear", StringComparison.OrdinalIgnoreCase))
            {
                PlayerSettings.colorSpace = ColorSpace.Linear;
                Debug.Log("[Pipeline] Active ColorSpace set to Linear.");
                return true;
            }
            else if (space.Equals("Gamma", StringComparison.OrdinalIgnoreCase))
            {
                PlayerSettings.colorSpace = ColorSpace.Gamma;
                Debug.Log("[Pipeline] Active ColorSpace set to Gamma.");
                return true;
            }
            else
            {
                Debug.LogError($"[Pipeline] Invalid color space: {space}. Allowed values are Linear or Gamma.");
                return false;
            }
        }
    }
}
