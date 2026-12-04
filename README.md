# ST Programming And Design Patterns

Structured Text examples for CODESYS V3.5, from a single device block up to object oriented design patterns. Every example belongs to the same small plant, a tank filling station with valves, pumps, a mixer and a heater, so the projects read like parts of one machine.

All code is plain Structured Text. There are no visualizations and no graphical bodies, so every project can be read, diffed and reviewed as text.

## Requirements

- CODESYS V3.5 SP21 (the projects were created and compiled with 3.5.21.0)
- CODESYS Control Win V3 simulation, no hardware needed
- Library: Standard

Every project compiles with 0 errors and 0 warnings.

## Projects

| Folder | Topic | What It Shows |
| --- | --- | --- |
| `01_device_control` | Two position device | Valve or damper block with configurable limit switches (none, open, closed, both), spring return or bistable drive, travel time supervision, fault codes and reset. A config struct per instance. |
| `02_alarm_management` | Alarm manager | Alarm table as a constant struct array, alarm classes, latching alarms, acknowledge, occurrence counters, active list sorted by class, horn output. |
| `03_oop_basics/01_encapsulation` | Encapsulation | Flow totalizer whose state is private and changed only through its inputs. |
| `03_oop_basics/02_inheritance` | Inheritance | Motor base block with start, stop and feedback supervision; pump and agitator blocks extend it with `EXTENDS` and `SUPER^()`. |
| `03_oop_basics/03_methods_properties` | Methods and properties | Tank block with methods (`CanAccept`, `ResetStatistics`) and properties with Get and Set accessors, including a read only property and a checked setter. |
| `03_oop_basics/04_polymorphism` | Polymorphism | Abstract actuator with abstract methods; valve, pump and heater implement them; one pointer array calls them all. `THIS^` for late binding. |
| `03_oop_basics/05_interfaces` | Interfaces | `I_Device` implemented by conveyor, mixer and dosing pump; an interface array and a function with `ARRAY[*]` that knows only the interface. |
| `04_reusable_blocks/01_fb_debounce` | Debounce | Input filter with separate on and off delays and a bounce counter. |
| `04_reusable_blocks/02_fn_scale_analog` | Scaling function | Raw analog value to engineering units with clamping and under or over range flags. |
| `04_reusable_blocks/03_fb_ramp` | Ramp | Time based setpoint ramp with separate up and down rates, independent of the task cycle. |
| `05_design_patterns/01_state_machine` | State machine | Batch fill sequence as a `CASE` on an enum with step timer, step entry flag, timeout and abort. |
| `05_design_patterns/02_strategy` | Strategy | Temperature controller that receives its algorithm through `I_ControlStrategy`: on off with hysteresis or proportional, swapped at runtime. |
| `05_design_patterns/03_observer` | Observer | Alarm publisher with subscribe and unsubscribe; horn and event log blocks receive events through `I_AlarmObserver`. |
| `05_design_patterns/04_command_queue` | Command queue | Ring buffer queue with `Push`, `Pop`, `Clear` and properties; a consumer executes one command at a time. |
| `05_design_patterns/05_template_method` | Template method | Abstract cleaning cycle fixes the step order; tank cleaning and pipe cleaning fill in the steps. |
| `05_design_patterns/06_adapter` | Adapter | An old drive block with a control word is wrapped so it fits `I_Motor`, next to a direct starter that implements the same interface. |
| `06_integration_example` | Integration | The filling station put together: scaling, debounce, two position devices, pump ramp, alarm manager and a batch sequence that stops on fault alarms. Includes a plant simulation program. |

## Folder Layout

Each project folder holds:

- `<name>.project`: the CODESYS project
- `st/`: every object exported as a `.st` file, for reading and diffs
- `xml/`: PLCopen XML export

The exports are made with `tools/codesys/export_st.py` and checked with `tools/codesys/check_st.py`.

## Running An Example

1. Open the `.project` file in CODESYS V3.5 SP21.
2. Build with `Build > Build` and check for 0 errors and 0 warnings.
3. Go online with the simulation (`Online > Simulation`, then `Online > Login`) and start the application.
4. Write the input variables of `PRG_Main` from the online view and watch the outputs.

## Coding Standard

- Header box on every object with name, project, brief, version, date, author and copyright.
- Names: `PRG_`, `FB_`, `FN_`, `I_`, `ST_`, `EN_`, `GVL_` for objects. Variables as `<scope>_<type><Name>`, for example `i_xStart`, `o_rSpeed`, `l_tonDelay`, `g_xV101Coil`.
- Enums are `qualified_only` and `strict`; global variable lists are `qualified_only`.
- Every variable has a comment; comments are in Title Case.
- Tabs for indentation, blank lines inside every block.

## License

See [LICENSE](LICENSE).
