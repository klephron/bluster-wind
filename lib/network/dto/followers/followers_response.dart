
class FollowersResponse {
  int? totalPages;
  int? totalElements;
  int? size;
  List<ContentResponse>? content;
  int? number;
  SortResponse? sort;
  PageableResponse? pageable;
  int? numberOfElements;
  bool? first;
  bool? last;
  bool? empty;

  FollowersResponse(
      {this.totalPages,
        this.totalElements,
        this.size,
        this.content,
        this.number,
        this.sort,
        this.pageable,
        this.numberOfElements,
        this.first,
        this.last,
        this.empty});

  FollowersResponse.fromJson(Map<String, dynamic> json) {
    totalPages = json['totalPages'];
    totalElements = json['totalElements'];
    size = json['size'];
    if (json['content'] != null) {
      content = <ContentResponse>[];
      json['content'].forEach((v) {
        content!.add(ContentResponse.fromJson(v));
      });
    }
    number = json['number'];
    sort = json['sort'] != null ? SortResponse.fromJson(json['sort']) : null;
    pageable = json['pageable'] != null
        ? PageableResponse.fromJson(json['pageable'])
        : null;
    numberOfElements = json['numberOfElements'];
    first = json['first'];
    last = json['last'];
    empty = json['empty'];
  }
}

class ContentResponse {
  int? id;
  String? username;
  String? firstname;
  String? lastname;
  String? aboutMe;
  String? email;
  String? phone;
  double? birthDate;
  String? sex;
  String? location;
  int? followers;
  int? followings;
  bool? followsYou;
  bool? isFollowed;
  String? accountType;
  bool? isMine;

  ContentResponse(
      {this.id,
        this.username,
        this.firstname,
        this.lastname,
        this.aboutMe,
        this.email,
        this.phone,
        this.birthDate,
        this.sex,
        this.location,
        this.followers,
        this.followings,
        this.followsYou,
        this.isFollowed,
        this.accountType,
        this.isMine
      });

  ContentResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    username = json['username'];
    firstname = json['firstname'];
    lastname = json['lastname'];
    aboutMe = json['aboutMe'];
    email = json['email'];
    phone = json['phone'];
    birthDate = json['birthDate'];
    sex = json['sex'];
    location = json['location'];
    followers = json['followers'];
    followings = json['followings'];
    followsYou = json['followsYou'];
    isFollowed = json['isFollowed'];
    accountType = json['accountType'];
    isMine = json['isMine'];
  }
}

class SortResponse {
  bool? empty;
  bool? unsorted;
  bool? sorted;

  SortResponse({this.empty, this.unsorted, this.sorted});

  SortResponse.fromJson(Map<String, dynamic> json) {
    empty = json['empty'];
    unsorted = json['unsorted'];
    sorted = json['sorted'];
  }
}

class PageableResponse {
  int? offset;
  SortResponse? sort;
  int? pageNumber;
  int? pageSize;
  bool? paged;
  bool? unpaged;

  PageableResponse(
      {this.offset,
        this.sort,
        this.pageNumber,
        this.pageSize,
        this.paged,
        this.unpaged});

  PageableResponse.fromJson(Map<String, dynamic> json) {
    offset = json['offset'];
    sort = json['sort'] != null ? SortResponse.fromJson(json['sort']) : null;
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    paged = json['paged'];
    unpaged = json['unpaged'];
  }
}