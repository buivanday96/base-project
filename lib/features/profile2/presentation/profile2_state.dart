sealed class Profile2State {
  const Profile2State();
}

final class Profile2Initial extends Profile2State {
  const Profile2Initial();
}

final class Profile2Loading extends Profile2State {
  const Profile2Loading();
}

final class Profile2Success extends Profile2State {
  const Profile2Success(this.data);

  final String data;
}

final class Profile2Error extends Profile2State {
  const Profile2Error(this.message);

  final String message;
}

