.class public final enum Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;
.super Ljava/lang/Enum;
.source "PerfEventsOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/Internal$EnumLite;


# static fields
.field private static final synthetic $VALUES:[Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;

.field public static final enum PERF_CLOCK_BOOTTIME:Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;

.field public static final enum PERF_CLOCK_MONOTONIC:Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;

.field public static final enum PERF_CLOCK_MONOTONIC_RAW:Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;

.field public static final enum PERF_CLOCK_REALTIME:Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;

.field public static final enum UNKNOWN_PERF_CLOCK:Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;

.field private static final internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;
    .registers 5

    .line 462
    sget-object v0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;->UNKNOWN_PERF_CLOCK:Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;

    sget-object v1, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;->PERF_CLOCK_REALTIME:Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;

    sget-object v2, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;->PERF_CLOCK_MONOTONIC:Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;

    sget-object v3, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;->PERF_CLOCK_MONOTONIC_RAW:Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;

    sget-object v4, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;->PERF_CLOCK_BOOTTIME:Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;

    filled-new-array {v0, v1, v2, v3, v4}, [Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 467
    new-instance v0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;

    const-string v1, "UNKNOWN_PERF_CLOCK"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;->UNKNOWN_PERF_CLOCK:Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;

    .line 471
    new-instance v0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;

    const-string v1, "PERF_CLOCK_REALTIME"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;->PERF_CLOCK_REALTIME:Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;

    .line 475
    new-instance v0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;

    const-string v1, "PERF_CLOCK_MONOTONIC"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;->PERF_CLOCK_MONOTONIC:Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;

    .line 479
    new-instance v0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;

    const-string v1, "PERF_CLOCK_MONOTONIC_RAW"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;->PERF_CLOCK_MONOTONIC_RAW:Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;

    .line 483
    new-instance v0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;

    const-string v1, "PERF_CLOCK_BOOTTIME"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;->PERF_CLOCK_BOOTTIME:Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;

    .line 462
    invoke-static {}, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;->$values()[Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;

    move-result-object v0

    sput-object v0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;->$VALUES:[Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;

    .line 539
    new-instance v0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock$1;

    invoke-direct {v0}, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock$1;-><init>()V

    sput-object v0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 563
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 564
    iput p3, p0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;->value:I

    return-void
.end method

.method public static forNumber(I)Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;
    .registers 2

    if-eqz p0, :cond_1c

    const/4 v0, 0x1

    if-eq p0, v0, :cond_19

    const/4 v0, 0x2

    if-eq p0, v0, :cond_16

    const/4 v0, 0x3

    if-eq p0, v0, :cond_13

    const/4 v0, 0x4

    if-eq p0, v0, :cond_10

    const/4 p0, 0x0

    return-object p0

    .line 529
    :cond_10
    sget-object p0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;->PERF_CLOCK_BOOTTIME:Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;

    return-object p0

    .line 528
    :cond_13
    sget-object p0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;->PERF_CLOCK_MONOTONIC_RAW:Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;

    return-object p0

    .line 527
    :cond_16
    sget-object p0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;->PERF_CLOCK_MONOTONIC:Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;

    return-object p0

    .line 526
    :cond_19
    sget-object p0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;->PERF_CLOCK_REALTIME:Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;

    return-object p0

    .line 525
    :cond_1c
    sget-object p0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;->UNKNOWN_PERF_CLOCK:Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;

    return-object p0
.end method

.method public static internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;
    .registers 1

    .line 549
    sget-object v0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock$PerfClockVerifier;->INSTANCE:Lcom/google/protobuf/Internal$EnumVerifier;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;
    .registers 2

    .line 462
    const-class v0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;

    return-object p0
.end method

.method public static values()[Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;
    .registers 1

    .line 462
    sget-object v0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;->$VALUES:[Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;

    invoke-virtual {v0}, [Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;

    return-object v0
.end method


# virtual methods
.method public final getNumber()I
    .registers 1

    .line 510
    iget p0, p0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;->value:I

    return p0
.end method
