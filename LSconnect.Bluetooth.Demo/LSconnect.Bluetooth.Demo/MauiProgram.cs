using Microsoft.Extensions.Logging;
using LSconnect.Bluetooth;


namespace LSconnect.Bluetooth.Demo
{
    public static class MauiProgram
    {
        public static MauiApp CreateMauiApp()
        {
            var builder = MauiApp.CreateBuilder();
            builder
                .UseMauiApp<App>()
                .ConfigureFonts(fonts =>
                {
                    fonts.AddFont("OpenSans-Regular.ttf", "OpenSansRegular");
                    fonts.AddFont("OpenSans-Semibold.ttf", "OpenSansSemibold");
                });

#if DEBUG
    		builder.Logging.AddDebug();
#endif

            builder.Services.AddLsconnectBluetooth();
            builder.Services.AddSingleton<MainPage>();
            builder.Services.AddSingleton<App>();

            return builder.Build();
        }
    }
}
