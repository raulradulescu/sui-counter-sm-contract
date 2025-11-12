module counter::counter {
    use sui::clock;
    use sui::event;
    use sui::object;
    use sui::object::{ID, UID};
    use sui::tx_context;
    use sui::tx_context::TxContext;
    use sui::transfer;

    const E_NOT_OWNER: u64 = 0;

    struct CounterCreated has copy, drop {
        owner: address,
        counter_id: ID,
        created_at: u64,
    }

    struct CounterIncremented has copy, drop {
        owner: address,
        counter_id: ID,
        new_value: u64,
    }

    /// Personal counter object owned by a single account.
    struct Counter has key {
        id: UID,
        owner: address,
        value: u64,
        created_at: u64,
    }

    /// Create a new counter object owned by the sender.
    #[allow(lint(public_entry))]
    public entry fun create_counter(clock: &clock::Clock, ctx: &mut TxContext) {
        let sender = tx_context::sender(ctx);
        let now = clock::timestamp_ms(clock);

        let counter = Counter {
            id: object::new(ctx),
            owner: sender,
            value: 0,
            created_at: now,
        };

        let counter_id = object::uid_to_inner(&counter.id);

        event::emit(CounterCreated { owner: sender, counter_id, created_at: now });

        transfer::transfer(counter, sender);
    }

    /// Increment the caller's counter by one.
    #[allow(lint(public_entry))]
    public entry fun increment(counter: &mut Counter, ctx: &mut TxContext) {
        let sender = tx_context::sender(ctx);
        assert!(counter.owner == sender, E_NOT_OWNER);

        counter.value = counter.value + 1;

        let counter_id = object::uid_to_inner(&counter.id);

        event::emit(CounterIncremented {
            owner: sender,
            counter_id,
            new_value: counter.value,
        });
    }

    /// Read the current counter value without mutating state.
    public fun get_value(counter: &Counter): u64 {
        counter.value
    }
}
