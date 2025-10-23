global MAX_INPUT_SIZE: u32 = 75;

global DIGEST_SIZE: u32 = 32;
global DIGEST_TYPE: [DigestType; 2] = [
    DIGEST_TYPE_BLAKE2S,
    DIGEST_TYPE_BLAKE3
    ];
global DIGEST_TYPE_BLAKE2S: u8 = 0;
global DIGEST_TYPE_BLAKE3: u8 = 1;

pub type Digest = [u8; DIGEST_SIZE];
pub type DigestType = u8;
pub type Message = [u8; MAX_INPUT_SIZE];

pub fn verify_digest(digest_type: DigestType, digest: Digest, msg: Message) {
    assert(DIGEST_TYPE.any(|a| a == digest_type));
    assert(digest.len() == DIGEST_SIZE);
    assert(msg.len() <= MAX_INPUT_SIZE);
    if digest_type == DIGEST_TYPE_BLAKE2S {
        assert(digest == std::hash::blake2s(msg), "Blake2s digest mismatch");
    } else {
        if digest_type == DIGEST_TYPE_BLAKE3 {
            assert(digest == std::hash::blake3(msg), "Blake3 digest mismatch");
        }
    }
}
