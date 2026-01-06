part of 'navigation_cubit.dart';

abstract class NavigationState extends Equatable {
  const NavigationState();

  @override
  List<Object> get props => [];
}

class NavigationInitial extends NavigationState {
  const NavigationInitial();
}

class NavigationChanged extends NavigationState {
  final int index;

  const NavigationChanged(this.index);

  @override
  List<Object> get props => [index];
}

