#!/usr/bin/env python3
"""
RSA CTF Tool - Complete RSA Decryption Toolkit
"""

from Crypto.Util.number import long_to_bytes, bytes_to_long
import sympy
import math
import argparse

class RSATool:
    def __init__(self):
        self.n = None
        self.e = None
        self.c = None
        self.p = None
        self.q = None
        self.d = None
        self.phi = None
        
    def print_banner(self):
        banner = """
        [+]============================================[+]
        [+]           RSA CTF DECRYPTION TOOL          [+]
        [+]============================================[+]
        [+]                                            [+]
        [+]  Options:                                  [+]
        [+]  1. Decrypt with p and q                   [+]
        [+]  2. Auto-factor n and decrypt              [+]
        [+]  3. Decrypt with private key d             [+]
        [+]  4. Common modulus attack                  [+]
        [+]  5. Fermat factorization                   [+]
        [+]                                            [+]
        [+]============================================[+]
        """
        print(banner)
    
    def decrypt_with_pq(self, n, e, c, p, q):
        """[+] Decrypt using p and q"""
        print("[+] Decrypting with p and q...")
        self.n, self.e, self.c, self.p, self.q = n, e, c, p, q
        
        # Calculate phi and d
        self.phi = (self.p - 1) * (self.q - 1)
        self.d = pow(self.e, -1, self.phi)
        
        # Decrypt
        m = pow(self.c, self.d, self.n)
        flag = long_to_bytes(m)
        
        return self._return_result(flag)
    
    def auto_factor_decrypt(self, n, e, c):
        """[+] Auto factor n and decrypt"""
        print("[+] Attempting to factor n automatically...")
        self.n, self.e, self.c = n, e, c
        
        try:
            factors = sympy.factorint(n)
            if len(factors) == 2:
                self.p, self.q = list(factors.keys())
                print(f"[+] Success: p = {self.p}, q = {self.q}")
                return self.decrypt_with_pq(n, e, c, self.p, self.q)
            else:
                return "[-] Error: n does not have exactly 2 prime factors"
        except Exception as e:
            return f"[-] Factorization failed: {e}"
    
    def decrypt_with_d(self, n, d, c):
        """[+] Decrypt using private key d directly"""
        print("[+] Decrypting with private key d...")
        try:
            m = pow(c, d, n)
            flag = long_to_bytes(m)
            return self._return_result(flag)
        except Exception as e:
            return f"[-] Decryption failed: {e}"
    
    def common_modulus_attack(self, e1, c1, e2, c2, n):
        """[+] Common modulus attack"""
        print("[+] Performing common modulus attack...")
        try:
            # Extended Euclidean algorithm
            gcd, x, y = self.extended_gcd(e1, e2)
            
            if gcd != 1:
                return "[-] GCD of e1 and e2 is not 1"
            
            # Calculate message
            if x < 0:
                c1_inv = pow(c1, -1, n)
                m = (pow(c1_inv, -x, n) * pow(c2, y, n)) % n
            elif y < 0:
                c2_inv = pow(c2, -1, n)
                m = (pow(c1, x, n) * pow(c2_inv, -y, n)) % n
            else:
                m = (pow(c1, x, n) * pow(c2, y, n)) % n
            
            flag = long_to_bytes(m)
            return self._return_result(flag)
        except Exception as e:
            return f"[-] Common modulus attack failed: {e}"
    
    def fermat_factorization(self, n):
        """[+] Fermat factorization for close primes"""
        print("[+] Attempting Fermat factorization...")
        try:
            a = math.isqrt(n)
            b2 = a*a - n
            
            while not self.is_square(b2):
                a += 1
                b2 = a*a - n
            
            b = math.isqrt(b2)
            p = a + b
            q = a - b
            
            if p * q == n:
                print(f"[+] Fermat success: p = {p}, q = {q}")
                return p, q
            else:
                return "[-] Fermat factorization failed"
        except:
            return "[-] Fermat factorization error"
    
    def extended_gcd(self, a, b):
        """Extended Euclidean Algorithm"""
        if a == 0:
            return b, 0, 1
        gcd, x1, y1 = self.extended_gcd(b % a, a)
        x = y1 - (b // a) * x1
        y = x1
        return gcd, x, y
    
    def is_square(self, n):
        """Check if n is a perfect square"""
        root = math.isqrt(n)
        return root * root == n
    
    def _return_result(self, flag):
        """Format and return result"""
        try:
            decoded = flag.decode('utf-8')
            return f"[+] SUCCESS: {decoded}"
        except:
            try:
                decoded = flag.decode('latin-1')
                return f"[+] SUCCESS (latin-1): {decoded}"
            except:
                return f"[+] RAW BYTES: {flag.hex()}"
    
    def interactive_mode(self):
        """[+] Interactive mode for CTF challenges"""
        self.print_banner()
        
        while True:
            print("\n[+] Choose an option:")
            print("  1. Decrypt with p and q")
            print("  2. Auto-factor n and decrypt") 
            print("  3. Decrypt with private key d")
            print("  4. Common modulus attack")
            print("  5. Fermat factorization")
            print("  6. Exit")
            
            choice = input("\n[+] Enter choice (1-6): ").strip()
            
            if choice == '1':
                n = int(input("[+] Enter n: "))
                e = int(input("[+] Enter e: "))
                c = int(input("[+] Enter c: "))
                p = int(input("[+] Enter p: "))
                q = int(input("[+] Enter q: "))
                result = self.decrypt_with_pq(n, e, c, p, q)
                print(f"\n{result}")
                
            elif choice == '2':
                n = int(input("[+] Enter n: "))
                e = int(input("[+] Enter e: "))
                c = int(input("[+] Enter c: "))
                result = self.auto_factor_decrypt(n, e, c)
                print(f"\n{result}")
                
            elif choice == '3':
                n = int(input("[+] Enter n: "))
                d = int(input("[+] Enter d: "))
                c = int(input("[+] Enter c: "))
                result = self.decrypt_with_d(n, d, c)
                print(f"\n{result}")
                
            elif choice == '4':
                n = int(input("[+] Enter n: "))
                e1 = int(input("[+] Enter e1: "))
                c1 = int(input("[+] Enter c1: "))
                e2 = int(input("[+] Enter e2: "))
                c2 = int(input("[+] Enter c2: "))
                result = self.common_modulus_attack(e1, c1, e2, c2, n)
                print(f"\n{result}")
                
            elif choice == '5':
                n = int(input("[+] Enter n: "))
                result = self.fermat_factorization(n)
                print(f"\n[+] Fermat result: {result}")
                
            elif choice == '6':
                print("[+] Exiting...")
                break
            else:
                print("[-] Invalid choice!")

def main():
    parser = argparse.ArgumentParser(description='RSA CTF Decryption Tool')
    parser.add_argument('-i', '--interactive', action='store_true', help='Interactive mode')
    
    args = parser.parse_args()
    
    tool = RSATool()
    
    if args.interactive:
        tool.interactive_mode()
    else:
        print("[+] Starting RSA CTF Tool in interactive mode...")
        tool.interactive_mode()

if __name__ == "__main__":
    main()