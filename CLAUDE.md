# lex-cognitive-flexibility

**Level 3 Leaf Documentation**
- **Parent**: `/Users/miverso2/rubymine/legion/extensions-agentic/CLAUDE.md`
- **Gem**: `lex-cognitive-flexibility`

## Purpose

Tracks the agent's ability to shift between task sets and cognitive rule frameworks. Each switch between active task sets incurs a switch cost. A flexibility score adapts via EMA based on switch success. If the agent dwells too long in one task set with low flexibility, it is flagged as perseverating. Includes a periodic `Tick` actor that decays switch cost over time.

## Gem Info

| Field | Value |
|---|---|
| Gem name | `lex-cognitive-flexibility` |
| Version | `0.1.0` |
| Namespace | `Legion::Extensions::CognitiveFlexibility` |
| Ruby | `>= 3.4` |
| License | MIT |
| GitHub | https://github.com/LegionIO/lex-cognitive-flexibility |

## File Structure

```
lib/legion/extensions/cognitive_flexibility/
  cognitive_flexibility.rb          # Top-level require
  version.rb                        # VERSION = '0.1.0'
  client.rb                         # Client class
  actors/
    tick.rb                         # Tick actor — Every 10s, decays switch cost
  helpers/
    constants.rb                    # Rates, thresholds, rule types, labels
    task_set.rb                     # TaskSet value object
    flexibility_engine.rb           # Engine: task sets, switch history
  runners/
    cognitive_flexibility.rb        # Runner module
```

## Key Constants

| Constant | Value | Meaning |
|---|---|---|
| `MAX_TASK_SETS` | 30 | Task set cap |
| `MAX_SWITCH_HISTORY` | 200 | Switch history ring buffer |
| `MAX_RULES_PER_SET` | 20 | Rules per task set |
| `SWITCH_COST_BASE` | 0.15 | Initial cost applied when switching task sets |
| `SWITCH_COST_DECAY` | 0.02 | Cost reduction per `tick` call |
| `PERSEVERATION_THRESHOLD` | 0.7 | Dominance threshold for perseveration check |
| `DEFAULT_FLEXIBILITY` | 0.6 | Starting flexibility score |
| `ADAPTATION_ALPHA` | 0.1 | EMA alpha for flexibility updates |
| `RULE_TYPES` | array | `if_then`, `mapping`, `category`, `sorting`, `priority`, `sequence`, `conditional` |
| `FLEXIBILITY_LABELS` | hash | `fluid` (0.8+), `flexible`, `moderate`, `rigid`, `perseverative` |

## Helpers

### `TaskSet`

Represents a named rule framework the agent can operate under.

- `initialize(id:, name:, domain:)` — starts inactive
- `activate`, `deactivate`
- `add_rule(type:, condition:, action:)` — adds rule up to `MAX_RULES_PER_SET`
- `dominant?` — rule count above a threshold suggesting over-specialization
- `to_h`

### `FlexibilityEngine`

- `initialize` — starts with no task sets, switch cost 0.0, flexibility at `DEFAULT_FLEXIBILITY`
- `create_task_set(name:, domain: :general)` — returns nil if at cap; sets first as current
- `add_rule(set_id:, type:, condition:, action:)`
- `switch_to(set_id:)` — deactivates current, activates target, sets `switch_cost = SWITCH_COST_BASE`, calls `update_flexibility(:success)`
- `current_set`, `flexibility_label`, `perseverating?`, `available_sets`
- `tick` — reduces switch cost by `SWITCH_COST_DECAY`, floor 0.0

## Actors

### `Actors::Tick`

- Interval: `INTERVAL = 10` seconds
- Calls `update_cognitive_flexibility` on the runner, which triggers `engine.tick` to decay switch cost

## Runners

**Module**: `Legion::Extensions::CognitiveFlexibility::Runners::CognitiveFlexibility`

| Method | Key Args | Returns |
|---|---|---|
| `create_task_set` | `name:`, `domain: :general` | `{ success:, task_set: }` or `{ success: false, reason: :limit_reached }` |
| `add_rule` | `set_id:`, `type:`, `condition:`, `action:` | `{ success:, rule: }` |
| `switch_set` | `set_id:` | `{ success:, task_set:, switch_cost: }` |
| `current_task_set` | — | `{ success:, task_set: }` |
| `available_sets` | — | `{ sets:, count: }` |
| `flexibility_level` | — | `{ flexibility:, label:, perseverating:, switch_cost: }` |
| `update_cognitive_flexibility` | — | `{ success:, switch_cost: }` — decays switch cost |
| `cognitive_flexibility_stats` | — | engine `to_h` |

Private: `engine` — memoized `FlexibilityEngine`.

## Integration Points

- **`lex-tick`**: The `Tick` actor runs the maintenance cycle. When `lex-cortex` is loaded, cortex may drive this instead.
- **`lex-cognitive-flexibility-training`**: The training extension measures and reduces switch cost over practice trials. Flexibility tracks live operating state; training builds the underlying capability.

## Development Notes

- `perseverating?` requires both `dominant?` on current set AND `flexibility < 0.4`. A well-populated task set in a highly flexible agent is not flagged as perseveration.
- EMA alpha 0.1 is intentionally slow; flexibility changes are gradual.
- In-memory only.

---

**Maintained By**: Matthew Iverson (@Esity)
