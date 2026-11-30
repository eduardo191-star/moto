.class public final Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "TraceConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 16097
    invoke-static {}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->-$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/TraceConfigOuterClass$TraceConfig;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public addBuffers(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;
    .registers 3

    .line 16145
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 16146
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;

    invoke-static {v0, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->-$$Nest$maddBuffers(Lperfetto/protos/TraceConfigOuterClass$TraceConfig;Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;)V

    return-object p0
.end method

.method public addDataSources(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;
    .registers 3

    .line 16247
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 16248
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;

    invoke-static {v0, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->-$$Nest$maddDataSources(Lperfetto/protos/TraceConfigOuterClass$TraceConfig;Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;)V

    return-object p0
.end method

.method public setDataSourceStopTimeoutMs(I)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;
    .registers 3

    .line 17356
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 17357
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;

    invoke-static {v0, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->-$$Nest$msetDataSourceStopTimeoutMs(Lperfetto/protos/TraceConfigOuterClass$TraceConfig;I)V

    return-object p0
.end method

.method public setDurationMs(I)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;
    .registers 3

    .line 16398
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 16399
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;

    invoke-static {v0, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->-$$Nest$msetDurationMs(Lperfetto/protos/TraceConfigOuterClass$TraceConfig;I)V

    return-object p0
.end method

.method public setFlushTimeoutMs(I)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;
    .registers 3

    .line 17300
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 17301
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;

    invoke-static {v0, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->-$$Nest$msetFlushTimeoutMs(Lperfetto/protos/TraceConfigOuterClass$TraceConfig;I)V

    return-object p0
.end method

.method public setIncrementalStateConfig(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$Builder;
    .registers 3

    .line 17852
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 17853
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;

    invoke-static {v0, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig;->-$$Nest$msetIncrementalStateConfig(Lperfetto/protos/TraceConfigOuterClass$TraceConfig;Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;)V

    return-object p0
.end method
