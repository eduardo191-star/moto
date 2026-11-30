.class public final enum Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;
.super Ljava/lang/Enum;
.source "PerfEventConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/Internal$EnumLite;


# static fields
.field private static final synthetic $VALUES:[Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;

.field public static final enum UNWIND_DWARF:Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;

.field public static final enum UNWIND_SKIP:Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;

.field public static final enum UNWIND_UNKNOWN:Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;

.field private static final internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;
    .registers 3

    .line 447
    sget-object v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;->UNWIND_UNKNOWN:Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;

    sget-object v1, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;->UNWIND_SKIP:Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;

    sget-object v2, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;->UNWIND_DWARF:Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;

    filled-new-array {v0, v1, v2}, [Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 452
    new-instance v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;

    const-string v1, "UNWIND_UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;->UNWIND_UNKNOWN:Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;

    .line 460
    new-instance v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;

    const-string v1, "UNWIND_SKIP"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;->UNWIND_SKIP:Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;

    .line 468
    new-instance v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;

    const-string v1, "UNWIND_DWARF"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;->UNWIND_DWARF:Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;

    .line 447
    invoke-static {}, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;->$values()[Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;

    move-result-object v0

    sput-object v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;->$VALUES:[Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;

    .line 522
    new-instance v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode$1;

    invoke-direct {v0}, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode$1;-><init>()V

    sput-object v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 546
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 547
    iput p3, p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;->value:I

    return-void
.end method

.method public static forNumber(I)Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;
    .registers 2

    if-eqz p0, :cond_10

    const/4 v0, 0x1

    if-eq p0, v0, :cond_d

    const/4 v0, 0x2

    if-eq p0, v0, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 512
    :cond_a
    sget-object p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;->UNWIND_DWARF:Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;

    return-object p0

    .line 511
    :cond_d
    sget-object p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;->UNWIND_SKIP:Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;

    return-object p0

    .line 510
    :cond_10
    sget-object p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;->UNWIND_UNKNOWN:Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;

    return-object p0
.end method

.method public static internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;
    .registers 1

    .line 532
    sget-object v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode$UnwindModeVerifier;->INSTANCE:Lcom/google/protobuf/Internal$EnumVerifier;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;
    .registers 2

    .line 447
    const-class v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;

    return-object p0
.end method

.method public static values()[Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;
    .registers 1

    .line 447
    sget-object v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;->$VALUES:[Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;

    invoke-virtual {v0}, [Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$UnwindMode;

    return-object v0
.end method
