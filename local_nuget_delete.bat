set version=1.0.12

del C:\Users\rleisner\.nuget\packages\bodoconsult.app\%version% /S /Q
del C:\Users\rleisner\.nuget\packages\bodoconsult.app.winforms\%version% /S /Q
del C:\Users\rleisner\.nuget\packages\bodoconsult.app.abstractions\%version% /S /Q
del C:\Users\rleisner\.nuget\packages\bodoconsult.app.reactiveui\%version% /S /Q
del C:\Users\rleisner\.nuget\packages\bodoconsult.app.avalonia\%version% /S /Q
del C:\Users\rleisner\.nuget\packages\bodoconsult.app.avalonia.reactiveui\%version% /S /Q
del C:\Users\rleisner\.nuget\packages\bodoconsult.app.backgroundservice\%version% /S /Q
del C:\Users\rleisner\.nuget\packages\bodoconsult.i18n\%version% /S /Q
del C:\Users\rleisner\.nuget\packages\bodoconsult.web.html\%version% /S /Q
del C:\Users\rleisner\.nuget\packages\bodoconsult.web.mail\%version% /S /Q
del C:\Users\rleisner\.nuget\packages\bodoconsult.database\%version% /S /Q
del C:\Users\rleisner\.nuget\packages\bodoconsult.database.sqlclient\%version% /S /Q
del C:\Users\rleisner\.nuget\packages\bodoconsult.app.windows\%version% /S /Q
del C:\Users\rleisner\.nuget\packages\bodoconsult.text\%version% /S /Q
del C:\Users\rleisner\.nuget\packages\bodoconsult.office\%version% /S /Q
del C:\Users\rleisner\.nuget\packages\bodoconsult.pdf\%version% /S /Q
del C:\Users\rleisner\.nuget\packages\bodoconsult.drawing\%version% /S /Q
del C:\Users\rleisner\.nuget\packages\bodoconsult.drawing.skiasharp\%version% /S /Q
del C:\Users\rleisner\.nuget\packages\bodoconsult.charting.base\%version% /S /Q
del C:\Users\rleisner\.nuget\packages\bodoconsult.charting\%version% /S /Q
del C:\Users\rleisner\.nuget\packages\bodoconsult.test\%version% /S /Q
del C:\Users\rleisner\.nuget\packages\bodoconsult.app.wpf\%version% /S /Q
del C:\Users\rleisner\.nuget\packages\bodoconsult.app.wpf.documents\%version% /S /Q
REM del C:\Users\rleisner\.nuget\packages\bodoconsult.app.wpf.charting\%version% /S /Q

dotnet nuget delete Bodoconsult.App.Abstractions %version% --source \\BCGS03DS\Data$\Projekte\Packages --non-interactive
dotnet nuget delete Bodoconsult.App %version% --source \\BCGS03DS\Data$\Projekte\Packages --non-interactive
dotnet nuget delete Bodoconsult.App.WinForms %version% --source \\BCGS03DS\Data$\Projekte\Packages --non-interactive
dotnet nuget delete Bodoconsult.App.ReactiveUi %version% --source \\BCGS03DS\Data$\Projekte\Packages --non-interactive
dotnet nuget delete Bodoconsult.App.Avalonia %version% --source \\BCGS03DS\Data$\Projekte\Packages --non-interactive
dotnet nuget delete Bodoconsult.App.Avalonia.ReactiveUi %version% --source \\BCGS03DS\Data$\Projekte\Packages --non-interactive
dotnet nuget delete Bodoconsult.App.BackgroundService %version% --source \\BCGS03DS\Data$\Projekte\Packages --non-interactive
dotnet nuget delete Bodoconsult.I18N %version% --source \\BCGS03DS\Data$\Projekte\Packages --non-interactive
dotnet nuget delete Bodoconsult.Web.Html %version% --source \\BCGS03DS\Data$\Projekte\Packages --non-interactive
dotnet nuget delete Bodoconsult.Web.Mail %version% --source \\BCGS03DS\Data$\Projekte\Packages --non-interactive
dotnet nuget delete Bodoconsult.Database %version% --source \\BCGS03DS\Data$\Projekte\Packages --non-interactive
dotnet nuget delete Bodoconsult.App.Windows %version% --source \\BCGS03DS\Data$\Projekte\Packages --non-interactive
dotnet nuget delete Bodoconsult.Database.SqlClient %version% --source \\BCGS03DS\Data$\Projekte\Packages --non-interactive
dotnet nuget delete Bodoconsult.Text %version% --source \\BCGS03DS\Data$\Projekte\Packages --non-interactive
dotnet nuget delete Bodoconsult.Office %version% --source \\BCGS03DS\Data$\Projekte\Packages --non-interactive
dotnet nuget delete Bodoconsult.Pdf %version% --source \\BCGS03DS\Data$\Projekte\Packages --non-interactive
dotnet nuget delete Bodoconsult.Drawing %version% --source \\BCGS03DS\Data$\Projekte\Packages --non-interactive
dotnet nuget delete Bodoconsult.Drawing.SkiaSharp %version% --source \\BCGS03DS\Data$\Projekte\Packages --non-interactive
dotnet nuget delete Bodoconsult.Charting.Base %version% --source \\BCGS03DS\Data$\Projekte\Packages --non-interactive
dotnet nuget delete Bodoconsult.Charting %version% --source \\BCGS03DS\Data$\Projekte\Packages --non-interactive
dotnet nuget delete Bodoconsult.Test %version% --source \\BCGS03DS\Data$\Projekte\Packages --non-interactive
dotnet nuget delete Bodoconsult.App.Wpf %version% --source \\BCGS03DS\Data$\Projekte\Packages --non-interactive
dotnet nuget delete Bodoconsult.App.Wpf.Documents %version% --source \\BCGS03DS\Data$\Projekte\Packages --non-interactive
REM dotnet nuget delete Bodoconsult.App.Wpf.Charting %version% --source \\BCGS03DS\Data$\Projekte\Packages --non-interactive
pause