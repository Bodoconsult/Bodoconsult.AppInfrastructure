set version=1.0.12

dotnet nuget push packages\Bodoconsult.App.Abstractions.%version%.nupkg --source \\BCGS03DS\Data$\Projekte\Packages

dotnet nuget push packages\Bodoconsult.App.%version%.nupkg --source \\BCGS03DS\Data$\Projekte\Packages

dotnet nuget push packages\Bodoconsult.App.WinForms.%version%.nupkg --source \\BCGS03DS\Data$\Projekte\Packages

dotnet nuget push packages\Bodoconsult.App.ReactiveUi.%version%.nupkg --source \\BCGS03DS\Data$\Projekte\Packages

dotnet nuget push packages\Bodoconsult.App.Avalonia.%version%.nupkg --source \\BCGS03DS\Data$\Projekte\Packages

dotnet nuget push packages\Bodoconsult.App.Avalonia.ReactiveUi.%version%.nupkg --source \\BCGS03DS\Data$\Projekte\Packages

dotnet nuget push packages\Bodoconsult.App.BackgroundService.%version%.nupkg --source \\BCGS03DS\Data$\Projekte\Packages

dotnet nuget push packages\Bodoconsult.I18N.%version%.nupkg --source \\BCGS03DS\Data$\Projekte\Packages

dotnet nuget push packages\Bodoconsult.Web.Html.%version%.nupkg --source \\BCGS03DS\Data$\Projekte\Packages

dotnet nuget push packages\Bodoconsult.Web.Mail.%version%.nupkg --source \\BCGS03DS\Data$\Projekte\Packages

dotnet nuget push packages\Bodoconsult.Database.%version%.nupkg --source \\BCGS03DS\Data$\Projekte\Packages

dotnet nuget push packages\Bodoconsult.Database.SqlClient.%version%.nupkg --source \\BCGS03DS\Data$\Projekte\Packages

dotnet nuget push packages\Bodoconsult.App.Windows.%version%.nupkg --source \\BCGS03DS\Data$\Projekte\Packages

dotnet nuget push packages\Bodoconsult.Text.%version%.nupkg --source \\BCGS03DS\Data$\Projekte\Packages

dotnet nuget push packages\Bodoconsult.Office.%version%.nupkg --source \\BCGS03DS\Data$\Projekte\Packages

dotnet nuget push packages\Bodoconsult.Pdf.%version%.nupkg --source \\BCGS03DS\Data$\Projekte\Packages

dotnet nuget push packages\Bodoconsult.Drawing.%version%.nupkg --source \\BCGS03DS\Data$\Projekte\Packages

dotnet nuget push packages\Bodoconsult.Drawing.SkiaSharp.%version%.nupkg --source \\BCGS03DS\Data$\Projekte\Packages

dotnet nuget push packages\Bodoconsult.Charting.Base.%version%.nupkg --source \\BCGS03DS\Data$\Projekte\Packages

dotnet nuget push packages\Bodoconsult.Charting.%version%.nupkg --source \\BCGS03DS\Data$\Projekte\Packages

dotnet nuget push packages\Bodoconsult.Test.%version%.nupkg --source \\BCGS03DS\Data$\Projekte\Packages

dotnet nuget push packages\Bodoconsult.App.Wpf.%version%.nupkg --source \\BCGS03DS\Data$\Projekte\Packages

dotnet nuget push packages\Bodoconsult.App.Wpf.Documents.%version%.nupkg --source \\BCGS03DS\Data$\Projekte\Packages

REM dotnet nuget push packages\Bodoconsult.App.Wpf.Charting.%version%.nupkg --source \\BCGS03DS\Data$\Projekte\Packages

pause