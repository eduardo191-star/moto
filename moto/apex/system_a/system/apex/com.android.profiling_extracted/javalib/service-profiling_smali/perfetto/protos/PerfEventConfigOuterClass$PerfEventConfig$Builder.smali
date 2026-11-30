.class public final Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "PerfEventConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 4571
    invoke-static {}, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;->-$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Builder-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setCallstackSampling(Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;)Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Builder;
    .registers 3

    .line 4688
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 4689
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;

    invoke-static {v0, p1}, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;->-$$Nest$msetCallstackSampling(Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;)V

    return-object p0
.end method

.method public setTimebase(Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;)Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Builder;
    .registers 3

    .line 4608
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 4609
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;

    invoke-static {v0, p1}, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;->-$$Nest$msetTimebase(Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig;Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;)V

    return-object p0
.end method
