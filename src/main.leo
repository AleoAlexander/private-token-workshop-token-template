import workshop_ofac.aleo;

program quanquanvn.aleo {
    mapping balances: address => u64;  

    record Token {
        owner: address, 
        amount: u64,  
    }

    @noupgrade
    async constructor() {}

    async transition mint_public(
        public recipient: address, 
        public amount: u64
    ) -> Future {
        let address_check : Future = workshop_ofac.aleo/address_check(recipient);

        return mint_public_onchain(recipient, amount, address_check);
    }


    async function mint_public_onchain(
        public recipient: address, 
        public amount: u64,
        public address_check : Future
    ) {
        address_check.await();

        let current_amount: u64 = Mapping::get_or_use(balances, recipient, 0u64);
        Mapping::set(balances, recipient, current_amount + amount);
    }



    async transition mint_private(
        private recipient: address,
        private amount: u64
    ) -> (Token,Future) {

        let address_check: Future = workshop_ofac.aleo/address_check(recipient);

        let token: Token = Token {
            owner: recipient,
            amount: amount
        };

        return (token, mint_private_onchain(address_check));

    }
    async function mint_private_onchain(
        address_check : Future
    ){
        address_check.await();
    }



    async transition transfer_public(
        public recipient: address,
        public amount: u64
    ) -> Future {

        let address_check: Future = workshop_ofac.aleo/address_check(recipient);
        return transfer_public_onchain(self.signer, recipient, amount, address_check);
    }



    async function transfer_public_onchain(
        public sender: address, 
        public recipient: address, 
        public amount: u64,
        public address_check : Future
    ) {
        address_check.await();
        let sender_amount: u64 = Mapping::get_or_use(balances, sender, 0u64);
        Mapping::set(balances, sender, sender_amount - amount);

        let receiver_amount: u64 = Mapping::get_or_use(balances, recipient, 0u64);
        Mapping::set(balances, recipient, receiver_amount + amount);
    }


    async transition transfer_private(
        private sender: Token, 
        private recipient: address, 
        private amount: u64
    ) -> (Token, Token, Future) {
       
       let address_check: Future = workshop_ofac.aleo/address_check(recipient);

       let difference: u64 = sender.amount - amount;

       let remaining: Token = Token {
            owner: sender.owner,
            amount: difference
       };

       let transferred: Token = Token {
            owner: recipient,
            amount: amount,
       };

       return (remaining, transferred, transfer_private_onchain(address_check));
    }

    async function transfer_private_onchain(
        public address_check : Future
    ){
        address_check.await();
    }

}
