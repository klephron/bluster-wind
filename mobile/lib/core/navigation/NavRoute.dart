enum NavRoute {
  auth("/auth"),
  registration("/registration"),
  createPost("/create_post"),
  feed ("/feed"),
  profile ("/profile"),
  comments ("/comments"),
  editProfile("/edit_profile"),
  discussion("/discussion"),
  followers("/followers"),
  settings("/settings"),;

  final String name;
  const NavRoute(this.name);
}