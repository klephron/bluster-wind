
enum NavRoute {
  auth("/auth"),
  registration("/registration"),
  createPost("/create_post"),
  feed ("/feed"),
  profile ("/profile"),
  comments ("/comments");

  final String name;
  const NavRoute(this.name);
}