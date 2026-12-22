// Copyright (c) Bodoconsult EDV-Dienstleistungen GmbH.  All rights reserved.

using System;
using System.IO;
using Bodoconsult.Text.Documents;
using Bodoconsult.Text.Helpers;
using Bodoconsult.Text.Test.Helpers;
using Bodoconsult.Text.Test.TestData;
using NUnit.Framework;

namespace Bodoconsult.Text.Test.Documents;

[TestFixture]
internal class BaseDocumentFactoryTests
{
    [Test]
    public void Ctor_ValidSetup_PropsSetCorrectly()
    {
        // Arrange 

        // Act  
        var report = new TestReportFactory();

        // Assert
        Assert.That(report.Document, Is.Not.Null);
        Assert.That(report.CurrentSection, Is.Null);
    }

    [Test]
    public void CreateNewSection_ValidSetup_SectionCreatedAndLoaded()
    {
        // Arrange 
        var report = new TestReportFactory();

        // Act  
        report.CreateNewSection("Body");

        // Assert
        Assert.That(report.Document, Is.Not.Null);
        Assert.That(report.CurrentSection, Is.Not.Null);
    }

    [Test]
    public void LoadDocumentMetaData_ValidSetup_MetaDataLoaded()
    {
        // Arrange 
        var report = new TestReportFactory();
        var metaData = new DocumentMetaData();

        // Act  
        report.LoadDocumentMetaData(metaData);

        // Assert
        Assert.That(report.DocumentMetaData, Is.Not.Null);
        Assert.That(report.DocumentMetaData, Is.EqualTo(metaData));
    }

    [Test]
    public void LoadStyleset_ValidSetup_StyleSetLoaded()
    {
        // Arrange 
        var report = new TestReportFactory();
        var styleset = StylesetHelper.CreateDefaultStyleset();

        // Act  
        report.LoadStyleset(styleset);

        // Assert
        Assert.That(report.Styleset, Is.Not.Null);
        Assert.That(report.Styleset, Is.EqualTo(styleset));
    }

    [Test]
    public void PrepareTheDocument_ValidSetup_MetadataAndStyleSetLoadedBodySectionCreated()
    {
        // Arrange 
        var report = new TestReportFactory();

        // Act  
        report.PrepareTheDocument();

        // Assert
        Assert.That(report.Styleset, Is.Not.Null);
        Assert.That(report.CurrentSection, Is.Not.Null);

        Assert.That(report.Document.ChildBlocks.Count, Is.EqualTo(3));
        Assert.That(report.Document.ChildBlocks[0].GetType(), Is.EqualTo(typeof(DocumentMetaData)));
        Assert.That(report.Document.ChildBlocks[1].GetType(), Is.EqualTo(typeof(Styleset)));
        Assert.That(report.Document.ChildBlocks[2].GetType(), Is.EqualTo(typeof(Section)));
    }

    [Test]
    public void AddHeading_Level1_Heading1Added()
    {
        // Arrange 
        var report = new TestReportFactory();
        report.PrepareTheDocument();

        // Act  
        report.AddHeading(HeadingLevel.Level1, "Blubb");

        // Assert
        var section = report.Document.ChildBlocks[2] as Section;
        Assert.That(section, Is.Not.Null);

        Assert.That(report.Styleset, Is.Not.Null);
        Assert.That(report.CurrentSection, Is.Not.Null);

        Assert.That(section.ChildBlocks.Count, Is.EqualTo(1));
        Assert.That(section.ChildBlocks[0].GetType(), Is.EqualTo(typeof(Heading1)));
    }

    [Test]
    public void AddHeading_Level2_Heading2Added()
    {
        // Arrange 
        var report = new TestReportFactory();
        report.PrepareTheDocument();

        // Act  
        report.AddHeading(HeadingLevel.Level2, "Blubb");

        // Assert
        var section = report.Document.ChildBlocks[2] as Section;
        Assert.That(section, Is.Not.Null);

        Assert.That(report.Styleset, Is.Not.Null);
        Assert.That(report.CurrentSection, Is.Not.Null);

        Assert.That(section.ChildBlocks.Count, Is.EqualTo(1));
        Assert.That(section.ChildBlocks[0].GetType(), Is.EqualTo(typeof(Heading2)));
    }

    [Test]
    public void AddHeading_Level3_Heading3Added()
    {
        // Arrange 
        var report = new TestReportFactory();
        report.PrepareTheDocument();

        // Act  
        report.AddHeading(HeadingLevel.Level3, "Blubb");

        // Assert
        var section = report.Document.ChildBlocks[2] as Section;
        Assert.That(section, Is.Not.Null);

        Assert.That(report.Styleset, Is.Not.Null);
        Assert.That(report.CurrentSection, Is.Not.Null);

        Assert.That(section.ChildBlocks.Count, Is.EqualTo(1));
        Assert.That(section.ChildBlocks[0].GetType(), Is.EqualTo(typeof(Heading3)));
    }

    [Test]
    public void AddHeading_Level4_Heading4Added()
    {
        // Arrange 
        var report = new TestReportFactory();
        report.PrepareTheDocument();

        // Act  
        report.AddHeading(HeadingLevel.Level4, "Blubb");

        // Assert
        var section = report.Document.ChildBlocks[2] as Section;
        Assert.That(section, Is.Not.Null);

        Assert.That(report.Styleset, Is.Not.Null);
        Assert.That(report.CurrentSection, Is.Not.Null);

        Assert.That(section.ChildBlocks.Count, Is.EqualTo(1));
        Assert.That(section.ChildBlocks[0].GetType(), Is.EqualTo(typeof(Heading4)));
    }

    [Test]
    public void AddHeading_Level5_Heading5Added()
    {
        // Arrange 
        var report = new TestReportFactory();
        report.PrepareTheDocument();

        // Act  
        report.AddHeading(HeadingLevel.Level5, "Blubb");

        // Assert
        var section = report.Document.ChildBlocks[2] as Section;
        Assert.That(section, Is.Not.Null);

        Assert.That(report.Styleset, Is.Not.Null);
        Assert.That(report.CurrentSection, Is.Not.Null);

        Assert.That(section.ChildBlocks.Count, Is.EqualTo(1));
        Assert.That(section.ChildBlocks[0].GetType(), Is.EqualTo(typeof(Heading5)));
    }

    [Test]
    public void AddParagraph_Paragraph_ParagraphAdded()
    {
        // Arrange 
        var report = new TestReportFactory();
        report.PrepareTheDocument();

        // Act  
        report.AddParagraph(ParagraphType.Paragraph, "Blubb");

        // Assert
        var section = report.Document.ChildBlocks[2] as Section;
        Assert.That(section, Is.Not.Null);

        Assert.That(report.Styleset, Is.Not.Null);
        Assert.That(report.CurrentSection, Is.Not.Null);

        Assert.That(section.ChildBlocks.Count, Is.EqualTo(1));
        Assert.That(section.ChildBlocks[0].GetType(), Is.EqualTo(typeof(Paragraph)));
    }

    [Test]
    public void AddParagraph_Citation_CitationAdded()
    {
        // Arrange 
        var report = new TestReportFactory();
        report.PrepareTheDocument();

        // Act  
        report.AddParagraph(ParagraphType.Citation, "Blubb");

        // Assert
        var section = report.Document.ChildBlocks[2] as Section;
        Assert.That(section, Is.Not.Null);

        Assert.That(report.Styleset, Is.Not.Null);
        Assert.That(report.CurrentSection, Is.Not.Null);

        Assert.That(section.ChildBlocks.Count, Is.EqualTo(1));
        Assert.That(section.ChildBlocks[0].GetType(), Is.EqualTo(typeof(Citation)));
    }

    [Test]
    public void AddParagraph_Code_CodeAdded()
    {
        // Arrange 
        var report = new TestReportFactory();
        report.PrepareTheDocument();

        // Act  
        report.AddParagraph(ParagraphType.Code, "Blubb");

        // Assert
        var section = report.Document.ChildBlocks[2] as Section;
        Assert.That(section, Is.Not.Null);

        Assert.That(report.Styleset, Is.Not.Null);
        Assert.That(report.CurrentSection, Is.Not.Null);

        Assert.That(section.ChildBlocks.Count, Is.EqualTo(1));
        Assert.That(section.ChildBlocks[0].GetType(), Is.EqualTo(typeof(Code)));
    }

    [Test]
    public void AddParagraph_Center_CenterAdded()
    {
        // Arrange 
        var report = new TestReportFactory();
        report.PrepareTheDocument();

        // Act  
        report.AddParagraph(ParagraphType.ParagraphCenter, "Blubb");

        // Assert
        var section = report.Document.ChildBlocks[2] as Section;
        Assert.That(section, Is.Not.Null);

        Assert.That(report.Styleset, Is.Not.Null);
        Assert.That(report.CurrentSection, Is.Not.Null);

        Assert.That(section.ChildBlocks.Count, Is.EqualTo(1));
        Assert.That(section.ChildBlocks[0].GetType(), Is.EqualTo(typeof(ParagraphCenter)));
    }

    [Test]
    public void AddParagraph_Right_RightAdded()
    {
        // Arrange 
        var report = new TestReportFactory();
        report.PrepareTheDocument();

        // Act  
        report.AddParagraph(ParagraphType.ParagraphRight, "Blubb");

        // Assert
        var section = report.Document.ChildBlocks[2] as Section;
        Assert.That(section, Is.Not.Null);

        Assert.That(report.Styleset, Is.Not.Null);
        Assert.That(report.CurrentSection, Is.Not.Null);

        Assert.That(section.ChildBlocks.Count, Is.EqualTo(1));
        Assert.That(section.ChildBlocks[0].GetType(), Is.EqualTo(typeof(ParagraphRight)));
    }

    [Test]
    public void AddParagraph_Justify_JustifyAdded()
    {
        // Arrange 
        var report = new TestReportFactory();
        report.PrepareTheDocument();

        // Act  
        report.AddParagraph(ParagraphType.ParagraphJustify, "Blubb");

        // Assert
        var section = report.Document.ChildBlocks[2] as Section;
        Assert.That(section, Is.Not.Null);

        Assert.That(report.Styleset, Is.Not.Null);
        Assert.That(report.CurrentSection, Is.Not.Null);

        Assert.That(section.ChildBlocks.Count, Is.EqualTo(1));
        Assert.That(section.ChildBlocks[0].GetType(), Is.EqualTo(typeof(ParagraphJustify)));
    }

    [Test]
    public void AddParagraph_Info_InfoAdded()
    {
        // Arrange 
        var report = new TestReportFactory();
        report.PrepareTheDocument();

        // Act  
        report.AddParagraph(ParagraphType.Info, "Blubb");

        // Assert
        var section = report.Document.ChildBlocks[2] as Section;
        Assert.That(section, Is.Not.Null);

        Assert.That(report.Styleset, Is.Not.Null);
        Assert.That(report.CurrentSection, Is.Not.Null);

        Assert.That(section.ChildBlocks.Count, Is.EqualTo(1));
        Assert.That(section.ChildBlocks[0].GetType(), Is.EqualTo(typeof(Info)));
    }

    [Test]
    public void AddParagraph_Error_ErrorAdded()
    {
        // Arrange 
        var report = new TestReportFactory();
        report.PrepareTheDocument();

        // Act  
        report.AddParagraph(ParagraphType.Error, "Blubb");

        // Assert
        var section = report.Document.ChildBlocks[2] as Section;
        Assert.That(section, Is.Not.Null);

        Assert.That(report.Styleset, Is.Not.Null);
        Assert.That(report.CurrentSection, Is.Not.Null);

        Assert.That(section.ChildBlocks.Count, Is.EqualTo(1));
        Assert.That(section.ChildBlocks[0].GetType(), Is.EqualTo(typeof(Error)));
    }

    [Test]
    public void AddParagraph_Warning_WarningAdded()
    {
        // Arrange 
        var report = new TestReportFactory();
        report.PrepareTheDocument();

        // Act  
        report.AddParagraph(ParagraphType.Warning, "Blubb");

        // Assert
        var section = report.Document.ChildBlocks[2] as Section;
        Assert.That(section, Is.Not.Null);

        Assert.That(report.Styleset, Is.Not.Null);
        Assert.That(report.CurrentSection, Is.Not.Null);

        Assert.That(section.ChildBlocks.Count, Is.EqualTo(1));
        Assert.That(section.ChildBlocks[0].GetType(), Is.EqualTo(typeof(Warning)));
    }

    [Test]
    public void AddParagraph_SubHeader_WarningAdded()
    {
        // Arrange 
        var report = new TestReportFactory();
        report.PrepareTheDocument();

        // Act  
        report.AddParagraph(ParagraphType.SubHeader, "Blubb");

        // Assert
        var section = report.Document.ChildBlocks[2] as Section;
        Assert.That(section, Is.Not.Null);

        Assert.That(report.Styleset, Is.Not.Null);
        Assert.That(report.CurrentSection, Is.Not.Null);

        Assert.That(section.ChildBlocks.Count, Is.EqualTo(1));
        Assert.That(section.ChildBlocks[0].GetType(), Is.EqualTo(typeof(SubHeader)));
    }

    [Test]
    public void AddParagraph_Titel_TitelAdded()
    {
        // Arrange 
        var report = new TestReportFactory();
        report.PrepareTheDocument();

        // Act  
        report.AddParagraph(ParagraphType.Title, "Blubb");

        // Assert
        var section = report.Document.ChildBlocks[2] as Section;
        Assert.That(section, Is.Not.Null);

        Assert.That(report.Styleset, Is.Not.Null);
        Assert.That(report.CurrentSection, Is.Not.Null);

        Assert.That(section.ChildBlocks.Count, Is.EqualTo(1));
        Assert.That(section.ChildBlocks[0].GetType(), Is.EqualTo(typeof(Title)));
    }

    [Test]
    public void AddParagraph_Subtitel_SubtitelAdded()
    {
        // Arrange 
        var report = new TestReportFactory();
        report.PrepareTheDocument();

        // Act  
        report.AddParagraph(ParagraphType.SubTitle, "Blubb");

        // Assert
        var section = report.Document.ChildBlocks[2] as Section;
        Assert.That(section, Is.Not.Null);

        Assert.That(report.Styleset, Is.Not.Null);
        Assert.That(report.CurrentSection, Is.Not.Null);

        Assert.That(section.ChildBlocks.Count, Is.EqualTo(1));
        Assert.That(section.ChildBlocks[0].GetType(), Is.EqualTo(typeof(Subtitle)));
    }

    [Test]
    public void AddParagraph_SectionTitel_SectionTitelAdded()
    {
        // Arrange 
        var report = new TestReportFactory();
        report.PrepareTheDocument();

        // Act  
        report.AddParagraph(ParagraphType.SectionTitle, "Blubb");

        // Assert
        var section = report.Document.ChildBlocks[2] as Section;
        Assert.That(section, Is.Not.Null);

        Assert.That(report.Styleset, Is.Not.Null);
        Assert.That(report.CurrentSection, Is.Not.Null);

        Assert.That(section.ChildBlocks.Count, Is.EqualTo(1));
        Assert.That(section.ChildBlocks[0].GetType(), Is.EqualTo(typeof(SectionTitle)));
    }

    [Test]
    public void AddParagraph_SectionSubtitel_SectionSubtitelAdded()
    {
        // Arrange 
        var report = new TestReportFactory();
        report.PrepareTheDocument();

        // Act  
        report.AddParagraph(ParagraphType.SectionSubtitle, "Blubb");

        // Assert
        var section = report.Document.ChildBlocks[2] as Section;
        Assert.That(section, Is.Not.Null);

        Assert.That(report.Styleset, Is.Not.Null);
        Assert.That(report.CurrentSection, Is.Not.Null);

        Assert.That(section.ChildBlocks.Count, Is.EqualTo(1));
        Assert.That(section.ChildBlocks[0].GetType(), Is.EqualTo(typeof(SectionSubtitle)));
    }

    [Test]
    public void AddTable_TableFromDataTable_TableAdded()
    {
        // Arrange 
        var report = new TestReportFactory();
        report.PrepareTheDocument();

        // Act  
        report.AddTable(DataHelper.GetDataTable(), "Blubb");

        // Assert
        var section = report.Document.ChildBlocks[2] as Section;
        Assert.That(section, Is.Not.Null);

        Assert.That(report.Styleset, Is.Not.Null);
        Assert.That(report.CurrentSection, Is.Not.Null);

        Assert.That(section.ChildBlocks.Count, Is.EqualTo(1));
        Assert.That(section.ChildBlocks[0].GetType(), Is.EqualTo(typeof(Table)));
    }


    [Test]
    public void AddTable_TableFromStringTable_TableAdded()
    {
        // Arrange 
        var report = new TestReportFactory();
        report.PrepareTheDocument();

        // Act  
        report.AddTable(DataHelper.GetStringTable(), "Blubb");

        // Assert
        var section = report.Document.ChildBlocks[2] as Section;
        Assert.That(section, Is.Not.Null);

        Assert.That(report.Styleset, Is.Not.Null);
        Assert.That(report.CurrentSection, Is.Not.Null);

        Assert.That(section.ChildBlocks.Count, Is.EqualTo(1));
        Assert.That(section.ChildBlocks[0].GetType(), Is.EqualTo(typeof(Table)));
    }

    [Test]
    public void GetBlocks_NoTags_Returns1Block()
    {
        // Arrange 
        const string textBlock = "Test";

        // Act  
        var result = BaseDocumentFactory.GetBlocks(textBlock);

        // Assert
        Assert.That(result.Length, Is.EqualTo(1));
        Assert.That(result[0], Is.EqualTo("<P>Test"));
    }

    [Test]
    public void GetBlocks_2ParagraphTags_Returns2Blocks()
    {
        // Arrange 
        const string textBlock = "<p>Test</p><p>Test2</p>";

        // Act  
        var result = BaseDocumentFactory.GetBlocks(textBlock);

        // Assert
        Assert.That(result.Length, Is.EqualTo(2));
        Assert.That(result[0], Is.EqualTo("<P>Test"));
        Assert.That(result[1], Is.EqualTo("<P>Test2"));
    }

    [Test]
    public void GetBlocks_3ParagraphTags_Returns3Blocks()
    {
        // Arrange 
        const string textBlock = "<p>Test</p><p>Test2</p><p>Test3</p>";

        // Act  
        var result = BaseDocumentFactory.GetBlocks(textBlock);

        // Assert
        Assert.That(result.Length, Is.EqualTo(3));
        Assert.That(result[0], Is.EqualTo("<P>Test"));
        Assert.That(result[1], Is.EqualTo("<P>Test2"));
        Assert.That(result[2], Is.EqualTo("<P>Test3"));
    }

    [Test]
    public void GetBlocks_2ParagraphTags1Image_Returns3Blocks()
    {
        // Arrange 
        const string textBlock = "<p>Test</p><image src=\"blubb.png\" title=\"Test2\" height=\"300\"/><p>Test3</p>";

        // Act  
        var result = BaseDocumentFactory.GetBlocks(textBlock);

        // Assert
        Assert.That(result.Length, Is.EqualTo(3));
        Assert.That(result[0], Is.EqualTo("<P>Test"));
        Assert.That(result[1], Is.EqualTo("<Image src=\"blubb.png\" title=\"Test2\" height=\"300\""));
        Assert.That(result[2], Is.EqualTo("<P>Test3"));
    }

    [Test]
    public void GetBlocks_InlineImage_Returns3Blocks()
    {
        // Arrange 
        const string textBlock = "<p>Test<image src=\"blubb.png\" title=\"Test2\" height=\"300\"/>Test3</p>";

        // Act  
        var result = BaseDocumentFactory.GetBlocks(textBlock);

        // Assert
        Assert.That(result.Length, Is.EqualTo(3));
        Assert.That(result[0], Is.EqualTo("<P>Test"));
        Assert.That(result[1], Is.EqualTo("<Image src=\"blubb.png\" title=\"Test2\" height=\"300\""));
        Assert.That(result[2], Is.EqualTo("<P>Test3"));
    }

    [Test]
    public void AddImage_ImageAsPath_ImageAdded()
    {
        // Arrange 
        var report = new TestReportFactory();
        report.PrepareTheDocument();

        // Act  
        report.AddImage("blubb", TestHelper.TestChartImage, 300, 300);

        // Assert
        var section = report.Document.ChildBlocks[2] as Section;
        Assert.That(section, Is.Not.Null);

        Assert.That(report.Styleset, Is.Not.Null);
        Assert.That(report.CurrentSection, Is.Not.Null);

        Assert.That(section.ChildBlocks.Count, Is.EqualTo(1));
        Assert.That(section.ChildBlocks[0].GetType(), Is.EqualTo(typeof(Image)));
    }

    [Test]
    public void AddImage_ImageAsMemoryStream_ImageAdded()
    {
        // Arrange 
        var report = new TestReportFactory();
        report.PrepareTheDocument();

        var ms = new MemoryStream(File.ReadAllBytes(TestHelper.TestChartImage));

        // Act  
        report.AddImage("blubb.png", ms, "blubb.png", 300, 300);

        // Assert
        var section = report.Document.ChildBlocks[2] as Section;
        Assert.That(section, Is.Not.Null);

        Assert.That(report.Styleset, Is.Not.Null);
        Assert.That(report.CurrentSection, Is.Not.Null);

        Assert.That(section.ChildBlocks.Count, Is.EqualTo(1));
        Assert.That(section.ChildBlocks[0].GetType(), Is.EqualTo(typeof(Image)));
    }

    [Test]
    public void AddImage_ImageAsResourcePath_ImageAdded()
    {
        // Arrange 
        var report = new TestReportFactory
        {
            ImageFromResourceDelegate = LoadImageFromResource
        };
        report.PrepareTheDocument();

        var resourcePath = $"resx:{TestHelper.TestChartImage}";

        // Act  
        report.AddImage("blubb", resourcePath, 300, 300);

        // Assert
        var section = report.Document.ChildBlocks[2] as Section;
        Assert.That(section, Is.Not.Null);

        Assert.That(report.Styleset, Is.Not.Null);
        Assert.That(report.CurrentSection, Is.Not.Null);

        Assert.That(section.ChildBlocks.Count, Is.EqualTo(1));

        var image = (Image)section.ChildBlocks[0];

        Assert.That(image.GetType(), Is.EqualTo(typeof(Image)));
        Assert.That(image.ImageData, Is.Not.Null);
    }

    [Test]
    public void AddFigure_ImageAsPath_ImageAdded()
    {
        // Arrange 
        var report = new TestReportFactory();
        report.PrepareTheDocument();

        // Act  
        report.AddFigure("blubb", TestHelper.TestChartImage, 300, 300);

        // Assert
        var section = report.Document.ChildBlocks[2] as Section;
        Assert.That(section, Is.Not.Null);

        Assert.That(report.Styleset, Is.Not.Null);
        Assert.That(report.CurrentSection, Is.Not.Null);

        Assert.That(section.ChildBlocks.Count, Is.EqualTo(1));
        Assert.That(section.ChildBlocks[0].GetType(), Is.EqualTo(typeof(Figure)));
    }

    [Test]
    public void AddFigure_ImageAsMemoryStream_ImageAdded()
    {
        // Arrange 
        var report = new TestReportFactory();
        report.PrepareTheDocument();

        var ms = new MemoryStream(File.ReadAllBytes(TestHelper.TestChartImage));

        // Act  
        report.AddFigure("blubb.png", ms, "blubb.png", 300, 300);

        // Assert
        var section = report.Document.ChildBlocks[2] as Section;
        Assert.That(section, Is.Not.Null);

        Assert.That(report.Styleset, Is.Not.Null);
        Assert.That(report.CurrentSection, Is.Not.Null);

        Assert.That(section.ChildBlocks.Count, Is.EqualTo(1));
        Assert.That(section.ChildBlocks[0].GetType(), Is.EqualTo(typeof(Figure)));
    }

    [Test]
    public void AddFigure_ImageAsResourcePath_ImageAdded()
    {
        // Arrange 
        var report = new TestReportFactory
        {
            ImageFromResourceDelegate = LoadImageFromResource
        };
        report.PrepareTheDocument();

        var resourcePath = $"resx:{TestHelper.TestChartImage}";

        // Act  
        report.AddFigure("blubb", resourcePath, 300, 300);

        // Assert
        var section = report.Document.ChildBlocks[2] as Section;
        Assert.That(section, Is.Not.Null);

        Assert.That(report.Styleset, Is.Not.Null);
        Assert.That(report.CurrentSection, Is.Not.Null);

        Assert.That(section.ChildBlocks.Count, Is.EqualTo(1));

        var image = (Figure)section.ChildBlocks[0];

        Assert.That(image.GetType(), Is.EqualTo(typeof(Figure)));
        Assert.That(image.ImageData, Is.Not.Null);
    }

    [Test]
    public void AddEquation_ImageAsPath_ImageAdded()
    {
        // Arrange 
        var report = new TestReportFactory();
        report.PrepareTheDocument();

        // Act  
        report.AddEquation( "blubb", TestHelper.TestChartImage, 300, 300);

        // Assert
        var section = report.Document.ChildBlocks[2] as Section;
        Assert.That(section, Is.Not.Null);

        Assert.That(report.Styleset, Is.Not.Null);
        Assert.That(report.CurrentSection, Is.Not.Null);

        Assert.That(section.ChildBlocks.Count, Is.EqualTo(1));
        Assert.That(section.ChildBlocks[0].GetType(), Is.EqualTo(typeof(Equation)));
    }

    [Test]
    public void AddEquation_ImageAsMemoryStream_ImageAdded()
    {
        // Arrange 
        var report = new TestReportFactory();
        report.PrepareTheDocument();

        var ms = new MemoryStream(File.ReadAllBytes(TestHelper.TestChartImage));

        // Act  
        report.AddEquation("blubb.png", ms, "blubb.png", 300, 300);

        // Assert
        var section = report.Document.ChildBlocks[2] as Section;
        Assert.That(section, Is.Not.Null);

        Assert.That(report.Styleset, Is.Not.Null);
        Assert.That(report.CurrentSection, Is.Not.Null);

        Assert.That(section.ChildBlocks.Count, Is.EqualTo(1));
        Assert.That(section.ChildBlocks[0].GetType(), Is.EqualTo(typeof(Equation)));
    }

    [Test]
    public void AddEquation_ImageAsResourcePath_ImageAdded()
    {
        // Arrange 
        var report = new TestReportFactory
        {
            ImageFromResourceDelegate = LoadImageFromResource
        };
        report.PrepareTheDocument();

        var resourcePath = $"resx:{TestHelper.TestChartImage}";

        // Act  
        report.AddEquation("blubb", resourcePath, 300, 300);

        // Assert
        var section = report.Document.ChildBlocks[2] as Section;
        Assert.That(section, Is.Not.Null);

        Assert.That(report.Styleset, Is.Not.Null);
        Assert.That(report.CurrentSection, Is.Not.Null);

        Assert.That(section.ChildBlocks.Count, Is.EqualTo(1));

        var image = (Equation)section.ChildBlocks[0];

        Assert.That(image.GetType(), Is.EqualTo(typeof(Equation)));
        Assert.That(image.ImageData, Is.Not.Null);
    }

    private static byte[] LoadImageFromResource(string resourcePath)
    {
        Assert.That(resourcePath.StartsWith("resx:", StringComparison.OrdinalIgnoreCase), Is.False);
        return File.ReadAllBytes(resourcePath);
    }
}