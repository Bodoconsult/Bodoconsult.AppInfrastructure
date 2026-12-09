// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.App.Abstractions.Interfaces;

namespace Bodoconsult.App.Abstractions.Extensions;

/// <summary>
/// Extenion methods for <see cref="TypoColor"/>
/// </summary>
public static class TypoColorExtensions
{
    /// <param name="color">Current color</param>
    extension(TypoColor color)
    {
        /// <summary>
        /// Get an HTML string like #000000 for a color
        /// </summary>
        /// <returns>HTML color string like #000000</returns>
        public string ToHtml()
        {
            return color.A == 255 ? 
                $"#{color.R:X2}{color.G:X2}{color.B:X2}" : 
                $"#{color.A:X2}{color.R:X2}{color.G:X2}{color.B:X2}";
        }

        /// <summary>
        /// Get an HTML string like #000000 for a color without leading #
        /// </summary>
        /// <returns>HTML color string like #000000</returns>
        public string ToHtml2()
        {
            return color.A == 255 ?
                $"{color.R:X2}{color.G:X2}{color.B:X2}" :
                $"{color.A:X2}{color.R:X2}{color.G:X2}{color.B:X2}";
        }

        /// <summary>
        /// Converts a <see cref="TypoColor"/> to a premultiplied Int32 - 4 byte ARGB structure.
        /// </summary>
        /// <returns>The ARGB int representation of the color</returns>
        public int ToArgbInt()
        {
            var a = color.A + 1;
            var col = (color.A << 24) | ((byte)((color.R * a) >> 8) << 16) | ((byte)((color.G * a) >> 8) << 8) | (byte)((color.B * a) >> 8);
            return col;
        }

        /// <summary>
        /// Converts a <see cref="TypoColor"/> to an int value
        /// </summary>
        /// <returns>The int representation of the color</returns>
        public int ToInt()
        {
            ToRgba(color, out var r, out var g, out var b, out var a);
            var argb = a << 24 | r << 16 | g << 8 | b;
            return argb;
        }

        /// <summary>
        /// Converts a <see cref="TypoColor"/> to an RGB int value
        /// </summary>
        /// <returns>The int representation of the color</returns>
        public int ToRgbInt()
        {
            var rgb = (color.R << 16) | (color.G << 8) | color.B;
            return rgb;
        }
    }

    private static void ToRgba(TypoColor color, out byte r, out byte g, out byte b, out byte a)
    {
        a = (byte)(color.A * 255f);
        r = (byte)(color.R * 255f);
        g = (byte)(color.G * 255f);
        b = (byte)(color.B * 255f);
    }
}