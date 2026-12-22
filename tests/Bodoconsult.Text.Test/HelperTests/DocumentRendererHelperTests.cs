// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using Bodoconsult.App.Abstractions.Interfaces;
using Bodoconsult.Text.Helpers;
using NUnit.Framework;

namespace Bodoconsult.Text.Test.HelperTests;

[TestFixture]
public class DocumentRendererHelperTests
{
    [TestCase(2, PageNumberFormat.UpperLatin, "B")]
    [TestCase(1, PageNumberFormat.UpperLatin, "A")]
    [TestCase(2, PageNumberFormat.LowerLatin, "b")]
    [TestCase(1, PageNumberFormat.LowerLatin, "a")]
    [TestCase(2, PageNumberFormat.LowerRoman, "ii")]
    [TestCase(1, PageNumberFormat.LowerRoman, "i")]
    [TestCase(2, PageNumberFormat.UpperRoman, "II")]
    [TestCase(1, PageNumberFormat.UpperRoman, "I")]
    [TestCase(2, PageNumberFormat.Decimal, "2")]
    [TestCase(1, PageNumberFormat.Decimal, "1")]
    public void GetFormattedNumber_ValidPageNumber_CorrectFormatted(int pageNumber, PageNumberFormat pageNumberFormat, string expectedResult)
    {
        // Arrange 

        // Act
        var result = DocumentRendererHelper.GetFormattedNumber(pageNumber, pageNumberFormat);

        // Assert
        Assert.That(result, Is.EqualTo(expectedResult));
    }
}