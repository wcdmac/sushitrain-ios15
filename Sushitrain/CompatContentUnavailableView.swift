import SwiftUI

struct CompatContentUnavailableView<Content: View, Description: View, Actions: View>: View {
	let content: Content
	let description: Description
	let actions: Actions

	init(
		@ViewBuilder content: () -> Content,
		@ViewBuilder description: () -> Description,
		@ViewBuilder actions: () -> Actions
	) {
		self.content = content()
		self.description = description()
		self.actions = actions()
	}

	var body: some View {
		if #available(iOS 17, macOS 14, *) {
			ContentUnavailableView {
				content
			} description: {
				description
			} actions: {
				actions
			}
		} else {
			VStack(spacing: 12) {
				content
					.foregroundStyle(.secondary)
				description
					.font(.subheadline)
					.foregroundStyle(.secondary)
					.multilineTextAlignment(.center)
				actions
			}
			.frame(maxWidth: .infinity, maxHeight: .infinity)
			.padding()
		}
	}
}

extension CompatContentUnavailableView where Description == EmptyView, Actions == EmptyView {
	init(@ViewBuilder content: () -> Content) {
		self.content = content()
		self.description = EmptyView()
		self.actions = EmptyView()
	}
}

extension CompatContentUnavailableView where Description == Text, Actions == EmptyView {
	init(@ViewBuilder content: () -> Content, @ViewBuilder description: () -> Text) {
		self.content = content()
		self.description = description()
		self.actions = EmptyView()
	}
}

extension CompatContentUnavailableView where Content == Text, Description == Text, Actions == EmptyView {
	init(_ title: String, systemImage: String = "questionmark", description: Text = Text("")) {
		self.content = Text(title)
		self.description = description
		self.actions = EmptyView()
	}
}
