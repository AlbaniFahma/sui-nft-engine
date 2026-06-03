module sui_nft_engine::nft_engine {
    use sui::object::{Self, UID};
    use sui::transfer;
    use sui::tx_context::{Self, TxContext};
    use std::string::{String};

    // Struktur utama NFT
    public struct DynamicNFT has key, store {
        id: UID,
        name: String,
        level: u64,
    }

    // Fungsi untuk mencetak (mint) NFT baru
    public entry fun mint_nft(name: String, ctx: &mut TxContext) {
        let nft = DynamicNFT {
            id: object::new(ctx),
            name: name,
            level: 1,
        };
        transfer::transfer(nft, tx_context::sender(ctx));
    }

    // Fungsi untuk memperbarui level
    public entry fun level_up(nft: &mut DynamicNFT) {
        nft.level = nft.level + 1;
    }
}