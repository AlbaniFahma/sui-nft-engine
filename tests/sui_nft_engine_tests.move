#[test_only]
module sui_nft_engine::sui_nft_engine_tests {
    use sui::test_scenario;
    use sui_nft_engine::nft_engine::{Self, DynamicNFT};
    use std::string;

    #[test]
    fun test_mint_and_level_up() {
        let admin = @0xA1B2;
        let mut scenario = test_scenario::begin(admin);

        // 1. Uji fungsi mint_nft
        {
            nft_engine::mint_nft(
                string::utf8(b"Viper Mech NFT"), 
                test_scenario::ctx(&mut scenario)
            );
        };

        // 2. Uji apakah NFT berhasil dicetak dan level awal bisa naik
        test_scenario::next_tx(&mut scenario, admin);
        {
            // Memisahkan penulisan generic type agar compiler versi Anda tidak bingung
            let mut nft: DynamicNFT = test_scenario::take_from_sender(&scenario);
            
            // Verifikasi logika naik level
            nft_engine::level_up(&mut nft);

            // Kembalikan objek NFT ke penyimpanan setelah dimodifikasi
            test_scenario::return_to_sender(&scenario, nft);
        };
        
        test_scenario::end(scenario);
    }
}