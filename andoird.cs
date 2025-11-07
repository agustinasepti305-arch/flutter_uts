using Microsoft.Maui.Controls;

namespace MyXLApp
{
    public class MainPage : ContentPage
    {
        public MainPage()
        {
            Title = "MyXL";
            BackgroundColor = Color.FromHex("#F4F4F4");

            var scrollView = new ScrollView();

            // HEADER
            var header = new Frame
            {
                BackgroundColor = Color.FromHex("#0066CC"),
                CornerRadius = 20,
                Padding = 20,
                Margin = new Thickness(0, 0, 0, 20),
                Content = new StackLayout
                {
                    Children =
                    {
                        new Label
                        {
                            Text = "Selamat Datang, Zee!",
                            TextColor = Colors.White,
                            FontSize = 18,
                            FontAttributes = FontAttributes.Bold
                        },
                        new Label
                        {
                            Text = "Nomor: 0878xxxxxxx",
                            TextColor = Colors.White,
                            FontSize = 14,
                            Margin = new Thickness(0,5,0,10)
                        },
                        new StackLayout
                        {
                            Orientation = StackOrientation.Horizontal,
                            HorizontalOptions = LayoutOptions.CenterAndExpand,
                            Spacing = 20,
                            Children =
                            {
                                new StackLayout
                                {
                                    Children =
                                    {
                                        new Label { Text = "Pulsa", TextColor = Colors.White, HorizontalOptions = LayoutOptions.Center },
                                        new Label { Text = "Rp 25.000", TextColor = Colors.White, FontAttributes = FontAttributes.Bold, HorizontalOptions = LayoutOptions.Center }
                                    }
                                },
                                new BoxView { WidthRequest = 1, HeightRequest = 40, Color = Colors.White },
                                new StackLayout
                                {
                                    Children =
                                    {
                                        new Label { Text = "Kuota", TextColor = Colors.White, HorizontalOptions = LayoutOptions.Center },
                                        new Label { Text = "3.5 GB", TextColor = Colors.White, FontAttributes = FontAttributes.Bold, HorizontalOptions = LayoutOptions.Center }
                                    }
                                }
                            }
                        }
                    }
                }
            };

            // MENU GRID
            var menuGrid = new Grid
            {
                RowSpacing = 20,
                ColumnSpacing = 20,
                ColumnDefinitions =
                {
                    new ColumnDefinition { Width = GridLength.Star },
                    new ColumnDefinition { Width = GridLength.Star },
                    new ColumnDefinition { Width = GridLength.Star }
                },
                RowDefinitions = { new RowDefinition { Height = GridLength.Auto } }
            };

            menuGrid.Children.Add(CreateMenuItem("Beli Paket", "icon_data.png"), 0, 0);
            menuGrid.Children.Add(CreateMenuItem("Promo", "icon_promo.png"), 1, 0);
            menuGrid.Children.Add(CreateMenuItem("Reward", "icon_reward.png"), 2, 0);

            // PROMO
            var promoLabel = new Label
            {
                Text = "Promo Terbaru",
                FontAttributes = FontAttributes.Bold,
                FontSize = 18,
                Margin = new Thickness(0, 30, 0, 10)
            };

            var promoScroll = new ScrollView
            {
                Orientation = ScrollOrientation.Horizontal,
                Content = new StackLayout
                {
                    Orientation = StackOrientation.Horizontal,
                    Spacing = 15,
                    Children =
                    {
                        new Frame
                        {
                            WidthRequest = 200,
                            CornerRadius = 15,
                            HasShadow = true,
                            Content = new Image { Source = "promo1.jpg", Aspect = Aspect.AspectFill }
                        },
                        new Frame
                        {
                            WidthRequest = 200,
                            CornerRadius = 15,
                            HasShadow = true,
                            Content = new Image { Source = "promo2.jpg", Aspect = Aspect.AspectFill }
                        }
                    }
                }
            };

            // LAYOUT UTAMA
            scrollView.Content = new StackLayout
            {
                Padding = 20,
                Children =
                {
                    header,
                    menuGrid,
                    promoLabel,
                    promoScroll
                }
            };

            // BOTTOM BAR (ToolBar)
            ToolbarItems.Add(new ToolbarItem { Text = "Beranda" });
            ToolbarItems.Add(new ToolbarItem { Text = "Riwayat" });
            ToolbarItems.Add(new ToolbarItem { Text = "Akun" });

            Content = scrollView;
        }

        private Frame CreateMenuItem(string title, string icon)
        {
            return new Frame
            {
                CornerRadius = 15,
                BackgroundColor = Colors.White,
                HasShadow = true,
                Content = new StackLayout
                {
                    Padding = 10,
                    HorizontalOptions = LayoutOptions.Center,
                    Children =
                    {
                        new Image { Source = icon, HeightRequest = 50 },
                        new Label { Text = title, HorizontalOptions = LayoutOptions.Center }
                    }
                }
            };
        }
    }
}
