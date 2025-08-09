class Mahasiswa {
  String id;
  String nama;
  String nim;
  String jurusan;

  Mahasiswa({
    required this.id,
    required this.nama,
    required this.nim,
    required this.jurusan,
      });

      factory Mahasiswa.fromMap(Map<String, dynamic> data, String documentId){
        return Mahasiswa(id: documentId,
         nama: data['nama']?? '', 
         nim: data['nim']?? '',
         jurusan: data['jurusan']??'',
         );
      }
      Map<String,dynamic>toMap(){
        return{
          'nama': nama,
          'nim' : nim,
          'jurusan' : jurusan,
        };
      }
}