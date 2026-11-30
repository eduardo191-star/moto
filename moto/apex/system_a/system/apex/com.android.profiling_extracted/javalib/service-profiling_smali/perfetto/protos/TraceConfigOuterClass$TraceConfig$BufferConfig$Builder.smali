.class public final Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "TraceConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 1594
    invoke-static {}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;->-$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$Builder-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setFillPolicy(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$Builder;
    .registers 3

    .line 1656
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1657
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;

    invoke-static {v0, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;->-$$Nest$msetFillPolicy(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$FillPolicy;)V

    return-object p0
.end method

.method public setSizeKb(I)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig$Builder;
    .registers 3

    .line 1620
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1621
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;

    invoke-static {v0, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;->-$$Nest$msetSizeKb(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BufferConfig;I)V

    return-object p0
.end method
