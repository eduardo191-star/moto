.class public final Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "PerfEventsOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 1358
    invoke-static {}, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;->-$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase$Builder-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setCounter(Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Counter;)Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase$Builder;
    .registers 3

    .line 1540
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1541
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;

    invoke-static {v0, p1}, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;->-$$Nest$msetCounter(Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Counter;)V

    return-object p0
.end method

.method public setFrequency(J)Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase$Builder;
    .registers 4

    .line 1435
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1436
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;

    invoke-static {v0, p1, p2}, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;->-$$Nest$msetFrequency(Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;J)V

    return-object p0
.end method

.method public setTimestampClock(Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;)Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase$Builder;
    .registers 3

    .line 1696
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1697
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;

    invoke-static {v0, p1}, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;->-$$Nest$msetTimestampClock(Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;)V

    return-object p0
.end method
