# Test certificates for `nats-service.localhost`

Made with [cfssl](https://github.com/cloudflare/cfssl) from the JSON files in this folder.
They are valid for ten years (`87600h` in `ca-csr.json` and `ca-config.json`), until 23 December 2036.

To renew them with the same keys:

    cfssl gencert -initca -ca-key=ca-key.pem ca-csr.json | cfssljson -bare ca
    cfssl sign -ca=ca.pem -ca-key=ca-key.pem -config=ca-config.json -profile=server server.csr | cfssljson -bare server
    cfssl sign -ca=ca.pem -ca-key=ca-key.pem -config=ca-config.json -profile=server fakeserver.csr | cfssljson -bare fakeserver
    cfssl sign -ca=ca.pem -ca-key=ca-key.pem -config=ca-config.json -profile=client client.csr | cfssljson -bare client
