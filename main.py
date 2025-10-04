from fakenos import FakeNOS

if __name__ == "__main__":
    nos = FakeNOS(inventory='inventory.yaml')
    # força todos os hosts para ouvir em 0.0.0.0
    for host in nos.hosts.values():
        host.address = "0.0.0.0"
    nos.start()
