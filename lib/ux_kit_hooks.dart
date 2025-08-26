import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:ux_kit_core/ux_kit_core.dart';

export 'package:ux_kit_core/ux_kit_core.dart';

const useInput = _InputHookCreator();

class _InputHookCreator {
  const _InputHookCreator();

  FormInput<T> form<T>({
    List<Object?>? keys,
    FutureOr<List>? value,
    required FormConfig<T> config,
  }) {
    return use(_InputHook(
      keys: keys,
      config: config,
      value: value,
      builder: FormInput.init,
    ));
  }

  ListInput<T, S, U, M, C, I> list<T, S, U, M, C extends InputConfig<S, U>, I extends Input<T, S, U, C>>({
    List<Object?>? keys,
    FutureOr<List<U?>>? value,
    required ListConfig<T, S, U, C, I> config,
  }) {
    return use(_InputHook(
      keys: keys,
      config: config,
      value: value,
      builder: ListInput.init,
    ));
  }

  TextInput<M> text<M>({
    List<Object?>? keys,
    FutureOr<String>? text,
    required TextConfig<M> config,
  }) {
    return use(_InputHook(
      keys: keys,
      config: config,
      value: text,
      builder: TextInput.init,
    ));
  }

  NumberInput<M> number<M>({
    List<Object?>? keys,
    FutureOr<String>? text,
    required NumberConfig<M> config,
  }) {
    return use(_InputHook(
      keys: keys,
      config: config,
      value: text,
      builder: NumberInput.init,
    ));
  }

  EmailInput<M> email<M>({
    List<Object?>? keys,
    FutureOr<String>? text,
    required EmailConfig<M> config,
  }) {
    return use(_InputHook(
      keys: keys,
      config: config,
      value: text,
      builder: EmailInput.init,
    ));
  }

  PhoneInput<M> phone<M>({
    List<Object?>? keys,
    FutureOr<PhoneBundle>? value,
    required PhoneConfig<M> config,
  }) {
    return use(_InputHook(
      keys: keys,
      config: config,
      value: value,
      builder: PhoneInput.init,
    ));
  }

  PasswordInput<M> password<M>({
    List<Object?>? keys,
    required PasswordConfig<M> config,
  }) {
    return use(_InputHook(
      keys: keys,
      config: config,
      builder: PasswordInput.init,
    ));
  }

  DateInput<M> date<M>({
    List<Object?>? keys,
    FutureOr<String>? text,
    required DateConfig<M> config,
  }) {
    return use(_InputHook(
      keys: keys,
      config: config,
      value: text,
      builder: DateInput.init,
    ));
  }

  RequiredBoolInput<M> trueOrFalse<M>({
    List<Object?>? keys,
    FutureOr<bool>? value,
    required RequiredBoolConfig<M> config,
  }) {
    return use(_InputHook(
      keys: keys,
      config: config,
      value: value,
      builder: RequiredBoolInput.init,
    ));
  }

  OptionalBoolInput<M> optionalTrueOrFalse<M>({
    List<Object?>? keys,
    FutureOr<bool>? value,
    required OptionalBoolConfig<M> config,
  }) {
    return use(_InputHook(
      keys: keys,
      config: config,
      value: value,
      builder: OptionalBoolInput.init,
    ));
  }

  NullableBoolInput<M> nullableTrueOrFalse<M>({
    List<Object?>? keys,
    FutureOr<bool?>? value,
    required NullableBoolConfig<M> config,
  }) {
    return use(_InputHook(
      keys: keys,
      config: config,
      value: value,
      builder: NullableBoolInput.init,
    ));
  }

  RequiredOptionsInput<T, M> state<T extends Option<M>, M>({
    List<Object?>? keys,
    FutureOr<T>? value,
    required RequiredOptionsConfig<T, M> config,
  }) {
    return use(_InputHook(
      keys: keys,
      config: config,
      value: value,
      builder: RequiredOptionsInput.init,
    ));
  }
}


class _InputHook<T, S, U, C extends InputConfig<S, U>, I extends Input<T, S, U, C>> extends Hook<I> {
  const _InputHook({
    super.keys,
    required this.config,
    required this.builder,
    this.value,
  });

  final C config;
  final I Function(C config) builder;
  final FutureOr<U>? value;

  @override
  _InputHookState<T, S, U, C, I> createState() => _InputHookState();
}

class _InputHookState<T, S, U, C extends InputConfig<S, U>, I extends Input<T, S, U, C>> extends HookState<I, _InputHook<T, S, U, C, I>> {

  late I input;

  @override
  void initHook() async {
    super.initHook();
    input = hook.builder(hook.config);
    input.addDefaultListeners();
    switch (hook.value) {
      case U():
        input.updateStatus(
          fetch: FetchStatus.success,
          dirty: true,
        );
      case Future<U> future:
        try {
          input.updateStatus(fetch: FetchStatus.loading);
          if (await future case U value when context.mounted) {
            input.update(value);
            input.updateStatus(fetch: FetchStatus.success);
          }
          input.updateStatus(fetch: FetchStatus.success);
        } catch (_) {
          input.updateStatus(fetch: FetchStatus.error);
        }
    }
  }

  @override
  I build(BuildContext context) => input;

  @override
  void dispose() {
    input.dispose();
    super.dispose();
  }
}
