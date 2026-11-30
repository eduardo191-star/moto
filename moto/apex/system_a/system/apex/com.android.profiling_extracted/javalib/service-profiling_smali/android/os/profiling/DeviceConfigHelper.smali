.class public abstract Landroid/os/profiling/DeviceConfigHelper;
.super Ljava/lang/Object;
.source "DeviceConfigHelper.java"


# direct methods
.method public static getAllHeapProfileProperties()Landroid/provider/DeviceConfig$Properties;
    .registers 12

    .line 187
    const-string v10, "heap_profile_sampling_interval_bytes_min"

    const-string v11, "heap_profile_sampling_interval_bytes_max"

    const-string v0, "killswitch_heap_profile"

    const-string v1, "heap_profile_track_java_allocations_default"

    const-string v2, "heap_profile_flush_timeout_ms_default"

    const-string v3, "heap_profile_duration_ms_default"

    const-string v4, "heap_profile_duration_ms_min"

    const-string v5, "heap_profile_duration_ms_max"

    const-string v6, "heap_profile_size_kb_default"

    const-string v7, "heap_profile_size_kb_min"

    const-string v8, "heap_profile_size_kb_max"

    const-string v9, "heap_profile_sampling_interval_bytes_default"

    filled-new-array/range {v0 .. v11}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "profiling"

    invoke-static {v1, v0}, Landroid/provider/DeviceConfig;->getProperties(Ljava/lang/String;[Ljava/lang/String;)Landroid/provider/DeviceConfig$Properties;

    move-result-object v0

    return-object v0
.end method

.method public static getAllJavaHeapDumpProperties()Landroid/provider/DeviceConfig$Properties;
    .registers 6

    .line 176
    const-string v4, "java_heap_dump_size_kb_min"

    const-string v5, "java_heap_dump_size_kb_max"

    const-string v0, "killswitch_java_heap_dump"

    const-string v1, "java_heap_dump_duration_ms_default"

    const-string v2, "java_heap_dump_data_source_stop_timeout_ms_default"

    const-string v3, "java_heap_dump_size_kb_default"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "profiling"

    invoke-static {v1, v0}, Landroid/provider/DeviceConfig;->getProperties(Ljava/lang/String;[Ljava/lang/String;)Landroid/provider/DeviceConfig$Properties;

    move-result-object v0

    return-object v0
.end method

.method public static getAllRateLimiterProperties()Landroid/provider/DeviceConfig$Properties;
    .registers 11

    .line 232
    const-string v9, "cost_system_trace"

    const-string v10, "persist_to_disk_frequency_ms"

    const-string v0, "max_cost_process_1_hour"

    const-string v1, "max_cost_system_1_hour"

    const-string v2, "max_cost_process_24_hour"

    const-string v3, "max_cost_system_24_hour"

    const-string v4, "max_cost_process_7_day"

    const-string v5, "max_cost_system_7_day"

    const-string v6, "cost_java_heap_dump"

    const-string v7, "cost_heap_profile"

    const-string v8, "cost_stack_sampling"

    filled-new-array/range {v0 .. v10}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "profiling"

    invoke-static {v1, v0}, Landroid/provider/DeviceConfig;->getProperties(Ljava/lang/String;[Ljava/lang/String;)Landroid/provider/DeviceConfig$Properties;

    move-result-object v0

    return-object v0
.end method

.method public static getAllStackSamplingProperties()Landroid/provider/DeviceConfig$Properties;
    .registers 11

    .line 204
    const-string v9, "stack_sampling_frequency_min"

    const-string v10, "stack_sampling_frequency_max"

    const-string v0, "killswitch_stack_sampling"

    const-string v1, "stack_sampling_flush_timeout_ms_default"

    const-string v2, "stack_sampling_duration_ms_default"

    const-string v3, "stack_sampling_duration_ms_min"

    const-string v4, "stack_sampling_duration_ms_max"

    const-string v5, "stack_sampling_size_kb_default"

    const-string v6, "stack_sampling_size_kb_min"

    const-string v7, "stack_sampling_size_kb_max"

    const-string v8, "stack_sampling_frequency_default"

    filled-new-array/range {v0 .. v10}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "profiling"

    invoke-static {v1, v0}, Landroid/provider/DeviceConfig;->getProperties(Ljava/lang/String;[Ljava/lang/String;)Landroid/provider/DeviceConfig$Properties;

    move-result-object v0

    return-object v0
.end method

.method public static getAllSystemTraceProperties()Landroid/provider/DeviceConfig$Properties;
    .registers 7

    .line 220
    const-string v5, "system_trace_size_kb_min"

    const-string v6, "system_trace_size_kb_max"

    const-string v0, "killswitch_system_trace"

    const-string v1, "system_trace_duration_ms_default"

    const-string v2, "system_trace_duration_ms_min"

    const-string v3, "system_trace_duration_ms_max"

    const-string v4, "system_trace_size_kb_default"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "profiling"

    invoke-static {v1, v0}, Landroid/provider/DeviceConfig;->getProperties(Ljava/lang/String;[Ljava/lang/String;)Landroid/provider/DeviceConfig$Properties;

    move-result-object v0

    return-object v0
.end method

.method public static getInt(Ljava/lang/String;I)I
    .registers 3

    .line 155
    const-string v0, "profiling"

    invoke-static {v0, p0, p1}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static getTestBoolean(Ljava/lang/String;Z)Z
    .registers 3

    .line 171
    const-string v0, "profiling_testing"

    invoke-static {v0, p0, p1}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method
