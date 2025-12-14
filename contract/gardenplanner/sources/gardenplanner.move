// Copyright (c) Mysten Labs, Inc.
// Modifications Copyright (c) 2024 IOTA Stiftung
// SPDX-License-Identifier: Apache-2.0

/// Garden Planner Contract
/// A shared object for managing gardenplanner.
/// Rules:
/// - anyone can create and share a gardenplanner
/// - owner can add items
/// - owner can remove items
/// - owner can query count
module gardenplanner::contract {
  /// A shared gardenplanner object.
  public struct Gardenplanner has key {
    id: UID,
    owner: address,
    plant_count: u64
  }

  /// Create and share a Gardenplanner object.
  public fun create(ctx: &mut TxContext) {
    transfer::share_object(Gardenplanner {
      id: object::new(ctx),
      owner: ctx.sender(),
      plant_count: 0
    })
  }

  /// Add an item (only owner can add)
  public fun add_plant(manager: &mut Gardenplanner, ctx: &TxContext) {
    assert!(manager.owner == ctx.sender(), 0);
    manager.plant_count = manager.plant_count + 1;
  }

  /// Remove an item (only owner can remove)
  public fun remove_plant(manager: &mut Gardenplanner, ctx: &TxContext) {
    assert!(manager.owner == ctx.sender(), 0);
    assert!(manager.plant_count > 0, 1);
    manager.plant_count = manager.plant_count - 1;
  }

  /// Get count
  public fun get_plant_count(manager: &Gardenplanner): u64 {
    manager.plant_count
  }
}
