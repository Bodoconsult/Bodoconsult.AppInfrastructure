// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH. All rights reserved.

using System.Globalization;
using Bodoconsult.App.Abstractions.Helpers;

namespace Bodoconsult.App.Extensions;

/// <summary>
/// Extension methods for double class
/// </summary>
public static class DoubleExtensions
{
    /// <param name="value">Bool value to format as SQL</param>
    extension(double value)
    {
        /// <summary>
        /// Double value as SQL string
        /// </summary>
        /// <param name="formatString">Format string. Default 0</param>
        /// <returns>Value as SQL string formatted</returns>
        public string AsSqlString(string formatString = "0")
        {
            return value.ToString(formatString, CultureInfo.InvariantCulture);
        }

        /// <summary>
        /// Convert cm to pt
        /// </summary>
        /// <returns>Point pt</returns>
        public string FromCmToPoint()
        {
            var raw = MeasurementHelper.GetPtFromCm(value);
            var value1 = Math.Ceiling(raw);
            return value1.ToString("0");
        }
    }
}