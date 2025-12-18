class UserEntities {
  final int id;
  final String name;
  final String? image;
  final bool? status;

  UserEntities({
    required this.id,
    required this.name,
    required this.image,
    required this.status,
  });
}

final List<UserEntities> userDataEntitiesList = [
  UserEntities(
    id: 0,
    name: 'Gejza',
    image:
        'https://i.pinimg.com/736x/6a/fc/5c/6afc5c43a5050054d7482202e3b75239.jpg',
    status: true,
  ),
  UserEntities(
    id: 1,
    name: 'Riveta',
    image:
        'https://i.pinimg.com/736x/c4/ea/8b/c4ea8bf28dd46e81339c825ff8248533.jpg',
    status: true,
  ),
  UserEntities(
    id: 2,
    name: 'Jana',
    image:
        'https://i.pinimg.com/736x/77/97/83/77978358b8d7308a6fc5afafc07060c6.jpg',
    status: true,
  ),
  UserEntities(
    id: 4,
    name: 'Roman',
    image:
        'https://i.pinimg.com/1200x/14/d9/5d/14d95d6aee7b96e0bb2edc9689fd0fa1.jpg',
    status: true,
  ),
  UserEntities(
    id: 5,
    name: 'Milena',
    image:
        'https://i.pinimg.com/736x/eb/a5/36/eba5365752a7d61f9e71e50756d4e9d7.jpg',
    status: true,
  ),
  UserEntities(
    id: 6,
    name: 'Jaroslav',
    image:
        'https://i.pinimg.com/736x/87/5b/4f/875b4fb82c44a038466807b0dcf884cc.jpg',
    status: false,
  ),
];
