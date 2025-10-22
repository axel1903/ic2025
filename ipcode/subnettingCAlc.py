def get_number_ip_addresses(p_prefix: str) -> int:
    """Totaal aantal IP-adressen in het subnet (incl. netwerk & broadcast)."""
    bits = 32 - int(p_prefix.lstrip('/'))
    return 2 ** bits

def get_number_ip_hosts(p_prefix: str) -> int:
    """Aantal bruikbare host-adressen (excl. netwerk & broadcast)."""
    bits = 32 - int(p_prefix.lstrip('/'))
    if bits == 0:
        return 0
    # /31 en /32 hebben geen (klassieke) bruikbare hosts
    return max((2 ** bits) - 2, 0)

# === test ===
if __name__ == "__main__":
    net_number_addr = get_number_ip_addresses('/24')
    net_number_ip_hosts = get_number_ip_hosts('/24')

    print(net_number_addr)       # 256
    print(net_number_ip_hosts)   # 254
