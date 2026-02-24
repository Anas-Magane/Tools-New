# ================================
# RSA CTF Tool - Installation Guide
# ================================

# Method 1: Install with requirements file
pip install -r requirements.txt

# Method 2: Install packages individually
pip install pycryptodome sympy gmpy2

# For Windows users, if gmpy2 fails:
pip install pycryptodome sympy

# ================================
# Verification
# ================================
python -c "from Crypto.Util.number import long_to_bytes; print('PyCryptodome OK')"
python -c "import sympy; print('SymPy OK')"
python -c "import gmpy2; print('GMPY2 OK')"

# ================================
# Run the tool
# ================================
python Xrsa.py --interactive