using Android;
using Android.App;
using Android.Content.PM;
using Android.OS;

namespace LSconnect.Bluetooth.Demo
{
    [Activity(Theme = "@style/Maui.SplashTheme", MainLauncher = true,
    ConfigurationChanges = ConfigChanges.ScreenSize | ConfigChanges.Orientation | ConfigChanges.UiMode |
                           ConfigChanges.ScreenLayout | ConfigChanges.SmallestScreenSize)]
    public class MainActivity : MauiAppCompatActivity
    {
        protected override void OnCreate(Bundle? savedInstanceState)
        {
            base.OnCreate(savedInstanceState);

            RequestBluetoothPermissions();
        }

        private void RequestBluetoothPermissions()
        {
            if (Build.VERSION.SdkInt < BuildVersionCodes.S)
            {
                // За по-стар Android пак искаме location
                RequestPermissions(new[]
                {
            Manifest.Permission.AccessFineLocation
        }, 0);

                return;
            }

            RequestPermissions(new[]
            {
        Manifest.Permission.BluetoothScan,
        Manifest.Permission.BluetoothConnect,
        Manifest.Permission.AccessFineLocation
    }, 0);
        }
    }
}
