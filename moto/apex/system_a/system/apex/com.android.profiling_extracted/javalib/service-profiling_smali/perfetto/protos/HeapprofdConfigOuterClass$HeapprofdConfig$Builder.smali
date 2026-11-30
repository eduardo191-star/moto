.class public final Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "HeapprofdConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 3504
    invoke-static {}, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->-$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig$Builder-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public addHeaps(Ljava/lang/String;)Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig$Builder;
    .registers 3

    .line 4280
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 4281
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;

    invoke-static {v0, p1}, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->-$$Nest$maddHeaps(Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;Ljava/lang/String;)V

    return-object p0
.end method

.method public addProcessCmdline(Ljava/lang/String;)Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig$Builder;
    .registers 3

    .line 3852
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3853
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;

    invoke-static {v0, p1}, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->-$$Nest$maddProcessCmdline(Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;Ljava/lang/String;)V

    return-object p0
.end method

.method public setSamplingIntervalBytes(J)Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig$Builder;
    .registers 4

    .line 3587
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3588
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;

    invoke-static {v0, p1, p2}, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->-$$Nest$msetSamplingIntervalBytes(Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;J)V

    return-object p0
.end method

.method public setShmemSizeBytes(J)Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig$Builder;
    .registers 4

    .line 5230
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 5231
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;

    invoke-static {v0, p1, p2}, Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;->-$$Nest$msetShmemSizeBytes(Lperfetto/protos/HeapprofdConfigOuterClass$HeapprofdConfig;J)V

    return-object p0
.end method
