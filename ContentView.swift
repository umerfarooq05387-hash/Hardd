import SwiftUI
import UIKit

enum PanelTab: String, CaseIterable {
    case training = "Training", location = "Location", skins = "Skins", account = "Account"
    var icon: String {
        switch self {
        case .training: "scope"
        case .location: "location"
        case .skins: "sparkles"
        case .account: "person.crop.circle"
        }
    }
}

struct ContentView: View {
    @AppStorage("headshotPractice") private var headshot = false
    @AppStorage("aimDragGuide") private var aimDrag = false
    @AppStorage("crosshairPractice") private var crosshair = false
    @AppStorage("reactionTraining") private var reaction = false
    @AppStorage("generalSensitivity") private var general = 100.0
    @AppStorage("redDotSensitivity") private var redDot = 90.0
    @State private var tab: PanelTab = .training
    @State private var status = "X HARD PANEL READY"

    private let red = Color(red: 1, green: 0.12, blue: 0.24)
    private let card = Color(red: 0.16, green: 0.035, blue: 0.055)

    var body: some View {
        ZStack {
            LinearGradient(colors: [Color(red: 0.24, green: 0.025, blue: 0.06), .black],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()
            ScrollView {
                VStack(spacing: 14) {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            HStack(spacing: 5) {
                                Text("X HARD").foregroundStyle(.white)
                                Text("PANEL").foregroundStyle(red)
                            }.font(.system(size: 25, weight: .black, design: .rounded))
                            Text("iOS COMPANION • VERSION 1.0")
                                .font(.system(size: 10, weight: .medium, design: .monospaced))
                                .foregroundStyle(.white.opacity(0.6))
                        }
                        Spacer()
                        Text("● ONLINE").font(.system(size: 11, weight: .bold)).foregroundStyle(red)
                    }
                    .padding(17).background(card)
                    .overlay(RoundedRectangle(cornerRadius: 17).stroke(red, lineWidth: 1))
                    .clipShape(RoundedRectangle(cornerRadius: 17))

                    Text("FREE FIRE • TRAINING COMPANION")
                        .font(.system(size: 13, weight: .black))
                        .frame(maxWidth: .infinity).padding(15)
                        .background(card)
                        .overlay(RoundedRectangle(cornerRadius: 14).stroke(red, lineWidth: 1))
                        .clipShape(RoundedRectangle(cornerRadius: 14))

                    Group {
                        switch tab {
                        case .training: trainingPage
                        case .location: infoPage("LOCATION • PRO", [
                            ("Map awareness checklist", "READY"),
                            ("Minimap practice", "READY"),
                            ("Safe-zone awareness", "READY")
                        ], note: "Practice guides only. No player tracking or game-location extraction.")
                        case .skins: infoPage("SKIN • PRO", [
                            ("Favourite cosmetic", "NOT SET"),
                            ("Character collection", "CHECKLIST"),
                            ("Weapon skin checklist", "CHECKLIST")
                        ], note: "Cosmetic notes only. No skin unlocker or game modification.")
                        case .account: accountPage
                        }
                    }

                    Text("STATUS : " + status)
                        .font(.system(size: 11, weight: .semibold, design: .monospaced))
                        .foregroundStyle(.white.opacity(0.75))
                        .frame(maxWidth: .infinity, alignment: .leading)

                    HStack(spacing: 4) {
                        ForEach(PanelTab.allCases, id: \.self) { item in
                            Button {
                                tab = item
                                status = item.rawValue.uppercased() + " PAGE READY"
                            } label: {
                                VStack(spacing: 5) {
                                    Image(systemName: item.icon).font(.system(size: 18))
                                    Text(item.rawValue.uppercased()).font(.system(size: 9, weight: .bold))
                                }
                                .foregroundStyle(tab == item ? .white : .white.opacity(0.55))
                                .frame(maxWidth: .infinity).padding(.vertical, 12)
                                .background(tab == item ? red.opacity(0.8) : .clear)
                                .clipShape(RoundedRectangle(cornerRadius: 10))
                            }.buttonStyle(.plain)
                        }
                    }
                    .padding(6).background(card)
                    .overlay(RoundedRectangle(cornerRadius: 16).stroke(red, lineWidth: 1))
                    .clipShape(RoundedRectangle(cornerRadius: 16))

                    Text("X HARD PANEL © 2026 • INDEPENDENT COMPANION")
                        .font(.system(size: 9, design: .monospaced))
                        .foregroundStyle(.white.opacity(0.45))
                }
                .padding(15).frame(maxWidth: 560).frame(maxWidth: .infinity)
            }
        }
        .tint(red)
    }

    private var trainingPage: some View {
        VStack(alignment: .leading, spacing: 11) {
            heading("TRAINING CONTROLS")
            toggleRow("HEADSHOT PRACTICE", "Training reminder", $headshot)
            toggleRow("AIM DRAG GUIDE", "Display practice tips", $aimDrag)
            toggleRow("CROSSHAIR PRACTICE", "Visual training checklist", $crosshair)
            toggleRow("REACTION TRAINING", "Practice reminder", $reaction)
            heading("SENSITIVITY PROFILE")
            VStack(spacing: 14) {
                sensitivity("General sensitivity", $general)
                sensitivity("Red Dot sensitivity", $redDot)
                Text("Reference values only. These controls do not change Free Fire settings.")
                    .font(.system(size: 10)).foregroundStyle(.white.opacity(0.6))
            }
            .padding(13).background(card)
            .overlay(RoundedRectangle(cornerRadius: 14).stroke(red.opacity(0.8), lineWidth: 1))
            .clipShape(RoundedRectangle(cornerRadius: 14))
        }
    }

    private var accountPage: some View {
        infoPage("ACCOUNT INFORMATION", [
            ("Panel profile", "X HARD USER"),
            ("Profile status", "LOCAL"),
            ("Device", UIDevice.current.model),
            ("Platform", "iOS"),
            ("System version", UIDevice.current.systemVersion),
            ("Panel version", "v1.0"),
            ("Licence", "LOCAL DEMO")
        ], note: "No account login, payment or licence server is connected.")
    }

    private func infoPage(_ title: String, _ rows: [(String, String)], note: String) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            heading(title)
            ForEach(rows, id: \.0) { row in
                HStack {
                    Text(row.0).foregroundStyle(.white.opacity(0.65))
                    Spacer()
                    Text(row.1).fontWeight(.semibold).multilineTextAlignment(.trailing)
                }
                .font(.system(size: 11)).padding(12).background(card)
                .clipShape(RoundedRectangle(cornerRadius: 11))
            }
            Text(note).font(.system(size: 10)).foregroundStyle(.white.opacity(0.6))
        }
    }

    private func heading(_ text: String) -> some View {
        Text("▲ " + text).font(.system(size: 12, weight: .bold, design: .monospaced))
            .tracking(0.7).foregroundStyle(.white.opacity(0.7)).padding(.top, 4)
    }

    private func toggleRow(_ title: String, _ subtitle: String, _ value: Binding<Bool>) -> some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(title).font(.system(size: 12, weight: .bold))
                Text(subtitle).font(.system(size: 10)).foregroundStyle(.white.opacity(0.58))
            }
            Spacer()
            Toggle(title, isOn: value).labelsHidden().scaleEffect(0.85)
                .onChange(of: value.wrappedValue) { _, _ in status = "LOCAL TRAINING OPTION UPDATED" }
        }
        .padding(12).background(card)
        .overlay(RoundedRectangle(cornerRadius: 12).stroke(.white.opacity(0.13), lineWidth: 1))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }

    private func sensitivity(_ title: String, _ value: Binding<Double>) -> some View {
        VStack(alignment: .leading, spacing: 5) {
            HStack {
                Text(title).font(.system(size: 11, weight: .semibold))
                Spacer()
                Text("\(Int(value.wrappedValue))").font(.system(size: 11, weight: .bold, design: .monospaced))
                    .foregroundStyle(red)
            }
            Slider(value: value, in: 0...200, step: 1)
                .onChange(of: value.wrappedValue) { _, _ in status = "SENSITIVITY PROFILE UPDATED" }
        }
    }
}
