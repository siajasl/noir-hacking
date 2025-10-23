mod digests;

global MAX_INPUT_SIZE: u32 = 75;
pub type InputData = [u8; MAX_INPUT_SIZE];

fn main(digest_type: digests::DigestType, digest: digests::Digest, msg: InputData) {
    digests::verify_digest(digest_type, digest, msg);
}
