def hitung_kata(nama_file: str) -> int:
    try:
        with open(nama_file, "r", encoding="utf-8") as file:
            isi = file.read()
            kata = isi.split()
            return len(kata)
    except FileNotFoundError:
        print(f"Error: File '{nama_file}' tidak ditemukan.")
        return -1


if __name__ == "__main__":
    file_target = "data.txt"
    jumlah = hitung_kata(file_target)

    if jumlah >= 0:
        print(f"Jumlah kata dalam '{file_target}': {jumlah}")
        