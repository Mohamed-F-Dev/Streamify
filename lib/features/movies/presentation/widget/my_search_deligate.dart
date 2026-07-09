import 'package:flutter/material.dart';
import '../../../../core/helper/class/app_resposive.dart';

class MySearchDelegate<T> extends SearchDelegate {
  final List<T> data;
  final String Function(T item) getName;
  final Widget Function(T item) itemBuilder;

  MySearchDelegate({
    super.searchFieldLabel,
    super.searchFieldStyle,
    super.searchFieldDecorationTheme,
    super.keyboardType,
    super.textInputAction,
    super.autocorrect,
    super.enableSuggestions,
    required this.data,
    required this.getName,
    required this.itemBuilder,
  });

  @override
  List<Widget>? buildActions(final BuildContext context) => [
    IconButton(icon: const Icon(Icons.clear), onPressed: () => query = ''),
  ];

  @override
  Widget? buildLeading(final BuildContext context) => IconButton(
    icon: const Icon(Icons.arrow_back),
    onPressed: () => close(context, null),
  );

  @override
  Widget buildResults(final BuildContext context) {
    if (query.isEmpty) {
      return Center(
        child: Text(
          "Type something to search",
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      );
    }

    final results = data
        .where(
          (final item) =>
              getName(item).toLowerCase().contains(query.toLowerCase()),
        )
        .toList();

    if (results.isEmpty) {
      return const Center(child: Text("No results found"));
    }

    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: AppResposive.instance.isTablet(context) ? 3 : 2,
        childAspectRatio: 0.55,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
      ),
      itemCount: results.length,
      itemBuilder: (final context, final index) => itemBuilder(results[index]),
    );
  }

  @override
  Widget buildSuggestions(final BuildContext context) {
    final results = data
        .where(
          (final item) =>
              getName(item).toLowerCase().contains(query.toLowerCase()),
        )
        .toList();

    if (query.isEmpty) {
      return Center(
        child: Text(
          "Type something to search",
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      );
    }

    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (final context, final index) {
        final name = getName(results[index]);
        return ListTile(
          title: Text(name),
          onTap: () {
            query = name;
            showResults(context);
          },
        );
      },
    );
  }

  @override
  ThemeData appBarTheme(final BuildContext context) {
    final theme = Theme.of(context);
    return theme.copyWith(
      appBarTheme: AppBarTheme(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
      ),
      inputDecorationTheme: const InputDecorationTheme(
        hintStyle: TextStyle(color: Colors.grey),
        border: InputBorder.none,
      ),
      textTheme: const TextTheme(
        titleLarge: TextStyle(color: Colors.white, fontSize: 18),
      ),
      iconTheme: const IconThemeData(color: Colors.white),
    );
  }
}
