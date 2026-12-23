//
//  ExpandingTextView.swift
//  ChatModuleAI
//
//  Created by DREAMWORLD on 17/07/25.
//

import Foundation
import SwiftUI
import Combine

struct WrappedTextView: UIViewRepresentable {
    typealias UIViewType = UITextView
    
    @Binding var text: String
    let textDidChange: (UITextView) -> Void
    
    func makeUIView(context: Context) -> UITextView {
        let view = UITextView()
        view.isEditable = true
        view.delegate = context.coordinator
        view.font = UIFont(name: "NTNeuss-Regular", size: 14) ?? UIFont.systemFont(ofSize: 14)
        view.backgroundColor = .clear
        view.textColor = UIColor(named: "txtfield_txt_color")
        view.textContainerInset = UIEdgeInsets(top: 6, left: 0, bottom: 6, right: 8)
        view.textContainer.lineFragmentPadding = 0
        return view
    }
    
    func updateUIView(_ uiView: UITextView, context: Context) {
        uiView.text = self.text
        DispatchQueue.main.async {
            self.textDidChange(uiView)
        }
    }
    
    func makeCoordinator() -> Coordinator {
        return Coordinator(text: $text, textDidChange: textDidChange)
    }
    
    class Coordinator: NSObject, UITextViewDelegate {
        @Binding var text: String
        let textDidChange: (UITextView) -> Void
        
        init(text: Binding<String>, textDidChange: @escaping (UITextView) -> Void) {
            self._text = text
            self.textDidChange = textDidChange
        }
        
        func textViewDidChange(_ textView: UITextView) {
            self.text = textView.text
            self.textDidChange(textView)
        }
        
        func textViewDidBeginEditing(_ textView: UITextView) {
            if textView.text == "" {
                textView.text = ""
                text = ""
                textView.textColor = .black
            }
        }
        
        func textViewDidEndEditing(_ textView: UITextView) {
            if textView.text == "" {
                textView.text = ""
                textView.textColor = .gray
            } else if text == "" {
                textView.textColor = .gray
            }
        }
    }
}

struct ExpandingTextView: View {
    @Binding var text: String
    let minHeight: CGFloat = 30
    @State private var height: CGFloat?
    
    var body: some View {
        WrappedTextView(text: $text, textDidChange: self.textDidChange)
            .frame(height: height ?? minHeight)
    }
    
    private func textDidChange(_ textView: UITextView) {
        self.height = max(textView.contentSize.height > 115 ? 115 : textView.contentSize.height, minHeight)
    }
}

class KeyboardResponder: ObservableObject {
    @Published var currentHeight: CGFloat = 0
    
    var keyboardCancellable: AnyCancellable?
    
    init() {
        keyboardCancellable = Publishers.Merge(
            NotificationCenter.default.publisher(for: UIResponder.keyboardWillShowNotification)
                .map { $0.keyboardHeight },
            NotificationCenter.default.publisher(for: UIResponder.keyboardWillHideNotification)
                .map { _ in CGFloat(0) }
        )
        .assign(to: \.currentHeight, on: self)
    }
}

private extension Notification {
    var keyboardHeight: CGFloat {
        (userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect)?.height ?? 0
    }
}
