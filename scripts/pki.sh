#!/usr/bin/env bash
# https://github.com/drduh/config/blob/main/scripts/pki.sh
# https://tools.ietf.org/html/rfc5280
# Generates RSA PKI with root, server and client certificates

#set -x # uncomment to debug

set -o errexit
set -o errtrace
set -o nounset
set -o pipefail

umask 077

export LC_ALL="C"

# Directory to save output materials
readonly MATS="pki"

# Path to openssl binary
#readonly OPENSSL="/opt/homebrew/bin/openssl"
readonly OPENSSL="/usr/bin/openssl"

# Path to openssl configuration
readonly OPENSSL_CNF="./openssl.cnf"

# Days to self-sign CA for (1 year - 15 days)
readonly CA_DAYS="350"

# Days to sign leaf certificates
readonly CERT_DAYS="90"

# Key size (RSA)
readonly KEYSIZE="4096"

# Signing algo
readonly DEFAULT_MD="sha384"

# Serial number size (in bytes)
readonly SERIAL_SIZE=16

timestamp() { # Format current date and time.
  date +"%A %b %d %H:%M:%S"
}

log() { # Print formatted and timestamped events.
  local color="${1}"
  shift
  tput setaf "${color}" 2>/dev/null || true
  printf '(%s) %s\n' "$(timestamp)" "$*"
  tput sgr0 2>/dev/null || true
}

fail() { log 1 "$@"; exit 1; }

init_openssl_bin() { # Check for valid OpenSSL binary.
  [[ -x "${OPENSSL}" ]] || fail "need ${OPENSSL}"
}

init_openssl_cnf() { # Check for OpenSSL configuration.
  [[ -f "${OPENSSL_CNF}" ]] || fail "need ${OPENSSL_CNF}"
}

init_mats_dir() { # Create output directory.
  mkdir -p "${MATS}"
}

init_cert_suffix() { # Select suffix for common names.
  local letters
  letters="$(head -c 512 /dev/urandom | tr -dc '[:upper:]')"
  CERT_SUFFIX="${letters:0:6}"
}

gen_cert_serial() { # Generate a random hex serial number.
  $OPENSSL rand -hex "${SERIAL_SIZE}"
}

preflight() {
  init_openssl_bin
  init_openssl_cnf
  init_mats_dir
  init_cert_suffix
}

gen_private_key() { # Generate private key unless one exists.
  if [[ ! -f "${MATS}/${1}.key" ]]; then
    $OPENSSL genrsa -out "${MATS}/${1}.key" "${KEYSIZE}"
  fi
}

gen_signing_req() { # Generate CSR.
  $OPENSSL req \
    -new \
    -"${DEFAULT_MD}" \
    -subj "/CN=${2}" \
    -key "${MATS}/${1}.key" \
    -out "${MATS}/${1}.csr"
}

self_sign_cert() { # Self-sign certificate authority unless one exists.
  if [[ ! -f "${MATS}/${1}.pem" ]]; then
    $OPENSSL req \
      -new \
      -x509 \
      -days "${CA_DAYS}" \
      -"${DEFAULT_MD}" \
      -subj "/CN=${2}" \
      -config "${OPENSSL_CNF}" \
      -extensions v3_ca \
      -set_serial "0x$(gen_cert_serial)" \
      -key "${MATS}/${1}.key" \
      -out "${MATS}/${1}.pem" ||
      fail "failed to sign certificate authority"
  fi
}

sign_with_ca() { # Sign with certificate authority.
  $OPENSSL x509 \
    -req \
    -days "${CERT_DAYS}" \
    -"${DEFAULT_MD}" \
    -extfile "${OPENSSL_CNF}" \
    -extensions "${2}" \
    -set_serial "0x$(gen_cert_serial)" \
    -CA "${MATS}/ca.pem" \
    -CAkey "${MATS}/ca.key" \
    -in "${MATS}/${1}.csr" \
    -out "${MATS}/${1}.pem"
}

get_cert_detail() { # Print certificate details.
  printf '%0.s=' {1..80}
  printf '\n'
  $OPENSSL x509 \
    -noout \
    -issuer \
    -subject \
    -dates \
    -serial \
    -fingerprint \
    -sha256 \
    -in "${MATS}/${1}.pem" |
    while IFS='=' read -r key value; do
      key=${key/sha256 Fingerprint/SHA-256}
      printf '| %-10s %s\n' "$key:" "$value"
    done
  printf '%0.s=' {1..80}
  printf '\n'
}

gen_cred_ca() { # Create certificate authority credentials.
  local credName="${1:-ca}" commonName="${2:-CA-${CERT_SUFFIX}}"
  gen_private_key "$credName"
  self_sign_cert  "$credName" "$commonName"
  get_cert_detail "$credName"
}

gen_cred_server() { # Create server credentials.
  local credName="${1:-server}" commonName="${2:-SERVER-${CERT_SUFFIX}}"
  gen_private_key "$credName"
  gen_signing_req "$credName" "$commonName"
  sign_with_ca    "$credName" tls_server
  get_cert_detail "$credName"
}

gen_cred_client() { # Create client credentials.
  local credName="${1:-client}" commonName="${2:-CLIENT-${CERT_SUFFIX}}"
  gen_private_key "$credName"
  gen_signing_req "$credName" "$commonName"
  sign_with_ca    "$credName" tls_client
  get_cert_detail "$credName"
}

# 0. Check tools, create output directory and pick name suffix
preflight

# 1. Generate certificate authority credential
gen_cred_ca "ca"

# 2. Generate server credential
gen_cred_server "server"

# 3. Generate client credential
gen_cred_client "client"
