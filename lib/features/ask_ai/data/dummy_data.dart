enum ChatType { message, actionCard, list }

class ChatMessage {
  final ChatType type;
  final String content;

  ChatMessage({required this.type, required this.content});
}

final dummyList = [
  ChatMessage(
    type: ChatType.message,
    content:
        'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took !',
  ),
  ChatMessage(
    type: ChatType.actionCard,
    content:
        'It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using',
  ),
  ChatMessage(type: ChatType.list, content: ''),
];
