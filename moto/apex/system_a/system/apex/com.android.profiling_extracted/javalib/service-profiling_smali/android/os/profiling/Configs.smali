.class public abstract Landroid/os/profiling/Configs;
.super Ljava/lang/Object;
.source "Configs.java"


# static fields
.field private static sHeapProfileConfigsInitialized:Z = false

.field private static sHeapProfileDurationMsDefault:I = 0x0

.field private static sHeapProfileDurationMsMax:I = 0x0

.field private static sHeapProfileDurationMsMin:I = 0x0

.field private static sHeapProfileFlushTimeoutMsDefault:I = 0x0

.field private static sHeapProfileSamplingIntervalBytesDefault:J = 0x0L

.field private static sHeapProfileSamplingIntervalBytesMax:J = 0x0L

.field private static sHeapProfileSamplingIntervalBytesMin:J = 0x0L

.field private static sHeapProfileSizeKbDefault:I = 0x0

.field private static sHeapProfileSizeKbMax:I = 0x0

.field private static sHeapProfileSizeKbMin:I = 0x0

.field private static sHeapProfileTrackJavaAllocationsDefault:Z = false

.field private static sJavaHeapDumpConfigsInitialized:Z = false

.field private static sJavaHeapDumpDataSourceStopTimeoutMsDefault:I = 0x0

.field private static sJavaHeapDumpDurationMsDefault:I = 0x0

.field private static sJavaHeapDumpSizeKbDefault:I = 0x0

.field private static sJavaHeapDumpSizeKbMax:I = 0x0

.field private static sJavaHeapDumpSizeKbMin:I = 0x0

.field private static sKillswitchHeapProfile:Z = false

.field private static sKillswitchJavaHeapDump:Z = false

.field private static sKillswitchStackSampling:Z = false

.field private static sKillswitchSystemTrace:Z = false

.field private static sStackSamplingConfigsInitialized:Z = false

.field private static sStackSamplingDurationMsDefault:I = 0x0

.field private static sStackSamplingDurationMsMax:I = 0x0

.field private static sStackSamplingDurationMsMin:I = 0x0

.field private static sStackSamplingFlushTimeoutMsDefault:I = 0x0

.field private static sStackSamplingSamplingFrequencyDefault:I = 0x0

.field private static sStackSamplingSamplingFrequencyMax:I = 0x0

.field private static sStackSamplingSamplingFrequencyMin:I = 0x0

.field private static sStackSamplingSizeKbDefault:I = 0x0

.field private static sStackSamplingSizeKbMax:I = 0x0

.field private static sStackSamplingSizeKbMin:I = 0x0

.field private static sSystemTraceConfigsInitialized:Z = false

.field private static sSystemTraceDurationMsDefault:I

.field private static sSystemTraceDurationMsMax:I

.field private static sSystemTraceDurationMsMin:I

.field private static sSystemTraceSizeKbDefault:I

.field private static sSystemTraceSizeKbMax:I

.field private static sSystemTraceSizeKbMin:I


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method private static confirmEmptyOrThrow(Landroid/os/Bundle;)V
    .registers 2

    if-eqz p0, :cond_11

    .line 613
    invoke-virtual {p0}, Landroid/os/Bundle;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_9

    goto :goto_11

    .line 614
    :cond_9
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Bundle contains invalid or unsupported parameters"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_11
    :goto_11
    return-void
.end method

.method public static generateConfigForRequest(ILandroid/os/Bundle;Ljava/lang/String;)[B
    .registers 14

    if-nez p1, :cond_4

    const/4 p1, 0x0

    goto :goto_a

    .line 324
    :cond_4
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0, p1}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    move-object p1, v0

    :goto_a
    const/4 v0, 0x1

    .line 326
    const-string v9, "KEY_SIZE_KB"

    if-eq p0, v0, :cond_dd

    const/4 v0, 0x2

    const-string v10, "KEY_DURATION_MS"

    if-eq p0, v0, :cond_97

    const/4 v1, 0x3

    if-eq p0, v1, :cond_5b

    const/4 v1, 0x4

    if-ne p0, v1, :cond_53

    .line 418
    invoke-static {}, Landroid/os/profiling/Configs;->initializeSystemTraceConfigsIfNecessary()V

    .line 420
    sget-boolean p0, Landroid/os/profiling/Configs;->sKillswitchSystemTrace:Z

    if-nez p0, :cond_4b

    .line 424
    sget p0, Landroid/os/profiling/Configs;->sSystemTraceDurationMsDefault:I

    sget v1, Landroid/os/profiling/Configs;->sSystemTraceDurationMsMin:I

    sget v2, Landroid/os/profiling/Configs;->sSystemTraceDurationMsMax:I

    invoke-static {v10, p0, v1, v2, p1}, Landroid/os/profiling/Configs;->getAndRemoveWithinBounds(Ljava/lang/String;IIILandroid/os/Bundle;)I

    move-result p0

    .line 430
    sget v1, Landroid/os/profiling/Configs;->sSystemTraceSizeKbDefault:I

    sget v2, Landroid/os/profiling/Configs;->sSystemTraceSizeKbMin:I

    sget v3, Landroid/os/profiling/Configs;->sSystemTraceSizeKbMax:I

    invoke-static {v9, v1, v2, v3, p1}, Landroid/os/profiling/Configs;->getAndRemoveWithinBounds(Ljava/lang/String;IIILandroid/os/Bundle;)I

    move-result v1

    invoke-static {v1}, Landroid/os/profiling/Configs;->roundUpForBufferSize(I)I

    move-result v1

    .line 436
    const-string v2, "KEY_BUFFER_FILL_POLICY"

    .line 437
    invoke-static {v2, v0, p1}, Landroid/os/profiling/Configs;->getAndRemove(Ljava/lang/String;ILandroid/os/Bundle;)I

    move-result v0

    invoke-static {v0}, Landroid/os/profiling/Configs;->getBufferFillPolicy(I)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;

    move-result-object v0

    .line 440
    invoke-static {p1}, Landroid/os/profiling/Configs;->confirmEmptyOrThrow(Landroid/os/Bundle;)V

    .line 442
    invoke-static {p2, v1, p0, v0}, Landroid/os/profiling/Configs;->generateSystemTraceConfig(Ljava/lang/String;IILperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;)[B

    move-result-object p0

    return-object p0

    .line 421
    :cond_4b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "System trace is disabled"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 447
    :cond_53
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid profiling type"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 386
    :cond_5b
    invoke-static {}, Landroid/os/profiling/Configs;->initializeStackSamplingConfigsIfNecessary()V

    .line 388
    sget-boolean p0, Landroid/os/profiling/Configs;->sKillswitchStackSampling:Z

    if-nez p0, :cond_8f

    .line 392
    sget p0, Landroid/os/profiling/Configs;->sStackSamplingSamplingFrequencyDefault:I

    sget v0, Landroid/os/profiling/Configs;->sStackSamplingSamplingFrequencyMin:I

    sget v1, Landroid/os/profiling/Configs;->sStackSamplingSamplingFrequencyMax:I

    const-string v2, "KEY_FREQUENCY_HZ"

    invoke-static {v2, p0, v0, v1, p1}, Landroid/os/profiling/Configs;->getAndRemoveWithinBounds(Ljava/lang/String;IIILandroid/os/Bundle;)I

    move-result p0

    int-to-long v0, p0

    .line 397
    sget p0, Landroid/os/profiling/Configs;->sStackSamplingDurationMsDefault:I

    sget v2, Landroid/os/profiling/Configs;->sStackSamplingDurationMsMin:I

    sget v3, Landroid/os/profiling/Configs;->sStackSamplingDurationMsMax:I

    invoke-static {v10, p0, v2, v3, p1}, Landroid/os/profiling/Configs;->getAndRemoveWithinBounds(Ljava/lang/String;IIILandroid/os/Bundle;)I

    move-result p0

    .line 403
    sget v2, Landroid/os/profiling/Configs;->sStackSamplingSizeKbDefault:I

    sget v3, Landroid/os/profiling/Configs;->sStackSamplingSizeKbMin:I

    sget v4, Landroid/os/profiling/Configs;->sStackSamplingSizeKbMax:I

    invoke-static {v9, v2, v3, v4, p1}, Landroid/os/profiling/Configs;->getAndRemoveWithinBounds(Ljava/lang/String;IIILandroid/os/Bundle;)I

    move-result v2

    invoke-static {v2}, Landroid/os/profiling/Configs;->roundUpForBufferSize(I)I

    move-result v2

    .line 410
    invoke-static {p1}, Landroid/os/profiling/Configs;->confirmEmptyOrThrow(Landroid/os/Bundle;)V

    .line 412
    invoke-static {p2, v2, p0, v0, v1}, Landroid/os/profiling/Configs;->generateStackSamplingConfig(Ljava/lang/String;IIJ)[B

    move-result-object p0

    return-object p0

    .line 389
    :cond_8f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Stack sampling is disabled"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 350
    :cond_97
    invoke-static {}, Landroid/os/profiling/Configs;->initializeHeapProfileConfigsIfNecessary()V

    .line 352
    sget-boolean p0, Landroid/os/profiling/Configs;->sKillswitchHeapProfile:Z

    if-nez p0, :cond_d5

    .line 356
    const-string p0, "KEY_TRACK_JAVA_ALLOCATIONS"

    sget-boolean v0, Landroid/os/profiling/Configs;->sHeapProfileTrackJavaAllocationsDefault:Z

    invoke-static {p0, v0, p1}, Landroid/os/profiling/Configs;->getAndRemove(Ljava/lang/String;ZLandroid/os/Bundle;)Z

    move-result p0

    .line 359
    sget-wide v2, Landroid/os/profiling/Configs;->sHeapProfileSamplingIntervalBytesDefault:J

    sget-wide v4, Landroid/os/profiling/Configs;->sHeapProfileSamplingIntervalBytesMin:J

    sget-wide v6, Landroid/os/profiling/Configs;->sHeapProfileSamplingIntervalBytesMax:J

    const-string v1, "KEY_SAMPLING_INTERVAL_BYTES"

    move-object v8, p1

    invoke-static/range {v1 .. v8}, Landroid/os/profiling/Configs;->getAndRemoveWithinBounds(Ljava/lang/String;JJJLandroid/os/Bundle;)J

    move-result-wide v4

    .line 365
    sget v0, Landroid/os/profiling/Configs;->sHeapProfileDurationMsDefault:I

    sget v1, Landroid/os/profiling/Configs;->sHeapProfileDurationMsMin:I

    sget v2, Landroid/os/profiling/Configs;->sHeapProfileDurationMsMax:I

    invoke-static {v10, v0, v1, v2, p1}, Landroid/os/profiling/Configs;->getAndRemoveWithinBounds(Ljava/lang/String;IIILandroid/os/Bundle;)I

    move-result v3

    .line 371
    sget v0, Landroid/os/profiling/Configs;->sHeapProfileSizeKbDefault:I

    sget v1, Landroid/os/profiling/Configs;->sHeapProfileSizeKbMin:I

    sget v2, Landroid/os/profiling/Configs;->sHeapProfileSizeKbMax:I

    invoke-static {v9, v0, v1, v2, p1}, Landroid/os/profiling/Configs;->getAndRemoveWithinBounds(Ljava/lang/String;IIILandroid/os/Bundle;)I

    move-result v0

    invoke-static {v0}, Landroid/os/profiling/Configs;->roundUpForBufferSize(I)I

    move-result v2

    .line 378
    invoke-static {p1}, Landroid/os/profiling/Configs;->confirmEmptyOrThrow(Landroid/os/Bundle;)V

    move-object v1, p2

    move v6, p0

    .line 380
    invoke-static/range {v1 .. v6}, Landroid/os/profiling/Configs;->generateHeapProfileConfig(Ljava/lang/String;IIJZ)[B

    move-result-object p0

    return-object p0

    .line 353
    :cond_d5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Heap profile is disabled"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 330
    :cond_dd
    invoke-static {}, Landroid/os/profiling/Configs;->initializeJavaHeapDumpConfigsIfNecessary()V

    .line 332
    sget-boolean p0, Landroid/os/profiling/Configs;->sKillswitchJavaHeapDump:Z

    if-nez p0, :cond_fa

    .line 336
    sget p0, Landroid/os/profiling/Configs;->sJavaHeapDumpSizeKbDefault:I

    sget v0, Landroid/os/profiling/Configs;->sJavaHeapDumpSizeKbMin:I

    sget v1, Landroid/os/profiling/Configs;->sJavaHeapDumpSizeKbMax:I

    invoke-static {v9, p0, v0, v1, p1}, Landroid/os/profiling/Configs;->getAndRemoveWithinBounds(Ljava/lang/String;IIILandroid/os/Bundle;)I

    move-result p0

    invoke-static {p0}, Landroid/os/profiling/Configs;->roundUpForBufferSize(I)I

    move-result p0

    .line 343
    invoke-static {p1}, Landroid/os/profiling/Configs;->confirmEmptyOrThrow(Landroid/os/Bundle;)V

    .line 345
    invoke-static {p2, p0}, Landroid/os/profiling/Configs;->generateJavaHeapDumpConfig(Ljava/lang/String;I)[B

    move-result-object p0

    return-object p0

    .line 333
    :cond_fa
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Java heap dump is disabled"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static generateHeapProfileConfig(Ljava/lang/String;IIJZ)[B
    .registers 9

    .line 652
    invoke-static {}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->newBuilder()Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;

    move-result-object v0

    .line 655
    invoke-static {}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;->newBuilder()Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$Builder;

    move-result-object v1

    .line 656
    invoke-virtual {v1, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$Builder;->setSizeKb(I)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$Builder;

    move-result-object p1

    sget-object v1, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;->DISCARD:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;

    .line 657
    invoke-virtual {p1, v1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$Builder;->setFillPolicy(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$Builder;

    move-result-object p1

    .line 658
    invoke-virtual {p1}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;

    .line 659
    invoke-virtual {v0, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;->addBuffers(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;

    .line 662
    invoke-static {}, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->newBuilder()Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig$Builder;

    move-result-object p1

    const-wide/32 v1, 0x800000

    .line 663
    invoke-virtual {p1, v1, v2}, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig$Builder;->setShmemSizeBytes(J)Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig$Builder;

    move-result-object p1

    .line 664
    invoke-virtual {p1, p3, p4}, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig$Builder;->setSamplingIntervalBytes(J)Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig$Builder;

    move-result-object p1

    .line 665
    invoke-virtual {p1, p0}, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig$Builder;->addProcessCmdline(Ljava/lang/String;)Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig$Builder;

    move-result-object p0

    if-eqz p5, :cond_35

    .line 667
    const-string p1, "com.android.art"

    invoke-virtual {p0, p1}, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig$Builder;->addHeaps(Ljava/lang/String;)Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig$Builder;

    .line 669
    :cond_35
    invoke-static {}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->newBuilder()Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;

    move-result-object p1

    const-string p3, "android.heapprofd"

    .line 670
    invoke-virtual {p1, p3}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;->setName(Ljava/lang/String;)Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;

    move-result-object p1

    .line 671
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;

    invoke-virtual {p1, p0}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;->setHeapprofdConfig(Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;)Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;

    move-result-object p0

    .line 672
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;

    .line 673
    invoke-static {}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;->newBuilder()Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource$Builder;

    move-result-object p1

    .line 674
    invoke-virtual {p1, p0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource$Builder;->setConfig(Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource$Builder;

    move-result-object p0

    .line 675
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;

    .line 676
    invoke-virtual {v0, p0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;->addDataSources(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;

    .line 679
    invoke-virtual {v0, p2}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;->setDurationMs(I)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;

    .line 680
    sget p0, Landroid/os/profiling/Configs;->sHeapProfileFlushTimeoutMsDefault:I

    invoke-virtual {v0, p0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;->setFlushTimeoutMs(I)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;

    .line 682
    invoke-virtual {v0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;

    invoke-virtual {p0}, Lcom/google/protobuf/AbstractMessageLite;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static generateJavaHeapDumpConfig(Ljava/lang/String;I)[B
    .registers 4

    .line 620
    invoke-static {}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->newBuilder()Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;

    move-result-object v0

    .line 623
    invoke-static {}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;->newBuilder()Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$Builder;

    move-result-object v1

    .line 624
    invoke-virtual {v1, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$Builder;->setSizeKb(I)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$Builder;

    move-result-object p1

    sget-object v1, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;->DISCARD:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;

    .line 625
    invoke-virtual {p1, v1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$Builder;->setFillPolicy(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$Builder;

    move-result-object p1

    .line 626
    invoke-virtual {p1}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;

    .line 627
    invoke-virtual {v0, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;->addBuffers(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;

    .line 630
    invoke-static {}, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;->newBuilder()Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$Builder;

    move-result-object p1

    .line 631
    invoke-virtual {p1, p0}, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$Builder;->addProcessCmdline(Ljava/lang/String;)Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$Builder;

    move-result-object p0

    const/4 p1, 0x1

    .line 632
    invoke-virtual {p0, p1}, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$Builder;->setDumpSmaps(Z)Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$Builder;

    move-result-object p0

    .line 633
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;

    .line 634
    invoke-static {}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->newBuilder()Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;

    move-result-object p1

    const-string v1, "android.java_hprof"

    .line 635
    invoke-virtual {p1, v1}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;->setName(Ljava/lang/String;)Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;

    move-result-object p1

    .line 636
    invoke-virtual {p1, p0}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;->setJavaHprofConfig(Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;)Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;

    move-result-object p0

    .line 637
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;

    .line 638
    invoke-static {}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;->newBuilder()Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource$Builder;

    move-result-object p1

    .line 639
    invoke-virtual {p1, p0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource$Builder;->setConfig(Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource$Builder;

    move-result-object p0

    .line 640
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;

    .line 641
    invoke-virtual {v0, p0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;->addDataSources(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;

    .line 644
    sget p0, Landroid/os/profiling/Configs;->sJavaHeapDumpDurationMsDefault:I

    invoke-virtual {v0, p0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;->setDurationMs(I)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;

    .line 645
    sget p0, Landroid/os/profiling/Configs;->sJavaHeapDumpDataSourceStopTimeoutMsDefault:I

    invoke-virtual {v0, p0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;->setDataSourceStopTimeoutMs(I)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;

    .line 647
    invoke-virtual {v0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;

    invoke-virtual {p0}, Lcom/google/protobuf/AbstractMessageLite;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static generateStackSamplingConfig(Ljava/lang/String;IIJ)[B
    .registers 7

    .line 687
    invoke-static {}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->newBuilder()Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;

    move-result-object v0

    .line 690
    invoke-static {}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;->newBuilder()Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$Builder;

    move-result-object v1

    .line 691
    invoke-virtual {v1, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$Builder;->setSizeKb(I)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$Builder;

    move-result-object p1

    sget-object v1, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;->DISCARD:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;

    .line 692
    invoke-virtual {p1, v1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$Builder;->setFillPolicy(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$Builder;

    move-result-object p1

    .line 693
    invoke-virtual {p1}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;

    .line 694
    invoke-virtual {v0, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;->addBuffers(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;

    .line 697
    invoke-static {}, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;->newBuilder()Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase$Builder;

    move-result-object p1

    sget-object v1, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Counter;->SW_CPU_CLOCK:Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Counter;

    .line 698
    invoke-virtual {p1, v1}, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase$Builder;->setCounter(Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Counter;)Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase$Builder;

    move-result-object p1

    .line 699
    invoke-virtual {p1, p3, p4}, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase$Builder;->setFrequency(J)Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase$Builder;

    move-result-object p1

    sget-object p3, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;->PERF_CLOCK_MONOTONIC:Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;

    .line 700
    invoke-virtual {p1, p3}, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase$Builder;->setTimestampClock(Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;)Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase$Builder;

    move-result-object p1

    .line 701
    invoke-virtual {p1}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;

    .line 702
    invoke-static {}, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;->newBuilder()Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope$Builder;

    move-result-object p3

    .line 703
    invoke-virtual {p3, p0}, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope$Builder;->addTargetCmdline(Ljava/lang/String;)Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope$Builder;

    move-result-object p0

    .line 704
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;

    .line 706
    invoke-static {}, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;->newBuilder()Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling$Builder;

    move-result-object p3

    .line 707
    invoke-virtual {p3, p0}, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling$Builder;->setScope(Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;)Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling$Builder;

    move-result-object p0

    .line 708
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;

    .line 709
    invoke-static {}, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;->newBuilder()Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Builder;

    move-result-object p3

    .line 710
    invoke-virtual {p3, p1}, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Builder;->setTimebase(Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;)Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Builder;

    move-result-object p1

    .line 711
    invoke-virtual {p1, p0}, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Builder;->setCallstackSampling(Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;)Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Builder;

    move-result-object p0

    .line 712
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;

    .line 713
    invoke-static {}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->newBuilder()Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;

    move-result-object p1

    const-string p3, "linux.perf"

    .line 714
    invoke-virtual {p1, p3}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;->setName(Ljava/lang/String;)Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;

    move-result-object p1

    .line 715
    invoke-virtual {p1, p0}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;->setPerfEventConfig(Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;)Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;

    move-result-object p0

    .line 716
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;

    .line 717
    invoke-static {}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;->newBuilder()Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource$Builder;

    move-result-object p1

    .line 718
    invoke-virtual {p1, p0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource$Builder;->setConfig(Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource$Builder;

    move-result-object p0

    .line 719
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;

    .line 720
    invoke-virtual {v0, p0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;->addDataSources(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;

    .line 723
    invoke-virtual {v0, p2}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;->setDurationMs(I)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;

    .line 724
    sget p0, Landroid/os/profiling/Configs;->sStackSamplingFlushTimeoutMsDefault:I

    invoke-virtual {v0, p0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;->setFlushTimeoutMs(I)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;

    .line 726
    invoke-virtual {v0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;

    invoke-virtual {p0}, Lcom/google/protobuf/AbstractMessageLite;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static generateSystemTraceConfig(Ljava/lang/String;IILperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;)[B
    .registers 8

    .line 731
    invoke-static {}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->newBuilder()Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;

    move-result-object v0

    .line 735
    invoke-static {}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;->newBuilder()Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$Builder;

    move-result-object v1

    const/16 v2, 0x1000

    .line 736
    invoke-virtual {v1, v2}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$Builder;->setSizeKb(I)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$Builder;

    move-result-object v1

    sget-object v2, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;->DISCARD:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;

    .line 737
    invoke-virtual {v1, v2}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$Builder;->setFillPolicy(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$Builder;

    move-result-object v1

    .line 738
    invoke-virtual {v1}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object v1

    check-cast v1, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;

    .line 739
    invoke-virtual {v0, v1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;->addBuffers(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;

    .line 740
    invoke-static {}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;->newBuilder()Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$Builder;

    move-result-object v1

    .line 741
    invoke-virtual {v1, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$Builder;->setSizeKb(I)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$Builder;

    move-result-object p1

    .line 742
    invoke-virtual {p1, p3}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$Builder;->setFillPolicy(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$Builder;

    move-result-object p1

    .line 743
    invoke-virtual {p1}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;

    .line 744
    invoke-virtual {v0, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;->addBuffers(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;

    .line 749
    invoke-static {}, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;->newBuilder()Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Builder;

    move-result-object p1

    const/4 p3, 0x1

    .line 750
    invoke-virtual {p1, p3}, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Builder;->setScanAllProcessesOnStart(Z)Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Builder;

    move-result-object p1

    .line 751
    invoke-virtual {p1}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;

    .line 752
    invoke-static {}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->newBuilder()Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;

    move-result-object v1

    const-string v2, "linux.process_stats"

    .line 753
    invoke-virtual {v1, v2}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;->setName(Ljava/lang/String;)Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;

    move-result-object v1

    const/4 v2, 0x0

    .line 754
    invoke-virtual {v1, v2}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;->setTargetBuffer(I)Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;

    move-result-object v1

    .line 755
    invoke-virtual {v1, p1}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;->setProcessStatsConfig(Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;)Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;

    move-result-object p1

    .line 756
    invoke-virtual {p1}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;

    .line 757
    invoke-static {}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;->newBuilder()Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource$Builder;

    move-result-object v1

    .line 758
    invoke-virtual {v1, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource$Builder;->setConfig(Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource$Builder;

    move-result-object p1

    .line 759
    invoke-virtual {p1}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;

    .line 760
    invoke-virtual {v0, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;->addDataSources(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;

    .line 763
    invoke-static {}, Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;->newBuilder()Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig$Builder;

    move-result-object p1

    .line 764
    invoke-virtual {p1, p0}, Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig$Builder;->addPackageNameFilter(Ljava/lang/String;)Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig$Builder;

    move-result-object p1

    .line 765
    invoke-virtual {p1}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;

    .line 766
    invoke-static {}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->newBuilder()Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;

    move-result-object v1

    const-string v3, "android.packages_list"

    .line 767
    invoke-virtual {v1, v3}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;->setName(Ljava/lang/String;)Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;

    move-result-object v1

    .line 768
    invoke-virtual {v1, v2}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;->setTargetBuffer(I)Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;

    move-result-object v1

    .line 769
    invoke-virtual {v1, p1}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;->setPackagesListConfig(Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;)Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;

    move-result-object p1

    .line 770
    invoke-virtual {p1}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;

    .line 771
    invoke-static {}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;->newBuilder()Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource$Builder;

    move-result-object v1

    .line 772
    invoke-virtual {v1, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource$Builder;->setConfig(Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource$Builder;

    move-result-object p1

    .line 773
    invoke-virtual {p1}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;

    .line 774
    invoke-virtual {v0, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;->addDataSources(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;

    .line 778
    invoke-static {}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig;->newBuilder()Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig$Builder;

    move-result-object p1

    .line 779
    invoke-virtual {p1, p3}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig$Builder;->setEnabled(Z)Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig$Builder;

    move-result-object p1

    .line 780
    invoke-virtual {p1}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig;

    .line 781
    invoke-static {}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->newBuilder()Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;

    move-result-object v1

    .line 782
    invoke-virtual {v1, p3}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;->setThrottleRssStat(Z)Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;

    move-result-object v1

    .line 783
    invoke-virtual {v1, p3}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;->setDisableGenericEvents(Z)Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;

    move-result-object v1

    .line 784
    invoke-virtual {v1, p1}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;->setCompactSched(Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig;)Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;

    move-result-object p1

    const-string v1, "gpu_mem/gpu_mem_total"

    .line 786
    invoke-virtual {p1, v1}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;->addFtraceEvents(Ljava/lang/String;)Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;

    move-result-object p1

    const-string v1, "power/suspend_resume"

    .line 791
    invoke-virtual {p1, v1}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;->addFtraceEvents(Ljava/lang/String;)Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;

    move-result-object p1

    const-string v1, "sched/sched_process_free"

    .line 792
    invoke-virtual {p1, v1}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;->addFtraceEvents(Ljava/lang/String;)Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;

    move-result-object p1

    const-string v1, "sched/sched_switch"

    .line 793
    invoke-virtual {p1, v1}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;->addFtraceEvents(Ljava/lang/String;)Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;

    move-result-object p1

    const-string v1, "task/task_newtask"

    .line 794
    invoke-virtual {p1, v1}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;->addFtraceEvents(Ljava/lang/String;)Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;

    move-result-object p1

    const-string v1, "task/task_rename"

    .line 795
    invoke-virtual {p1, v1}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;->addFtraceEvents(Ljava/lang/String;)Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;

    move-result-object p1

    const-string v1, "sched/sched_waking"

    .line 797
    invoke-virtual {p1, v1}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;->addFtraceEvents(Ljava/lang/String;)Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;

    move-result-object p1

    const-string v1, "sched/sched_wakeup_new"

    .line 798
    invoke-virtual {p1, v1}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;->addFtraceEvents(Ljava/lang/String;)Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;

    move-result-object p1

    const-string v1, "vmscan/mm_vmscan_direct_reclaim_begin"

    .line 800
    invoke-virtual {p1, v1}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;->addFtraceEvents(Ljava/lang/String;)Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;

    move-result-object p1

    const-string v1, "vmscan/mm_vmscan_direct_reclaim_end"

    .line 801
    invoke-virtual {p1, v1}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;->addFtraceEvents(Ljava/lang/String;)Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;

    move-result-object p1

    const-string v1, "am"

    .line 803
    invoke-virtual {p1, v1}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;->addAtraceCategories(Ljava/lang/String;)Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;

    move-result-object p1

    const-string v1, "dalvik"

    .line 805
    invoke-virtual {p1, v1}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;->addAtraceCategories(Ljava/lang/String;)Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;

    move-result-object p1

    const-string v1, "bionic"

    .line 807
    invoke-virtual {p1, v1}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;->addAtraceCategories(Ljava/lang/String;)Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;

    move-result-object p1

    const-string v1, "binder_driver"

    .line 809
    invoke-virtual {p1, v1}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;->addAtraceCategories(Ljava/lang/String;)Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;

    move-result-object p1

    const-string v1, "view"

    .line 811
    invoke-virtual {p1, v1}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;->addAtraceCategories(Ljava/lang/String;)Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;

    move-result-object p1

    const-string v1, "input"

    .line 813
    invoke-virtual {p1, v1}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;->addAtraceCategories(Ljava/lang/String;)Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;

    move-result-object p1

    const-string v1, "gfx"

    .line 815
    invoke-virtual {p1, v1}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;->addAtraceCategories(Ljava/lang/String;)Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;

    move-result-object p1

    .line 817
    invoke-virtual {p1, p0}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;->addAtraceApps(Ljava/lang/String;)Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;

    move-result-object p0

    .line 818
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;

    .line 819
    invoke-static {}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->newBuilder()Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;

    move-result-object p1

    const-string v1, "linux.ftrace"

    .line 820
    invoke-virtual {p1, v1}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;->setName(Ljava/lang/String;)Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;

    move-result-object p1

    .line 821
    invoke-virtual {p1, p3}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;->setTargetBuffer(I)Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;

    move-result-object p1

    .line 822
    invoke-virtual {p1, p0}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;->setFtraceConfig(Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;)Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;

    move-result-object p0

    .line 823
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;

    .line 824
    invoke-static {}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;->newBuilder()Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource$Builder;

    move-result-object p1

    .line 825
    invoke-virtual {p1, p0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource$Builder;->setConfig(Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource$Builder;

    move-result-object p0

    .line 826
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;

    .line 827
    invoke-virtual {v0, p0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;->addDataSources(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;

    .line 830
    invoke-static {}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->newBuilder()Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;

    move-result-object p0

    const-string p1, "android.surfaceflinger.frametimeline"

    .line 831
    invoke-virtual {p0, p1}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;->setName(Ljava/lang/String;)Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;

    move-result-object p0

    .line 832
    invoke-virtual {p0, p3}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;->setTargetBuffer(I)Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;

    move-result-object p0

    .line 833
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;

    .line 834
    invoke-static {}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;->newBuilder()Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource$Builder;

    move-result-object p1

    .line 835
    invoke-virtual {p1, p0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource$Builder;->setConfig(Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource$Builder;

    move-result-object p0

    .line 836
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;

    .line 837
    invoke-virtual {v0, p0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;->addDataSources(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;

    .line 841
    invoke-static {}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;->newBuilder()Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig$Builder;

    move-result-object p0

    const/16 p1, 0x2710

    .line 842
    invoke-virtual {p0, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig$Builder;->setClearPeriodMs(I)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig$Builder;

    move-result-object p0

    .line 843
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;

    .line 844
    invoke-virtual {v0, p0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;->setIncrementalStateConfig(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;

    .line 847
    invoke-virtual {v0, p2}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;->setDurationMs(I)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;

    .line 849
    invoke-virtual {v0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;

    invoke-virtual {p0}, Lcom/google/protobuf/AbstractMessageLite;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static getAndRemove(Ljava/lang/String;ILandroid/os/Bundle;)I
    .registers 4

    if-nez p2, :cond_3

    return p1

    .line 562
    :cond_3
    invoke-virtual {p2, p0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 563
    invoke-virtual {p2, p0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    .line 564
    invoke-virtual {p2, p0}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    :cond_10
    return p1
.end method

.method private static getAndRemove(Ljava/lang/String;ZLandroid/os/Bundle;)Z
    .registers 4

    if-nez p2, :cond_3

    return p1

    .line 550
    :cond_3
    invoke-virtual {p2, p0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 551
    invoke-virtual {p2, p0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    .line 552
    invoke-virtual {p2, p0}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    :cond_10
    return p1
.end method

.method private static getAndRemoveWithinBounds(Ljava/lang/String;IIILandroid/os/Bundle;)I
    .registers 6

    if-nez p4, :cond_3

    return p1

    .line 575
    :cond_3
    invoke-virtual {p4, p0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 576
    invoke-virtual {p4, p0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    .line 577
    invoke-virtual {p4, p0}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    if-ge p1, p2, :cond_13

    goto :goto_18

    :cond_13
    if-le p1, p3, :cond_17

    move p2, p3

    goto :goto_18

    :cond_17
    move p2, p1

    :goto_18
    return p2

    :cond_19
    return p1
.end method

.method private static getAndRemoveWithinBounds(Ljava/lang/String;JJJLandroid/os/Bundle;)J
    .registers 9

    if-nez p7, :cond_3

    return-wide p1

    .line 593
    :cond_3
    invoke-virtual {p7, p0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 594
    invoke-virtual {p7, p0}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide p1

    .line 595
    invoke-virtual {p7, p0}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    cmp-long p0, p1, p3

    if-gez p0, :cond_15

    goto :goto_1c

    :cond_15
    cmp-long p0, p1, p5

    if-lez p0, :cond_1b

    move-wide p3, p5

    goto :goto_1c

    :cond_1b
    move-wide p3, p1

    :goto_1c
    return-wide p3

    :cond_1d
    return-wide p1
.end method

.method private static getBufferFillPolicy(I)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;
    .registers 2

    const/4 v0, 0x1

    if-eq p0, v0, :cond_11

    const/4 v0, 0x2

    if-ne p0, v0, :cond_9

    .line 525
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;->RING_BUFFER:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;

    return-object p0

    .line 527
    :cond_9
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid buffer fill policy."

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 523
    :cond_11
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;->DISCARD:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;

    return-object p0
.end method

.method public static getInitialProfilingTimeMs(ILandroid/os/Bundle;)I
    .registers 5

    const/4 v0, 0x1

    if-eq p0, v0, :cond_40

    const/4 v0, 0x2

    .line 459
    const-string v1, "KEY_DURATION_MS"

    if-eq p0, v0, :cond_32

    const/4 v0, 0x3

    if-eq p0, v0, :cond_24

    const/4 v0, 0x4

    if-ne p0, v0, :cond_1c

    .line 480
    invoke-static {}, Landroid/os/profiling/Configs;->initializeSystemTraceConfigsIfNecessary()V

    .line 481
    sget p0, Landroid/os/profiling/Configs;->sSystemTraceDurationMsDefault:I

    sget v0, Landroid/os/profiling/Configs;->sSystemTraceDurationMsMin:I

    sget v2, Landroid/os/profiling/Configs;->sSystemTraceDurationMsMax:I

    invoke-static {v1, p0, v0, v2, p1}, Landroid/os/profiling/Configs;->getWithinBounds(Ljava/lang/String;IIILandroid/os/Bundle;)I

    move-result p0

    goto :goto_45

    .line 487
    :cond_1c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid profiling type"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 473
    :cond_24
    invoke-static {}, Landroid/os/profiling/Configs;->initializeStackSamplingConfigsIfNecessary()V

    .line 474
    sget p0, Landroid/os/profiling/Configs;->sStackSamplingDurationMsDefault:I

    sget v0, Landroid/os/profiling/Configs;->sStackSamplingDurationMsMin:I

    sget v2, Landroid/os/profiling/Configs;->sStackSamplingDurationMsMax:I

    invoke-static {v1, p0, v0, v2, p1}, Landroid/os/profiling/Configs;->getWithinBounds(Ljava/lang/String;IIILandroid/os/Bundle;)I

    move-result p0

    goto :goto_45

    .line 466
    :cond_32
    invoke-static {}, Landroid/os/profiling/Configs;->initializeHeapProfileConfigsIfNecessary()V

    .line 467
    sget p0, Landroid/os/profiling/Configs;->sHeapProfileDurationMsDefault:I

    sget v0, Landroid/os/profiling/Configs;->sHeapProfileDurationMsMin:I

    sget v2, Landroid/os/profiling/Configs;->sHeapProfileDurationMsMax:I

    invoke-static {v1, p0, v0, v2, p1}, Landroid/os/profiling/Configs;->getWithinBounds(Ljava/lang/String;IIILandroid/os/Bundle;)I

    move-result p0

    goto :goto_45

    .line 461
    :cond_40
    invoke-static {}, Landroid/os/profiling/Configs;->initializeJavaHeapDumpConfigsIfNecessary()V

    .line 462
    sget p0, Landroid/os/profiling/Configs;->sJavaHeapDumpDurationMsDefault:I

    :goto_45
    add-int/lit16 p0, p0, 0x7d0

    return p0
.end method

.method public static getMaxProfilingTimeAllowedMs(ILandroid/os/Bundle;)I
    .registers 3

    .line 498
    invoke-static {p0, p1}, Landroid/os/profiling/Configs;->getInitialProfilingTimeMs(ILandroid/os/Bundle;)I

    move-result p1

    const/4 v0, 0x1

    if-eq p0, v0, :cond_15

    const/4 v0, 0x2

    if-eq p0, v0, :cond_12

    const/4 v0, 0x3

    if-eq p0, v0, :cond_e

    goto :goto_18

    .line 511
    :cond_e
    sget p0, Landroid/os/profiling/Configs;->sStackSamplingFlushTimeoutMsDefault:I

    :goto_10
    add-int/2addr p1, p0

    goto :goto_18

    .line 503
    :cond_12
    sget p0, Landroid/os/profiling/Configs;->sHeapProfileFlushTimeoutMsDefault:I

    goto :goto_10

    .line 507
    :cond_15
    sget p0, Landroid/os/profiling/Configs;->sJavaHeapDumpDataSourceStopTimeoutMsDefault:I

    goto :goto_10

    :goto_18
    add-int/lit16 p1, p1, 0x2710

    return p1
.end method

.method private static getWithinBounds(Ljava/lang/String;IIILandroid/os/Bundle;)I
    .registers 5

    if-nez p4, :cond_3

    return p1

    .line 536
    :cond_3
    invoke-virtual {p4, p0, p1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p0

    if-ge p0, p2, :cond_a

    return p2

    :cond_a
    if-le p0, p3, :cond_d

    return p3

    :cond_d
    return p0
.end method

.method private static initializeHeapProfileConfigsIfNecessary()V
    .registers 4

    .line 139
    sget-boolean v0, Landroid/os/profiling/Configs;->sHeapProfileConfigsInitialized:Z

    if-eqz v0, :cond_5

    return-void

    .line 143
    :cond_5
    invoke-static {}, Landroid/os/profiling/DeviceConfigHelper;->getAllHeapProfileProperties()Landroid/provider/DeviceConfig$Properties;

    move-result-object v0

    .line 145
    const-string v1, "killswitch_heap_profile"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/provider/DeviceConfig$Properties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Landroid/os/profiling/Configs;->sKillswitchHeapProfile:Z

    .line 147
    const-string v1, "heap_profile_track_java_allocations_default"

    invoke-virtual {v0, v1, v2}, Landroid/provider/DeviceConfig$Properties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Landroid/os/profiling/Configs;->sHeapProfileTrackJavaAllocationsDefault:Z

    .line 149
    const-string v1, "heap_profile_flush_timeout_ms_default"

    const/16 v2, 0x7530

    invoke-virtual {v0, v1, v2}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Landroid/os/profiling/Configs;->sHeapProfileFlushTimeoutMsDefault:I

    .line 151
    const-string v1, "heap_profile_duration_ms_default"

    const v2, 0x1d4c0

    invoke-virtual {v0, v1, v2}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Landroid/os/profiling/Configs;->sHeapProfileDurationMsDefault:I

    .line 153
    const-string v1, "heap_profile_duration_ms_min"

    const/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Landroid/os/profiling/Configs;->sHeapProfileDurationMsMin:I

    .line 155
    const-string v1, "heap_profile_duration_ms_max"

    const v2, 0x493e0

    invoke-virtual {v0, v1, v2}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Landroid/os/profiling/Configs;->sHeapProfileDurationMsMax:I

    .line 157
    const-string v1, "heap_profile_size_kb_default"

    const/high16 v2, 0x10000

    invoke-virtual {v0, v1, v2}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Landroid/os/profiling/Configs;->sHeapProfileSizeKbDefault:I

    .line 159
    const-string v1, "heap_profile_size_kb_min"

    const/4 v3, 0x4

    invoke-virtual {v0, v1, v3}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Landroid/os/profiling/Configs;->sHeapProfileSizeKbMin:I

    .line 161
    const-string v1, "heap_profile_size_kb_max"

    invoke-virtual {v0, v1, v2}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Landroid/os/profiling/Configs;->sHeapProfileSizeKbMax:I

    .line 163
    const-string v1, "heap_profile_sampling_interval_bytes_default"

    const-wide/16 v2, 0x1000

    invoke-virtual {v0, v1, v2, v3}, Landroid/provider/DeviceConfig$Properties;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    sput-wide v1, Landroid/os/profiling/Configs;->sHeapProfileSamplingIntervalBytesDefault:J

    .line 165
    const-string v1, "heap_profile_sampling_interval_bytes_min"

    const-wide/16 v2, 0x1

    invoke-virtual {v0, v1, v2, v3}, Landroid/provider/DeviceConfig$Properties;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    sput-wide v1, Landroid/os/profiling/Configs;->sHeapProfileSamplingIntervalBytesMin:J

    .line 167
    const-string v1, "heap_profile_sampling_interval_bytes_max"

    const-wide/32 v2, 0x10000

    invoke-virtual {v0, v1, v2, v3}, Landroid/provider/DeviceConfig$Properties;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    sput-wide v0, Landroid/os/profiling/Configs;->sHeapProfileSamplingIntervalBytesMax:J

    const/4 v0, 0x1

    .line 170
    sput-boolean v0, Landroid/os/profiling/Configs;->sHeapProfileConfigsInitialized:Z

    return-void
.end method

.method private static initializeJavaHeapDumpConfigsIfNecessary()V
    .registers 4

    .line 115
    sget-boolean v0, Landroid/os/profiling/Configs;->sJavaHeapDumpConfigsInitialized:Z

    if-eqz v0, :cond_5

    return-void

    .line 119
    :cond_5
    invoke-static {}, Landroid/os/profiling/DeviceConfigHelper;->getAllJavaHeapDumpProperties()Landroid/provider/DeviceConfig$Properties;

    move-result-object v0

    .line 121
    const-string v1, "killswitch_java_heap_dump"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/provider/DeviceConfig$Properties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Landroid/os/profiling/Configs;->sKillswitchJavaHeapDump:Z

    .line 123
    const-string v1, "java_heap_dump_duration_ms_default"

    const/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Landroid/os/profiling/Configs;->sJavaHeapDumpDurationMsDefault:I

    .line 125
    const-string v1, "java_heap_dump_data_source_stop_timeout_ms_default"

    const v2, 0x186a0

    invoke-virtual {v0, v1, v2}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Landroid/os/profiling/Configs;->sJavaHeapDumpDataSourceStopTimeoutMsDefault:I

    .line 127
    const-string v1, "java_heap_dump_size_kb_default"

    const v2, 0x3e800

    invoke-virtual {v0, v1, v2}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Landroid/os/profiling/Configs;->sJavaHeapDumpSizeKbDefault:I

    .line 129
    const-string v1, "java_heap_dump_size_kb_min"

    const/4 v3, 0x4

    invoke-virtual {v0, v1, v3}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Landroid/os/profiling/Configs;->sJavaHeapDumpSizeKbMin:I

    .line 131
    const-string v1, "java_heap_dump_size_kb_max"

    invoke-virtual {v0, v1, v2}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Landroid/os/profiling/Configs;->sJavaHeapDumpSizeKbMax:I

    const/4 v0, 0x1

    .line 134
    sput-boolean v0, Landroid/os/profiling/Configs;->sJavaHeapDumpConfigsInitialized:Z

    return-void
.end method

.method private static initializeStackSamplingConfigsIfNecessary()V
    .registers 4

    .line 175
    sget-boolean v0, Landroid/os/profiling/Configs;->sStackSamplingConfigsInitialized:Z

    if-eqz v0, :cond_5

    return-void

    .line 179
    :cond_5
    invoke-static {}, Landroid/os/profiling/DeviceConfigHelper;->getAllStackSamplingProperties()Landroid/provider/DeviceConfig$Properties;

    move-result-object v0

    .line 181
    const-string v1, "killswitch_stack_sampling"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/provider/DeviceConfig$Properties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Landroid/os/profiling/Configs;->sKillswitchStackSampling:Z

    .line 183
    const-string v1, "stack_sampling_flush_timeout_ms_default"

    const/16 v2, 0x7530

    invoke-virtual {v0, v1, v2}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Landroid/os/profiling/Configs;->sStackSamplingFlushTimeoutMsDefault:I

    .line 185
    const-string v1, "stack_sampling_duration_ms_default"

    const v2, 0xea60

    invoke-virtual {v0, v1, v2}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Landroid/os/profiling/Configs;->sStackSamplingDurationMsDefault:I

    .line 187
    const-string v1, "stack_sampling_duration_ms_min"

    const/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Landroid/os/profiling/Configs;->sStackSamplingDurationMsMin:I

    .line 189
    const-string v1, "stack_sampling_duration_ms_max"

    const v2, 0x493e0

    invoke-virtual {v0, v1, v2}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Landroid/os/profiling/Configs;->sStackSamplingDurationMsMax:I

    .line 191
    const-string v1, "stack_sampling_size_kb_default"

    const/high16 v2, 0x10000

    invoke-virtual {v0, v1, v2}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Landroid/os/profiling/Configs;->sStackSamplingSizeKbDefault:I

    .line 193
    const-string v1, "stack_sampling_size_kb_min"

    const/4 v3, 0x4

    invoke-virtual {v0, v1, v3}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Landroid/os/profiling/Configs;->sStackSamplingSizeKbMin:I

    .line 195
    const-string v1, "stack_sampling_size_kb_max"

    invoke-virtual {v0, v1, v2}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Landroid/os/profiling/Configs;->sStackSamplingSizeKbMax:I

    .line 197
    const-string v1, "stack_sampling_frequency_default"

    const/16 v2, 0x64

    invoke-virtual {v0, v1, v2}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Landroid/os/profiling/Configs;->sStackSamplingSamplingFrequencyDefault:I

    .line 199
    const-string v1, "stack_sampling_frequency_min"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Landroid/os/profiling/Configs;->sStackSamplingSamplingFrequencyMin:I

    .line 201
    const-string v1, "stack_sampling_frequency_max"

    const/16 v3, 0xc8

    invoke-virtual {v0, v1, v3}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Landroid/os/profiling/Configs;->sStackSamplingSamplingFrequencyMax:I

    .line 204
    sput-boolean v2, Landroid/os/profiling/Configs;->sStackSamplingConfigsInitialized:Z

    return-void
.end method

.method private static initializeSystemTraceConfigsIfNecessary()V
    .registers 4

    .line 89
    sget-boolean v0, Landroid/os/profiling/Configs;->sSystemTraceConfigsInitialized:Z

    if-eqz v0, :cond_5

    return-void

    .line 93
    :cond_5
    invoke-static {}, Landroid/os/profiling/DeviceConfigHelper;->getAllSystemTraceProperties()Landroid/provider/DeviceConfig$Properties;

    move-result-object v0

    .line 95
    const-string v1, "killswitch_system_trace"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/provider/DeviceConfig$Properties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Landroid/os/profiling/Configs;->sKillswitchSystemTrace:Z

    .line 97
    const-string v1, "system_trace_duration_ms_default"

    const v2, 0x493e0

    invoke-virtual {v0, v1, v2}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Landroid/os/profiling/Configs;->sSystemTraceDurationMsDefault:I

    .line 99
    const-string v1, "system_trace_duration_ms_min"

    const/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Landroid/os/profiling/Configs;->sSystemTraceDurationMsMin:I

    .line 101
    const-string v1, "system_trace_duration_ms_max"

    const v2, 0x927c0

    invoke-virtual {v0, v1, v2}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Landroid/os/profiling/Configs;->sSystemTraceDurationMsMax:I

    .line 103
    const-string v1, "system_trace_size_kb_default"

    const v2, 0x8000

    invoke-virtual {v0, v1, v2}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Landroid/os/profiling/Configs;->sSystemTraceSizeKbDefault:I

    .line 105
    const-string v1, "system_trace_size_kb_min"

    const/4 v3, 0x4

    invoke-virtual {v0, v1, v3}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Landroid/os/profiling/Configs;->sSystemTraceSizeKbMin:I

    .line 107
    const-string v1, "system_trace_size_kb_max"

    invoke-virtual {v0, v1, v2}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Landroid/os/profiling/Configs;->sSystemTraceSizeKbMax:I

    const/4 v0, 0x1

    .line 110
    sput-boolean v0, Landroid/os/profiling/Configs;->sSystemTraceConfigsInitialized:Z

    return-void
.end method

.method public static maybeUpdateConfigs(Landroid/provider/DeviceConfig$Properties;)V
    .registers 4

    .line 217
    sget-boolean v0, Landroid/os/profiling/Configs;->sSystemTraceConfigsInitialized:Z

    if-eqz v0, :cond_4a

    .line 218
    const-string v0, "killswitch_system_trace"

    sget-boolean v1, Landroid/os/profiling/Configs;->sKillswitchSystemTrace:Z

    invoke-virtual {p0, v0, v1}, Landroid/provider/DeviceConfig$Properties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Landroid/os/profiling/Configs;->sKillswitchSystemTrace:Z

    .line 220
    const-string v0, "system_trace_duration_ms_default"

    sget v1, Landroid/os/profiling/Configs;->sSystemTraceDurationMsDefault:I

    invoke-virtual {p0, v0, v1}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Landroid/os/profiling/Configs;->sSystemTraceDurationMsDefault:I

    .line 223
    const-string v0, "system_trace_duration_ms_min"

    sget v1, Landroid/os/profiling/Configs;->sSystemTraceDurationMsMin:I

    invoke-virtual {p0, v0, v1}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Landroid/os/profiling/Configs;->sSystemTraceDurationMsMin:I

    .line 225
    const-string v0, "system_trace_duration_ms_max"

    sget v1, Landroid/os/profiling/Configs;->sSystemTraceDurationMsMax:I

    invoke-virtual {p0, v0, v1}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Landroid/os/profiling/Configs;->sSystemTraceDurationMsMax:I

    .line 227
    const-string v0, "system_trace_size_kb_default"

    sget v1, Landroid/os/profiling/Configs;->sSystemTraceSizeKbDefault:I

    invoke-virtual {p0, v0, v1}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Landroid/os/profiling/Configs;->sSystemTraceSizeKbDefault:I

    .line 229
    const-string v0, "system_trace_size_kb_min"

    sget v1, Landroid/os/profiling/Configs;->sSystemTraceSizeKbMin:I

    invoke-virtual {p0, v0, v1}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Landroid/os/profiling/Configs;->sSystemTraceSizeKbMin:I

    .line 231
    const-string v0, "system_trace_size_kb_max"

    sget v1, Landroid/os/profiling/Configs;->sSystemTraceSizeKbMax:I

    invoke-virtual {p0, v0, v1}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Landroid/os/profiling/Configs;->sSystemTraceSizeKbMax:I

    .line 235
    :cond_4a
    sget-boolean v0, Landroid/os/profiling/Configs;->sHeapProfileConfigsInitialized:Z

    if-eqz v0, :cond_c6

    .line 236
    const-string v0, "killswitch_heap_profile"

    sget-boolean v1, Landroid/os/profiling/Configs;->sKillswitchHeapProfile:Z

    invoke-virtual {p0, v0, v1}, Landroid/provider/DeviceConfig$Properties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Landroid/os/profiling/Configs;->sKillswitchHeapProfile:Z

    .line 238
    const-string v0, "heap_profile_track_java_allocations_default"

    sget-boolean v1, Landroid/os/profiling/Configs;->sHeapProfileTrackJavaAllocationsDefault:Z

    invoke-virtual {p0, v0, v1}, Landroid/provider/DeviceConfig$Properties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Landroid/os/profiling/Configs;->sHeapProfileTrackJavaAllocationsDefault:Z

    .line 241
    const-string v0, "heap_profile_flush_timeout_ms_default"

    sget v1, Landroid/os/profiling/Configs;->sHeapProfileFlushTimeoutMsDefault:I

    invoke-virtual {p0, v0, v1}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Landroid/os/profiling/Configs;->sHeapProfileFlushTimeoutMsDefault:I

    .line 244
    const-string v0, "heap_profile_duration_ms_default"

    sget v1, Landroid/os/profiling/Configs;->sHeapProfileDurationMsDefault:I

    invoke-virtual {p0, v0, v1}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Landroid/os/profiling/Configs;->sHeapProfileDurationMsDefault:I

    .line 247
    const-string v0, "heap_profile_duration_ms_min"

    sget v1, Landroid/os/profiling/Configs;->sHeapProfileDurationMsMin:I

    invoke-virtual {p0, v0, v1}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Landroid/os/profiling/Configs;->sHeapProfileDurationMsMin:I

    .line 249
    const-string v0, "heap_profile_duration_ms_max"

    sget v1, Landroid/os/profiling/Configs;->sHeapProfileDurationMsMax:I

    invoke-virtual {p0, v0, v1}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Landroid/os/profiling/Configs;->sHeapProfileDurationMsMax:I

    .line 251
    const-string v0, "heap_profile_size_kb_default"

    sget v1, Landroid/os/profiling/Configs;->sHeapProfileSizeKbDefault:I

    invoke-virtual {p0, v0, v1}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Landroid/os/profiling/Configs;->sHeapProfileSizeKbDefault:I

    .line 253
    const-string v0, "heap_profile_size_kb_min"

    sget v1, Landroid/os/profiling/Configs;->sHeapProfileSizeKbMin:I

    invoke-virtual {p0, v0, v1}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Landroid/os/profiling/Configs;->sHeapProfileSizeKbMin:I

    .line 255
    const-string v0, "heap_profile_size_kb_max"

    sget v1, Landroid/os/profiling/Configs;->sHeapProfileSizeKbMax:I

    invoke-virtual {p0, v0, v1}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Landroid/os/profiling/Configs;->sHeapProfileSizeKbMax:I

    .line 257
    const-string v0, "heap_profile_sampling_interval_bytes_default"

    sget-wide v1, Landroid/os/profiling/Configs;->sHeapProfileSamplingIntervalBytesDefault:J

    invoke-virtual {p0, v0, v1, v2}, Landroid/provider/DeviceConfig$Properties;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    sput-wide v0, Landroid/os/profiling/Configs;->sHeapProfileSamplingIntervalBytesDefault:J

    .line 260
    const-string v0, "heap_profile_sampling_interval_bytes_min"

    sget-wide v1, Landroid/os/profiling/Configs;->sHeapProfileSamplingIntervalBytesMin:J

    invoke-virtual {p0, v0, v1, v2}, Landroid/provider/DeviceConfig$Properties;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    sput-wide v0, Landroid/os/profiling/Configs;->sHeapProfileSamplingIntervalBytesMin:J

    .line 263
    const-string v0, "heap_profile_sampling_interval_bytes_max"

    sget-wide v1, Landroid/os/profiling/Configs;->sHeapProfileSamplingIntervalBytesMax:J

    invoke-virtual {p0, v0, v1, v2}, Landroid/provider/DeviceConfig$Properties;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    sput-wide v0, Landroid/os/profiling/Configs;->sHeapProfileSamplingIntervalBytesMax:J

    .line 268
    :cond_c6
    sget-boolean v0, Landroid/os/profiling/Configs;->sJavaHeapDumpConfigsInitialized:Z

    if-eqz v0, :cond_106

    .line 269
    const-string v0, "killswitch_java_heap_dump"

    sget-boolean v1, Landroid/os/profiling/Configs;->sKillswitchJavaHeapDump:Z

    invoke-virtual {p0, v0, v1}, Landroid/provider/DeviceConfig$Properties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Landroid/os/profiling/Configs;->sKillswitchJavaHeapDump:Z

    .line 271
    const-string v0, "java_heap_dump_duration_ms_default"

    sget v1, Landroid/os/profiling/Configs;->sJavaHeapDumpDurationMsDefault:I

    invoke-virtual {p0, v0, v1}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Landroid/os/profiling/Configs;->sJavaHeapDumpDurationMsDefault:I

    .line 274
    const-string v0, "java_heap_dump_data_source_stop_timeout_ms_default"

    sget v1, Landroid/os/profiling/Configs;->sJavaHeapDumpDataSourceStopTimeoutMsDefault:I

    invoke-virtual {p0, v0, v1}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Landroid/os/profiling/Configs;->sJavaHeapDumpDataSourceStopTimeoutMsDefault:I

    .line 277
    const-string v0, "java_heap_dump_size_kb_default"

    sget v1, Landroid/os/profiling/Configs;->sJavaHeapDumpSizeKbDefault:I

    invoke-virtual {p0, v0, v1}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Landroid/os/profiling/Configs;->sJavaHeapDumpSizeKbDefault:I

    .line 279
    const-string v0, "java_heap_dump_size_kb_min"

    sget v1, Landroid/os/profiling/Configs;->sJavaHeapDumpSizeKbMin:I

    invoke-virtual {p0, v0, v1}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Landroid/os/profiling/Configs;->sJavaHeapDumpSizeKbMin:I

    .line 281
    const-string v0, "java_heap_dump_size_kb_max"

    sget v1, Landroid/os/profiling/Configs;->sJavaHeapDumpSizeKbMax:I

    invoke-virtual {p0, v0, v1}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Landroid/os/profiling/Configs;->sJavaHeapDumpSizeKbMax:I

    .line 285
    :cond_106
    sget-boolean v0, Landroid/os/profiling/Configs;->sStackSamplingConfigsInitialized:Z

    if-eqz v0, :cond_178

    .line 286
    const-string v0, "killswitch_stack_sampling"

    sget-boolean v1, Landroid/os/profiling/Configs;->sKillswitchStackSampling:Z

    invoke-virtual {p0, v0, v1}, Landroid/provider/DeviceConfig$Properties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Landroid/os/profiling/Configs;->sKillswitchStackSampling:Z

    .line 288
    const-string v0, "stack_sampling_flush_timeout_ms_default"

    sget v1, Landroid/os/profiling/Configs;->sStackSamplingFlushTimeoutMsDefault:I

    invoke-virtual {p0, v0, v1}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Landroid/os/profiling/Configs;->sStackSamplingFlushTimeoutMsDefault:I

    .line 291
    const-string v0, "stack_sampling_duration_ms_default"

    sget v1, Landroid/os/profiling/Configs;->sStackSamplingDurationMsDefault:I

    invoke-virtual {p0, v0, v1}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Landroid/os/profiling/Configs;->sStackSamplingDurationMsDefault:I

    .line 294
    const-string v0, "stack_sampling_duration_ms_min"

    sget v1, Landroid/os/profiling/Configs;->sStackSamplingDurationMsMin:I

    invoke-virtual {p0, v0, v1}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Landroid/os/profiling/Configs;->sStackSamplingDurationMsMin:I

    .line 296
    const-string v0, "stack_sampling_duration_ms_max"

    sget v1, Landroid/os/profiling/Configs;->sStackSamplingDurationMsMax:I

    invoke-virtual {p0, v0, v1}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Landroid/os/profiling/Configs;->sStackSamplingDurationMsMax:I

    .line 298
    const-string v0, "stack_sampling_size_kb_default"

    sget v1, Landroid/os/profiling/Configs;->sStackSamplingSizeKbDefault:I

    invoke-virtual {p0, v0, v1}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Landroid/os/profiling/Configs;->sStackSamplingSizeKbDefault:I

    .line 301
    const-string v0, "stack_sampling_size_kb_min"

    sget v1, Landroid/os/profiling/Configs;->sStackSamplingSizeKbMin:I

    invoke-virtual {p0, v0, v1}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Landroid/os/profiling/Configs;->sStackSamplingSizeKbMin:I

    .line 304
    const-string v0, "stack_sampling_size_kb_max"

    sget v1, Landroid/os/profiling/Configs;->sStackSamplingSizeKbMax:I

    invoke-virtual {p0, v0, v1}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Landroid/os/profiling/Configs;->sStackSamplingSizeKbMax:I

    .line 307
    const-string v0, "stack_sampling_frequency_default"

    sget v1, Landroid/os/profiling/Configs;->sStackSamplingSamplingFrequencyDefault:I

    invoke-virtual {p0, v0, v1}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Landroid/os/profiling/Configs;->sStackSamplingSamplingFrequencyDefault:I

    .line 310
    const-string v0, "stack_sampling_frequency_min"

    sget v1, Landroid/os/profiling/Configs;->sStackSamplingSamplingFrequencyMin:I

    invoke-virtual {p0, v0, v1}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Landroid/os/profiling/Configs;->sStackSamplingSamplingFrequencyMin:I

    .line 313
    const-string v0, "stack_sampling_frequency_max"

    sget v1, Landroid/os/profiling/Configs;->sStackSamplingSamplingFrequencyMax:I

    invoke-virtual {p0, v0, v1}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result p0

    sput p0, Landroid/os/profiling/Configs;->sStackSamplingSamplingFrequencyMax:I

    :cond_178
    return-void
.end method

.method private static roundUpForBufferSize(I)I
    .registers 2

    .line 608
    rem-int/lit8 v0, p0, 0x4

    if-nez v0, :cond_5

    goto :goto_8

    :cond_5
    rsub-int/lit8 v0, v0, 0x4

    add-int/2addr p0, v0

    :goto_8
    return p0
.end method
