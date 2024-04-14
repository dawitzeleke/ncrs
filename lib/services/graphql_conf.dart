// ignore_for_file: constant_identifier_names

import 'package:ecis/config/utils/constants.dart';
import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GraphQLConfiguration {
  static const String _baseUrl = Constants.baseStagingUrl;

  final ValueNotifier<GraphQLClient> client = ValueNotifier(
    GraphQLClient(
      link: HttpLink(
        _baseUrl,
      ),
      cache: GraphQLCache(
        store: InMemoryStore(),
      ),
    ),
  );

  ValueNotifier<String> accessTokenNotifier = ValueNotifier('');

  GraphQLClient clientToQuery() {
    return GraphQLClient(
      cache: GraphQLCache(),
      link: AuthLink(getToken: () async {
        final prefs = await SharedPreferences.getInstance();
        accessTokenNotifier.value =
            "Bearer ${prefs.getString(Constants.userAccessTokenKey)}";

        return accessTokenNotifier.value;
      }).concat(
        HttpLink(
          _baseUrl,
          defaultHeaders: {
            'Authorization': accessTokenNotifier.value,
          },
        ),
      ),
    );
  }
}

class GraphQLConfigurationForauth {
  static final HttpLink httpLink = HttpLink(Constants.baseStagingUrl);

  static final Link link = httpLink;

  static final GraphQLClient client = GraphQLClient(
    link: link,
    cache: GraphQLCache(),
  );

  GraphQLClient clientToQuery() {
    return client;
  }
}
