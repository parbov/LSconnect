
using LSconnect.Bluetooth;
using LSconnect.Bluetooth.LSconnect.Bluetooth;
using Microsoft.Extensions.Logging;
using Microsoft.Maui.Controls;
using System.Collections.ObjectModel;

namespace LSconnect.Bluetooth.Demo
{

    public partial class MainPage : ContentPage
    {
        private readonly IBluetoothTerminalFactory _terminalFactory;
        private IBluetoothTerminal? _terminal;
        private readonly ObservableCollection<BtDevice> _devices = new();
        private IBluetoothBufferedTerminal? _bufferedTerminal;
        
        public MainPage(IBluetoothTerminalFactory terminalFactory)
        {
            InitializeComponent();

            _terminalFactory = terminalFactory;

            DevicesCollection.ItemsSource = _devices;
            UpdateButtons(false);
        }

        protected override void OnAppearing()
        {
            base.OnAppearing();
            AppendLog("App started. Ready.");
        }

        private void EnsureTerminal()
        {
            if (_terminal == null)
            {
                _terminal = _terminalFactory.Create();
                AppendLog("Bluetooth terminal created.");
            }
        }

        private void UpdateButtons(bool connected)
        {
            ConnectButton.IsEnabled = !connected;
            ReadButton.IsEnabled = connected;
            ReadTimeoutButton.IsEnabled = connected;
            DisconnectButton.IsEnabled = connected;
            TareButton.IsEnabled = connected;
        }

        private async void OnScanClicked(object sender, EventArgs e)
        {
            try
            {
                EnsureTerminal();

                _devices.Clear();

                bool pairedOnly = PairedOnlyCheckBox.IsChecked;
                AppendLog($"Scanning devices (pairedOnly = {pairedOnly})...");

                var devices = await _terminal!.SearchAsync(pairedOnly);

                foreach (var d in devices)
                    _devices.Add(d);

                AppendLog($"Scan finished: {devices.Count} device(s) found.");
            }
            catch (Exception ex)
            {
                AppendLog("Scan error: " + ex.Message);
            }
        }

        private async void OnConnectClicked(object sender, EventArgs e)
        {
            try
            {
                EnsureTerminal();

                if (DevicesCollection.SelectedItem is not BtDevice device)
                {
                    await DisplayAlert("Info", "Select a device from the list first.", "OK");
                    return;
                }

                AppendLog($"Connecting to {device.Name} ({device.Address})...");
                await _terminal!.ConnectAsync(device);

                AppendLog("Validating device...");

                var ok = await _terminal.ValidateAnalyzerAsync(
                    TimeSpan.FromSeconds(3));

                if (!ok)
                {
                    await _terminal.DisconnectAsync();

                    await DisplayAlert("Error", "Wrong device selected.", "OK");
                    return;
                }

                AppendLog("Device validated.");

                AppendLog("Connected.");

                _bufferedTerminal = _terminal as IBluetoothBufferedTerminal;

                if (_bufferedTerminal != null)
                {
                    await _bufferedTerminal.StartBufferedReceivingAsync();
                    AppendLog("Buffered receiver started.");
                }
                else
                {
                    AppendLog("Buffered receiver is not supported by this terminal.");
                }

                UpdateButtons(true);
                UpdateButtons(true);
            }
            catch (Exception ex)
            {
                AppendLog("Connect error: " + ex.Message);
            }
        }

        private async void OnReadQualityClicked(object sender, EventArgs e)
        {
            try
            {
                if (_terminal == null)
                {
                    AppendLog("Not connected.");
                    return;
                }

                AppendLog("Reading quality parameters...");

                var result = await _terminal.ReadQualityParametersAsync();

                if (result == null)
                {
                    AppendLog("No data received (null result).");
                    return;
                }

                AppendLog("QualityResult:");
                AppendLog($"  Date/Time: {result.Date} {result.Time}");
                AppendLog($"  Supplier: {result.Supplier} / {result.DeliveryName}");
                AppendLog($"  Litres: {result.Litres}");
                AppendLog($"  Fat: {result.Fat}");
                AppendLog($"  SNF: {result.SNF}");
                AppendLog($"  Density: {result.Density}");
                AppendLog($"  Protein: {result.Protein}");
                AppendLog($"  Lactose: {result.Lactose}");
                AppendLog($"  Water: {result.Water}");
                AppendLog($"  Solids: {result.Solids}");
                AppendLog($"  Conductivity: {result.Conductivity}");
                AppendLog($"  pH: {result.Ph}");
                AppendLog($"  Freezing point: {result.FreezingPoint}");
                AppendLog($"  Total solids: {result.TotalSolids}");

            }
            catch (Exception ex)
            {
                AppendLog("Read error: " + ex.Message);
            }
        }

        private async void OnReadTimeoutClicked(object sender, EventArgs e)
        {
            if (_terminal == null)
            {
                AppendLog("Not connected.");
                return;
            }

            if (_bufferedTerminal == null)
            {
                AppendLog("Buffered receiving is not available.");
                return;
            }

            ReadButton.IsEnabled = false;
            ReadTimeoutButton.IsEnabled = false;
            DisconnectButton.IsEnabled = false;
            TareButton.IsEnabled = false;

            try
            {
                AppendLog("Waiting for buffered quality parameters for 10 seconds...");

                var result = await _bufferedTerminal.WaitForQualityParametersAsync(
                    TimeSpan.FromSeconds(10));

                if (result == null)
                {
                    AppendLog("Buffered receive timeout. Results count: 0");
                    AppendLog("Connection remains active. You can try again.");
                    return;
                }

                AppendLog("Buffered receive finished. Results count: 1");
                LogQualityResult(result);
            }
            catch (Exception ex)
            {
                AppendLog("Buffered receive error: " + ex.Message);
            }
            finally
            {
                if (_terminal != null)
                    UpdateButtons(true);
            }
        }

        private void LogQualityResult(QualityResult result)
        {
            AppendLog("QualityResult:");
            AppendLog($"  Date/Time: {result.Date} {result.Time}");
            AppendLog($"  Supplier: {result.Supplier} / {result.DeliveryName}");
            AppendLog($"  Litres: {result.Litres}");
            AppendLog($"  Fat: {result.Fat}");
            AppendLog($"  SNF: {result.SNF}");
            AppendLog($"  Density: {result.Density}");
            AppendLog($"  Protein: {result.Protein}");
            AppendLog($"  Lactose: {result.Lactose}");
            AppendLog($"  Water: {result.Water}");
            AppendLog($"  Solids: {result.Solids}");
            AppendLog($"  Conductivity: {result.Conductivity}");
            AppendLog($"  pH: {result.Ph}");
            AppendLog($"  Freezing point: {result.FreezingPoint}");
            AppendLog($"  Total solids: {result.TotalSolids}");
        }

        private async void OnTareClicked(object sender, EventArgs e)
        {
            try
            {
                if (_terminal == null)
                {
                    AppendLog("Not connected.");
                    return;
                }

                AppendLog("Sending TARE command...");

                await _terminal.SendTareAsync();

                AppendLog("TARE command sent.");
            }
            catch (Exception ex)
            {
                AppendLog("TARE command error: " + ex.Message);
            }
        }

        private async void OnDisconnectClicked(object sender, EventArgs e)
        {
            try
            {
                if (_terminal == null)
                {
                    AppendLog("No active connection.");
                    return;
                }

                await _terminal.DisconnectAsync();
                AppendLog("Disconnected.");
                UpdateButtons(false);
            }
            catch (Exception ex)
            {
                AppendLog("Disconnect error: " + ex.Message);
            }
        }

        private void AppendLog(string text)
        {
            MainThread.BeginInvokeOnMainThread(() =>
            {
                LogLabel.Text += $"{DateTime.Now:HH:mm:ss} - {text}\n";
            });
        }

        protected override async void OnDisappearing()
        {
            if (_terminal != null)
            {
                await _terminal.DisposeAsync();
                _terminal = null;
            }

            base.OnDisappearing();
        }
    }


}
