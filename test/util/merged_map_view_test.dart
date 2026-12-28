// Copyright 2026 Google Inc. Use of this source code is governed by an
// MIT-style license that can be found in the LICENSE file or at
// https://opensource.org/licenses/MIT.

import 'package:test/test.dart';

import 'package:sass/src/util/merged_map_view.dart';

void main() {
  group("a nested view", () {
    test("keeps the precedence of its maps", () {
      var inner = MergedMapView([
        {"a": 1, "b": 2},
        {"a": 3},
      ]);
      var outer = MergedMapView([inner]);

      expect(outer, equals({"a": 3, "b": 2}));
    });

    test("keeps the order of its keys", () {
      var inner = MergedMapView([
        {"a": 1, "b": 2},
        {"a": 3, "c": 4},
      ]);
      var outer = MergedMapView([inner]);

      expect(outer.keys, orderedEquals(["a", "b", "c"]));
    });
  });
}
