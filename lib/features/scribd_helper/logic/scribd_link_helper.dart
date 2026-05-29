import '../../../core/utils/tool_result.dart';

class ScribdLinkHelper {
  const ScribdLinkHelper._();

  static ToolResult clean(String input) {
    final uri = Uri.tryParse(input.trim());
    if (uri == null || !uri.host.endsWith('scribd.com')) {
      return const ToolResult(error: 'Please enter a valid Scribd document URL.');
    }
    final segments = uri.pathSegments;
    final index = segments.indexOf('document');
    if (index == -1 || index + 1 >= segments.length || !RegExp(r'^\d+$').hasMatch(segments[index + 1])) {
      return const ToolResult(error: 'Please enter a valid Scribd document URL.');
    }
    final id = segments[index + 1];
    return ToolResult(documentId: id, cleanUrl: 'https://www.scribd.com/document/$id', formulaUsed: 'Public Scribd document URL normalization');
  }
}
