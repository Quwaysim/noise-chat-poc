import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:noise_chat/config/providers/chat_provider.dart';
import 'package:noise_chat/config/controllers/chat_controller.dart';

void main() {
  test('MessageController sends message and updates notifier', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final controller = container.read(chatControllerProvider);

    // Initial state
    expect(container.read(chatProvider).messages, isA<AsyncLoading>());

    // Wait for initial load
    await Future.delayed(const Duration(seconds: 1));
    expect(container.read(chatProvider).messages, isA<AsyncData>());
    expect(container.read(chatProvider).messages.value!.length, 2);

    // Send message
    await controller.sendMessage('Hello World');

    // Verify message added
    final messages = container.read(chatProvider).messages.value!;
    expect(messages.length, 3);
    expect(messages.last.text, 'Hello World');
    expect(messages.last.isMe, true);
  });
}
