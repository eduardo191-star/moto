.class public final Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "TraceConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 8697
    invoke-static {}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;->-$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig$Builder-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setClearPeriodMs(I)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig$Builder;
    .registers 3

    .line 8762
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 8763
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;

    invoke-static {v0, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;->-$$Nest$msetClearPeriodMs(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncrementalStateConfig;I)V

    return-object p0
.end method
