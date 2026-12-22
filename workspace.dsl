/*
* C4 model of Kernel Tuner (Structurizr DSL).
*
* Views: system context, containers, components, and two dynamic views.
* Render with structurizr-cli, see README.md in this directory.
*
* Keep this in sync with kernel_tuner/ when modules are added or renamed.
*/
workspace "Kernel Tuner" "Auto-tuner for GPU and other accelerator kernels." {
	
	!identifiers hierarchical
	
	model {
		user = person "Kernel developer" "Writes a kernel and a Python tuning script, and runs it to find the best kernel configuration."
		
		kt = softwareSystem "Kernel Tuner" "Python library that compiles, runs and benchmarks many configurations of a kernel and searches for the best one." {
			
			tags "Library"
			
			lib = container "kernel_tuner package" "Importable Python library, installed with pip." "Python" {
				
				interface = component "User interface" "tune_kernel, run_kernel, tune_kernel_T1 and the kernel_tuner CLI. Validates options, builds the search space and selects strategy and runner." "interface.py" "Hotspot High" {
					properties {
						"hotspot" "tune_kernel (cognitive 110, cyclomatic 61, 278 lines) and tune_kernel_T1 (77/46)."
						"worst function" "interface.py:596 tune_kernel"
						"cognitive complexity max" "110"
						"cyclomatic complexity max" "61"
						"max nesting depth" "5"
						"measured" "2026-11-30, ast-based approximation"
					}
				}
				kernelbuilder = component "Kernel builder" "PythonKernel: wraps a kernel as a callable Python object, using a previously tuned configuration." "kernelbuilder.py"
				searchspace = component "Search space" "Enumerates and indexes valid configurations under restrictions. Provides neighbours and sampling." "searchspace.py" "Hotspot High" {
					properties {
						"hotspot" "Searchspace.__init__ (cyclomatic 53, cognitive 58, 153 lines). File total cyclomatic 403."
						"worst function" "searchspace.py:49 Searchspace.__init__"
						"cognitive complexity max" "58"
						"cyclomatic complexity max" "53"
						"max nesting depth" "4"
						"file total cyclomatic" "403"
						"measured" "2026-11-30, ast-based approximation"
					}
				}
				
				strategies = component "Search strategies" "Pluggable algorithms that choose which configurations to evaluate: brute_force, random_sample, genetic_algorithm, simulated_annealing, pso, bayes_opt, and more. Users can also pass a custom strategy." "strategies/" "Hotspot High" {
					properties {
						"hotspot" "bayes_opt (cognitive 92 and 71), gen_adaptive_tabu_greywolf.run (66), diff_evo, firefly_algorithm (depth 6)."
						"worst function" "strategies/bayes_opt.py:737 __optimize_multi_advanced"
						"cognitive complexity max" "92"
						"cyclomatic complexity max" "41"
						"max nesting depth" "6"
						"functions with cognitive > 15" "14"
						"measured" "2026-11-30, ast-based approximation"
					}
				}
				
				runners = component "Runners" "Execute the configurations a strategy asks for. SequentialRunner uses one process, ParallelRunner distributes over GPUs with Ray, SimulationRunner replays a cache file without a GPU." "runners/" "Hotspot Medium" {
					properties {
						"hotspot" "SimulationRunner.run (cognitive 36, depth 4)."
						"worst function" "runners/simulation.py:72 run"
						"cognitive complexity max" "36"
						"cyclomatic complexity max" "17"
						"max nesting depth" "4"
						"measured" "2026-11-30, ast-based approximation"
					}
				}
				
				core = component "Device interface" "DeviceInterface and KernelSource: instantiate, compile, verify and benchmark a kernel configuration on top of a backend." "core.py" "Hotspot High" {
					properties {
						"hotspot" "_default_verify_function (cognitive 90, depth 4) and DeviceInterface.__init__ (cyclomatic 26)."
						"worst function" "core.py:907 _default_verify_function"
						"cognitive complexity max" "90"
						"cyclomatic complexity max" "38"
						"max nesting depth" "4"
						"file total cyclomatic" "247"
						"measured" "2026-11-30, ast-based approximation"
					}
				}
				
				backends = component "Backends" "Implementations of the low-level device function interface (GPUBackend): PyCUDA, CuPy, cuda-python, PyOpenCL, HIP Python, Julia, and CompilerFunctions for C and Fortran host code." "backends/" "Hotspot Medium" {
					properties {
						"hotspot" "compiler.compile (cyclomatic 27), julia.initialize_backend (25), pycuda.copy_texture_memory_args (depth 6)."
						"worst function" "backends/compiler.py:182 compile"
						"cognitive complexity max" "41"
						"cyclomatic complexity max" "27"
						"max nesting depth" "6"
						"measured" "2026-11-30, ast-based approximation"
					}
				}
				
				observers = component "Observers" "Measure extra quantities during benchmarking: power, energy and clocks (NVML, ROCm SMI, PMT, PowerSensor, Tegra), hardware counters (Nsight Compute), register usage." "observers/"
				
				cachefile = component "Cache and results I/O" "Reads and writes the JSON cache file, the T1 input and T4 output formats, and the per-device tuning results used by integration." "util.py, file_utils.py, integration.py, schema/" "Hotspot High" {
					properties {
						"hotspot" "util.py is the most complex file (cyclomatic 431), incl. parse_restrictions (cognitive 63, depth 6); integration.store_results (35)."
						"worst function" "util.py:1169 parse_restrictions"
						"cognitive complexity max" "63"
						"cyclomatic complexity max" "24"
						"max nesting depth" "6"
						"file total cyclomatic" "util.py 431"
						"measured" "2026-11-30, ast-based approximation"
					}
				}
				
				accuracy = component "Accuracy and verification" "Answer checking and accuracy-vs-performance tuning (Tunable)." "accuracy.py"
				energy = component "Energy tools" "Power-frequency model for energy-efficient clock selection." "energy/"
				hyper = component "Hyperparameter tuning" "Tunes the strategies' own hyperparameters using Kernel Tuner." "hyper.py"
				directives = component "Directive tuning" "Extracts tunable parameters from pragma-annotated code (OpenMP, OpenACC)." "utils/directives.py" "Hotspot High" {
					properties {
						"hotspot" "parse_size and extract_directive_signature: depth 6 in under 55 lines (cognitive 47 and 50)."
						"worst function" "utils/directives.py:575 extract_directive_signature"
						"cognitive complexity max" "50"
						"cyclomatic complexity max" "18"
						"max nesting depth" "6"
						"measured" "2026-11-30, ast-based approximation"
					}
				}
				
				# Relationships inside the library
				interface -> searchspace "Builds"
				interface -> strategies "Selects and starts"
				interface -> runners "Selects and creates"
				interface -> cachefile "Loads and stores results"
				interface -> accuracy "Uses"
				interface -> directives "Uses for directive tuning"
				kernelbuilder -> interface "Calls run_kernel"
				kernelbuilder -> cachefile "Reads tuned configuration"
				
				strategies -> searchspace "Queries valid configurations and neighbours"
				strategies -> runners "Requests evaluation of configurations"
				
				runners -> core "Compiles and benchmarks configurations with"
				runners -> cachefile "Appends measured results to the cache"
				
				core -> backends "Calls device functions of"
				core -> observers "Registers and queries"
				core -> accuracy "Verifies output with"
				
				observers -> backends "Reads device handles and clocks from"
				
				energy -> observers "Uses power and clock observers"
				energy -> interface "Runs tuning with"
				hyper -> interface "Runs tuning with"
			}
			
			cache = container "Cache file" "Persistent record of every configuration evaluated, so that tuning can be resumed and replayed in simulation mode." "JSON file" "File"
			results = container "T1/T4 files and tuning results" "T1 problem description input, T4 results output, and best-configuration files that host code reads at run time." "JSON files" "File"
			
			kt.lib -> kt.cache "Reads and writes"
			kt.lib -> kt.results "Reads and writes"
		}
		
		# External systems
		gpu = softwareSystem "GPU runtime and drivers" "CUDA, ROCm/HIP, OpenCL and oneAPI runtimes, plus the compilers (NVRTC, NVCC, hipcc, gcc) and the accelerator hardware." "External"
		sensors = softwareSystem "Power and counter interfaces" "NVML, ROCm SMI, Nsight Compute, PMT and PowerSensor, used to measure power, energy and hardware counters." "External"
		ray = softwareSystem "Ray" "Distributed execution framework, used by the parallel runner to run on several GPUs or nodes." "External"
		scipy = softwareSystem "Optimization libraries" "SciPy, scikit-optimize, PyATF, pymoo and similar packages wrapped by some search strategies." "External"
		host = softwareSystem "Host application" "Application or library that embeds a tuned kernel and reads the tuning results at build or run time, for example Kernel Launcher." "External"
		tuningdb = softwareSystem "Tuning data consumers" "Tools that analyse tuning results, for example the hyper-tuner and benchmark-suite tooling that read T4 and cache files." "External"
		
		# Context-level relationships
		user -> kt "Writes tuning scripts and runs them" "Python API, CLI"
		kt -> gpu "Compiles and launches kernels on" "PyCUDA, CuPy, cuda-python, PyOpenCL, HIP Python, Julia"
		kt -> sensors "Measures power, energy and counters with"
		kt -> ray "Distributes parallel tuning with"
		kt -> scipy "Delegates some search algorithms to"
		host -> kt "Reads tuned configurations from"
		tuningdb -> kt "Reads results of"
		
		# Container- and component-level relationships to external systems
		kt.lib -> gpu "Compiles and launches kernels on"
		kt.lib -> sensors "Measures with"
		kt.lib -> ray "Distributes with"
		kt.lib -> scipy "Delegates to"
		kt.lib.backends -> gpu "Compiles and launches kernels via"
		kt.lib.observers -> sensors "Reads measurements from"
		kt.lib.runners -> ray "Schedules remote workers on"
		kt.lib.strategies -> scipy "Wraps algorithms from"
		kt.lib.cachefile -> kt.cache "Reads and writes"
		kt.lib.cachefile -> kt.results "Reads and writes"
		host -> kt.results "Reads tuned configurations from"
		tuningdb -> kt.results "Reads"
		tuningdb -> kt.cache "Reads"
	}
	
	views {
		systemContext kt "SystemContext" "Kernel Tuner and the systems around it." {
			include *
			autolayout lr
		}
		
		container kt "Containers" "Kernel Tuner is a single library plus the files it reads and writes." {
			include *
			autolayout lr
		}
		
		component kt.lib "Components" "Main components of the kernel_tuner package. Thick red border: complexity hotspot (cognitive complexity above 50 or file total above 400). Thick orange border: moderate hotspot (cognitive 30-50). Details are in each component's properties." {
			include *
			autolayout tb
		}
		
		dynamic kt.lib "TuneKernel" "What happens during a tune_kernel call with the sequential runner." {
			kt.lib.interface -> kt.lib.cachefile "Load cache file, if any"
			kt.lib.interface -> kt.lib.searchspace "Build search space from tune_params and restrictions"
			kt.lib.interface -> kt.lib.runners "Create SequentialRunner"
			kt.lib.interface -> kt.lib.strategies "Call strategy.tune(searchspace, runner, tuning_options)"
			kt.lib.strategies -> kt.lib.searchspace "Pick the next configuration(s)"
			kt.lib.strategies -> kt.lib.runners "Request evaluation"
			kt.lib.runners -> kt.lib.core "Compile and benchmark the configuration"
			kt.lib.core -> kt.lib.backends "Compile, launch and time the kernel"
			kt.lib.core -> kt.lib.observers "Collect observer measurements"
			kt.lib.runners -> kt.lib.cachefile "Append result to cache (steps 5-10 repeat)"
			kt.lib.strategies -> kt.lib.interface "Return all results"
			autolayout lr
		}
		
		dynamic kt.lib "ParallelTuning" "How the parallel runner spreads evaluations over GPUs." {
			kt.lib.strategies -> kt.lib.runners "Request a batch of configurations"
			kt.lib.runners -> ray "Submit work to one remote actor per GPU"
			kt.lib.runners -> kt.lib.core "Each remote actor evaluates its configurations with its own DeviceInterface"
			kt.lib.core -> kt.lib.backends "Compile, launch and time on that GPU"
			kt.lib.runners -> kt.lib.cachefile "Collect results and update the cache"
			kt.lib.runners -> kt.lib.strategies "Return results for the batch"
			autolayout lr
		}
		
		styles {
			element "Person" {
				shape Person
				background #1f4e79
				color #ffffff
			}
			element "Software System" {
				background #2b6cb0
				color #ffffff
			}
			element "External" {
				background #8a8f98
				color #ffffff
			}
			element "Container" {
				background #3b82c4
				color #ffffff
			}
			element "File" {
				shape Folder
			}
			element "Hotspot High" {
				stroke #c53030
				strokeWidth 8
			}
			element "Hotspot Medium" {
				stroke #dd8a00
				strokeWidth 8
			}
			element "Component" {
				background #7fb3e6
				color #0b2239
			}
		}
	}
}
