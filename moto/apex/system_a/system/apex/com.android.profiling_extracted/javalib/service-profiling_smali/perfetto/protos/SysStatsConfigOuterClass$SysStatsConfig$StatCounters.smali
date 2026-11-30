.class public final enum Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;
.super Ljava/lang/Enum;
.source "SysStatsConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/Internal$EnumLite;


# static fields
.field private static final synthetic $VALUES:[Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;

.field public static final enum STAT_CPU_TIMES:Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;

.field public static final enum STAT_FORK_COUNT:Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;

.field public static final enum STAT_IRQ_COUNTS:Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;

.field public static final enum STAT_SOFTIRQ_COUNTS:Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;

.field public static final enum STAT_UNSPECIFIED:Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;

.field private static final internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;
    .registers 5

    .line 287
    sget-object v0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;->STAT_UNSPECIFIED:Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;

    sget-object v1, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;->STAT_CPU_TIMES:Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;

    sget-object v2, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;->STAT_IRQ_COUNTS:Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;

    sget-object v3, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;->STAT_SOFTIRQ_COUNTS:Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;

    sget-object v4, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;->STAT_FORK_COUNT:Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;

    filled-new-array {v0, v1, v2, v3, v4}, [Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 292
    new-instance v0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;

    const-string v1, "STAT_UNSPECIFIED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;->STAT_UNSPECIFIED:Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;

    .line 296
    new-instance v0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;

    const-string v1, "STAT_CPU_TIMES"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;->STAT_CPU_TIMES:Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;

    .line 300
    new-instance v0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;

    const-string v1, "STAT_IRQ_COUNTS"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;->STAT_IRQ_COUNTS:Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;

    .line 304
    new-instance v0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;

    const-string v1, "STAT_SOFTIRQ_COUNTS"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;->STAT_SOFTIRQ_COUNTS:Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;

    .line 308
    new-instance v0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;

    const-string v1, "STAT_FORK_COUNT"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;->STAT_FORK_COUNT:Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;

    .line 287
    invoke-static {}, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;->$values()[Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;

    move-result-object v0

    sput-object v0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;->$VALUES:[Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;

    .line 364
    new-instance v0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters$1;

    invoke-direct {v0}, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters$1;-><init>()V

    sput-object v0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 388
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 389
    iput p3, p0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;->value:I

    return-void
.end method

.method public static forNumber(I)Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;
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

    .line 354
    :cond_10
    sget-object p0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;->STAT_FORK_COUNT:Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;

    return-object p0

    .line 353
    :cond_13
    sget-object p0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;->STAT_SOFTIRQ_COUNTS:Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;

    return-object p0

    .line 352
    :cond_16
    sget-object p0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;->STAT_IRQ_COUNTS:Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;

    return-object p0

    .line 351
    :cond_19
    sget-object p0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;->STAT_CPU_TIMES:Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;

    return-object p0

    .line 350
    :cond_1c
    sget-object p0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;->STAT_UNSPECIFIED:Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;

    return-object p0
.end method

.method public static internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;
    .registers 1

    .line 374
    sget-object v0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters$StatCountersVerifier;->INSTANCE:Lcom/google/protobuf/Internal$EnumVerifier;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;
    .registers 2

    .line 287
    const-class v0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;

    return-object p0
.end method

.method public static values()[Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;
    .registers 1

    .line 287
    sget-object v0, Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;->$VALUES:[Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;

    invoke-virtual {v0}, [Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lperfetto/protos/SysStatsConfigOuterClass$SysStatsConfig$StatCounters;

    return-object v0
.end method
