.class public final Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "DataSourceConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 3735
    invoke-static {}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->-$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setFtraceConfig(Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;)Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;
    .registers 3

    .line 4290
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 4291
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;

    invoke-static {v0, p1}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->-$$Nest$msetFtraceConfig(Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;)V

    return-object p0
.end method

.method public setHeapprofdConfig(Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;)Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;
    .registers 3

    .line 4577
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 4578
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;

    invoke-static {v0, p1}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->-$$Nest$msetHeapprofdConfig(Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;)V

    return-object p0
.end method

.method public setJavaHprofConfig(Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;)Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;
    .registers 3

    .line 4654
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 4655
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;

    invoke-static {v0, p1}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->-$$Nest$msetJavaHprofConfig(Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;)V

    return-object p0
.end method

.method public setName(Ljava/lang/String;)Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;
    .registers 3

    .line 3795
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3796
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;

    invoke-static {v0, p1}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->-$$Nest$msetName(Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;Ljava/lang/String;)V

    return-object p0
.end method

.method public setPackagesListConfig(Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;)Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;
    .registers 3

    .line 5012
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 5013
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;

    invoke-static {v0, p1}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->-$$Nest$msetPackagesListConfig(Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;)V

    return-object p0
.end method

.method public setPerfEventConfig(Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;)Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;
    .registers 3

    .line 5083
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 5084
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;

    invoke-static {v0, p1}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->-$$Nest$msetPerfEventConfig(Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;)V

    return-object p0
.end method

.method public setProcessStatsConfig(Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;)Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;
    .registers 3

    .line 4432
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 4433
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;

    invoke-static {v0, p1}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->-$$Nest$msetProcessStatsConfig(Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;)V

    return-object p0
.end method

.method public setTargetBuffer(I)Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$Builder;
    .registers 3

    .line 3881
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3882
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;

    invoke-static {v0, p1}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;->-$$Nest$msetTargetBuffer(Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;I)V

    return-object p0
.end method
