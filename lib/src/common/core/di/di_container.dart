import 'dart:collection';

/// Signature of functions used to produce dependencies. The current container
/// is passed in so factories can resolve nested dependencies when needed.
typedef Factory<T> = T Function(Resolver resolver);

/// The GDID (Global Dependency Injection Domain) aware dependency container.
///
/// The container supports multiple scopes identified by a string GDID which
/// allows consumers (e.g. feature modules or bootstrapping flows) to prepare
/// their own dependency graphs while still being able to fall back to a parent
/// scope. This enables patterns such as setting up dependencies during the
/// splash screen and then exposing the resulting resolver through the widget
/// tree.
class DiContainer implements Registrar, Resolver {
  DiContainer._(this._gdid, this._parent);

  /// Default GDID used when none is provided.
  static const String globalDomainId = '__global_scope__';

  static final Map<String, DiContainer> _registry = HashMap();

  final String _gdid;
  final Resolver? _parent;

  final Map<_DependencyKey, Factory<Object?>> _factories = {};
  final Map<_DependencyKey, Factory<Object?>> _lazyFactories = {};
  final Map<_DependencyKey, Object?> _instances = {};

  /// Returns the GDID associated with this container.
  String get gdid => _gdid;

  /// Returns the root container for the provided GDID. If the container does
  /// not exist yet it will be created.
  factory DiContainer({
    String gdid = globalDomainId,
    Resolver? parent,
    bool recreate = false,
  }) {
    if (!recreate) {
      final existing = _registry[gdid];
      if (existing != null) {
        return existing;
      }
    }

    final container = DiContainer._(gdid, parent);
    _registry[gdid] = container;
    return container;
  }

  /// Returns an existing container for the provided GDID or throws if it has
  /// not been created yet.
  static DiContainer of(String gdid) {
    final container = _registry[gdid];
    if (container == null) {
      throw StateError('No DI container registered for GDID "$gdid".');
    }
    return container;
  }

  /// Creates a scoped container that uses the current container as a parent.
  /// The new scope is registered under the provided [gdid].
  DiContainer createScope(String gdid) {
    final scope = DiContainer._(gdid, this);
    _registry[gdid] = scope;
    return scope;
  }

  /// Disposes (removes) the container registered for [gdid].
  static void disposeScope(String gdid) {
    _registry.remove(gdid);
  }

  @override
  void registerFactory<T>(Factory<T> factory, {String? name}) {
    final key = _DependencyKey(T, name);
    _factories[key] = factory;
    // Remove any stale lazy singleton or cached instance for the same key.
    _lazyFactories.remove(key);
    _instances.remove(key);
  }

  @override
  void registerLazySingleton<T>(Factory<T> factory, {String? name}) {
    final key = _DependencyKey(T, name);
    _lazyFactories[key] = factory;
    // Ensure any eager instance is cleared so the lazy factory is used.
    _instances.remove(key);
  }

  @override
  void registerSingleton<T>(T singleton, {String? name}) {
    final key = _DependencyKey(T, name);
    _instances[key] = singleton;
    // Eager singleton overrides factories.
    _factories.remove(key);
    _lazyFactories.remove(key);
  }

  @override
  void unregisterSingleton<T>({String? name}) {
    final key = _DependencyKey(T, name);
    _instances.remove(key);
  }

  @override
  T resolve<T>([String? name]) {
    final key = _DependencyKey(T, name);

    if (_instances.containsKey(key)) {
      return _instances[key] as T;
    }

    final lazyFactory = _lazyFactories[key];
    if (lazyFactory != null) {
      final instance = lazyFactory(this);
      _instances[key] = instance;
      return instance as T;
    }

    final factory = _factories[key];
    if (factory != null) {
      return factory(this) as T;
    }

    if (_parent case final parent?) {
      return parent.resolve<T>(name);
    }

    throw StateError(
      'Dependency of type $T (name: $name, gdid: $_gdid) is not registered.',
    );
  }

  @override
  void clear() {
    _factories.clear();
    _lazyFactories.clear();
    _instances.clear();
  }
}

/// Interface implemented by types that can register dependencies.
abstract class Registrar {
  void registerFactory<T>(Factory<T> factory, {String? name});
  void registerSingleton<T>(T singleton, {String? name});
  void registerLazySingleton<T>(Factory<T> factory, {String? name});
  void unregisterSingleton<T>({String? name});
  void clear();
}

/// Interface implemented by types that can resolve dependencies.
abstract class Resolver {
  T resolve<T>([String? name]);
}

class _DependencyKey {
  const _DependencyKey(this.type, this.name);

  final Type type;
  final String? name;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is _DependencyKey && other.type == type && other.name == name;
  }

  @override
  int get hashCode => Object.hash(type, name);
}

