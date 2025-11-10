import SwiftUI

struct CustomTabBarView: View {
    @State private var selectedTab = 0

    var body: some View {
        VStack(spacing: 0) {
            // Main content area (changes with tab)
            ZStack {
                switch selectedTab {
                case 0:
                    HomeView()
                case 1:
                    MoviesView()
                case 2:
                    ArtistView()
                case 3:
                    OnBoardingView()
                default:
                    HomeView()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            
            // Custom Tab Bar
            HStack {
                
                // Home
                TabBarButton(
                    icon: "ic_home",
                    selectedIcon: "ic_home_selected",
                    title: "Home",
                    tab: 0,
                    selectedTab: $selectedTab,
                    highlightColor: Color("ThemeYellow")
                )
                Spacer()
                // Video
                TabBarButton(
                    icon: "ic_movies",
                    selectedIcon: "ic_movies_selected",
                    title: "Video",
                    tab: 1,
                    selectedTab: $selectedTab,
                    highlightColor: Color("ThemeYellow")
                )
                Spacer()
                // Artist Directory (center tab)
                TabBarButton(
                    icon: "ic_artist",
                    selectedIcon: "ic_artist_selected",
                    title: "Artist Directory",
                    tab: 2,
                    selectedTab: $selectedTab,
                    highlightColor: Color("ThemeYellow")
                )
                Spacer()
                // Menu
                TabBarButton(
                    icon: "ic_onboarding",
                    selectedIcon: "ic_onboarding_selected",
                    title: "Menu",
                    tab: 3,
                    selectedTab: $selectedTab,
                    highlightColor: Color("ThemeYellow")
                )
                
            }
            .padding(.vertical, 15)
            .padding(.horizontal, 35)
            .background(Color.init(hex: "1E1E1E").ignoresSafeArea(edges: .bottom))
        }
    }
}

struct TabBarButton: View {
    let icon: String
    let selectedIcon: String
    let title: String
    let tab: Int
    @Binding var selectedTab: Int
    let highlightColor: Color

    var body: some View {
        Button(action: {
            selectedTab = tab
        }) {
            HStack(spacing: 6) {
                Image(selectedTab == tab ? selectedIcon : icon)
                    .renderingMode(.template)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 22, height: 22)
                    .foregroundColor(selectedTab == tab ? highlightColor : .white)
                
                // Show title only when selected (for specific tabs)
                if selectedTab == tab && (tab == 2 || tab == 1) {
                    Text(title)
                        .font(.footnote)
                        .foregroundColor(highlightColor)
                       // .transition(.opacity)
                }
            }
            .animation(.easeInOut(duration: 0.2), value: selectedTab)
        }
    }
}

#Preview {
    CustomTabBarView()
}
