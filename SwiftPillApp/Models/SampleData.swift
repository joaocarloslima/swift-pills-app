//
//  SampleData.swift
//  SwiftPillApp
//
//  Created by Joao Carlos Lima on 14/05/26.
//

import Foundation

enum SampleData {

    static let tips: [DailyTip] = [
        DailyTip(
            title: "@State",
            body: "@State permite que uma View armazene e atualize valores locais. Sempre que o valor muda, a interface é redesenhada.",
            date: Date()
        ),
        DailyTip(
            title: "@Binding",
            body: "@Binding conecta o estado de uma View pai com uma View filha, permitindo que ambas compartilhem o mesmo valor.",
            date: Date()
        )
    ]

    static let components: [Component] = [
        Component(
            name: "Button",
            description: "O Button executa uma ação quando o usuário toca ou clica sobre ele.",
            category: .basic,
            icon: "rectangle.roundedtop",
            variants: [
                ComponentVariant(name: "Filled",   code: "Button(\"Comprar\") { }\n.buttonStyle(.borderedProminent)"),
                ComponentVariant(name: "Bordered", code: "Button(\"Comprar\") { }\n.buttonStyle(.bordered)"),
                ComponentVariant(name: "Plain",    code: "Button(\"Comprar\") { }\n.buttonStyle(.plain)"),
            ]
        ),
        Component(
            name: "Text",
            description: "Text exibe uma ou mais linhas de texto estático na interface.",
            category: .basic,
            icon: "text.alignleft",
            variants: [
                ComponentVariant(name: "Simples",  code: "Text(\"Olá, mundo!\")"),
                ComponentVariant(name: "Bold",     code: "Text(\"Olá, mundo!\").bold()"),
                ComponentVariant(name: "Caption",  code: "Text(\"Olá, mundo!\").font(.caption)"),
            ]
        ),
        Component(
            name: "Toggle",
            description: "Toggle representa um controle de liga/desliga.",
            category: .forms,
            icon: "toggle.power.off",
            variants: [
                ComponentVariant(name: "Padrão", code: "Toggle(\"Ativar\", isOn: $isOn)"),
                ComponentVariant(name: "Switch", code: "Toggle(\"Ativar\", isOn: $isOn)\n.toggleStyle(.switch)"),
            ]
        ),
        Component(
            name: "VStack",
            description: "VStack organiza views verticalmente.",
            category: .layout,
            icon: "square.3.layers.3d",
            variants: [
                ComponentVariant(name: "Padrão",    code: "VStack { }"),
                ComponentVariant(name: "Espaçado",  code: "VStack(spacing: 16) { }"),
                ComponentVariant(name: "Alinhado",  code: "VStack(alignment: .leading) { }"),
            ]
        )
    ]
}
