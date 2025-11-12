# Sui Counter Homework

On-chain counter implementation for the bootcamp assignment.

## Package Details

- **Package ID:** `0x49b14122d84dca94eba22fa15660015da1ab60329e55c96738b6f6fc95643526`
- **Publish Transaction:** `DwGYorDuZepoyrkN1hHFp3XfjNt4tv8cXJ5Yai8QDgYq`
- **Upgrade Cap ID:** `0xbb2500a2fa6df0c39ff11dc4adc8ce6a7b0d6ae13bdfff55b6b6178a0d48fe36`

## Build & Test

```bash
sui move build
sui move test
```

## Deployment (Testnet)

```bash
sui client publish \
  --gas-budget 200000000 \
  --skip-fetch-latest-git-deps
```

## Interacting

1. Create a counter (requires shared clock object `0x6`):
  ```bash
  sui client call \
    --package 0x49b14122d84dca94eba22fa15660015da1ab60329e55c96738b6f6fc95643526 \
    --module counter \
    --function create_counter \
    --args 0x6 \
    --gas-budget 50000000
  ```
  - **Tx Digest:** `GpLeVHtJkRm5vBHavgAJQ3cDgsAzTCCZGZv2Emtj2rGj`
  - **Counter Object ID:** `0x70134035902a47c5a2909742d1cd1e6330423b14d9e93c676d3ce8c4fd8e2f3d`

2. Increment an existing counter:
  ```bash
  sui client call \
    --package 0x49b14122d84dca94eba22fa15660015da1ab60329e55c96738b6f6fc95643526 \
    --module counter \
    --function increment \
    --args <COUNTER_OBJECT_ID> \
    --gas-budget 50000000
  ```

3. Inspect counter state:
  ```bash
  sui client object <COUNTER_OBJECT_ID>
  ```

## Explorer Links

- Package: https://suiscan.xyz/testnet/object/0x49b14122d84dca94eba22fa15660015da1ab60329e55c96738b6f6fc95643526/tx-blocks
- Digest: DwGYorDuZepoyrkN1hHFp3XfjNt4tv8cXJ5Yai8QDgYq
- Create Counter Tx: https://suiscan.xyz/testnet/tx/GpLeVHtJkRm5vBHavgAJQ3cDgsAzTCCZGZv2Emtj2rGj

## Notes

- Gas coin used for publish: `0x6439eb468c51ca99c0d0ff65c3d2243c145264d10da2e9c628361cee97221a60` (spent ~0.011 SUI).
