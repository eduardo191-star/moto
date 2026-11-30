.class public final enum Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;
.super Ljava/lang/Enum;
.source "BuiltinClockOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/Internal$EnumLite;


# static fields
.field private static final synthetic $VALUES:[Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

.field public static final enum BUILTIN_CLOCK_BOOTTIME:Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

.field public static final enum BUILTIN_CLOCK_MAX_ID:Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

.field public static final enum BUILTIN_CLOCK_MONOTONIC:Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

.field public static final enum BUILTIN_CLOCK_MONOTONIC_COARSE:Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

.field public static final enum BUILTIN_CLOCK_MONOTONIC_RAW:Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

.field public static final enum BUILTIN_CLOCK_REALTIME:Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

.field public static final enum BUILTIN_CLOCK_REALTIME_COARSE:Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

.field public static final enum BUILTIN_CLOCK_TSC:Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

.field public static final enum BUILTIN_CLOCK_UNKNOWN:Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

.field private static final internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;
    .registers 9

    .line 14
    sget-object v0, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;->BUILTIN_CLOCK_UNKNOWN:Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    sget-object v1, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;->BUILTIN_CLOCK_REALTIME:Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    sget-object v2, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;->BUILTIN_CLOCK_REALTIME_COARSE:Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    sget-object v3, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;->BUILTIN_CLOCK_MONOTONIC:Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    sget-object v4, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;->BUILTIN_CLOCK_MONOTONIC_COARSE:Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    sget-object v5, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;->BUILTIN_CLOCK_MONOTONIC_RAW:Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    sget-object v6, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;->BUILTIN_CLOCK_BOOTTIME:Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    sget-object v7, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;->BUILTIN_CLOCK_TSC:Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    sget-object v8, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;->BUILTIN_CLOCK_MAX_ID:Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    filled-new-array/range {v0 .. v8}, [Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 19
    new-instance v0, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    const-string v1, "BUILTIN_CLOCK_UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;->BUILTIN_CLOCK_UNKNOWN:Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    .line 23
    new-instance v0, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    const-string v1, "BUILTIN_CLOCK_REALTIME"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;->BUILTIN_CLOCK_REALTIME:Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    .line 27
    new-instance v0, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    const-string v1, "BUILTIN_CLOCK_REALTIME_COARSE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;->BUILTIN_CLOCK_REALTIME_COARSE:Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    .line 31
    new-instance v0, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    const-string v1, "BUILTIN_CLOCK_MONOTONIC"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;->BUILTIN_CLOCK_MONOTONIC:Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    .line 35
    new-instance v0, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    const-string v1, "BUILTIN_CLOCK_MONOTONIC_COARSE"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;->BUILTIN_CLOCK_MONOTONIC_COARSE:Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    .line 39
    new-instance v0, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    const-string v1, "BUILTIN_CLOCK_MONOTONIC_RAW"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;->BUILTIN_CLOCK_MONOTONIC_RAW:Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    .line 43
    new-instance v0, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    const-string v1, "BUILTIN_CLOCK_BOOTTIME"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;->BUILTIN_CLOCK_BOOTTIME:Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    .line 47
    new-instance v0, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    const/4 v1, 0x7

    const/16 v2, 0x9

    const-string v3, "BUILTIN_CLOCK_TSC"

    invoke-direct {v0, v3, v1, v2}, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;->BUILTIN_CLOCK_TSC:Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    .line 51
    new-instance v0, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    const/16 v1, 0x8

    const/16 v2, 0x3f

    const-string v3, "BUILTIN_CLOCK_MAX_ID"

    invoke-direct {v0, v3, v1, v2}, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;->BUILTIN_CLOCK_MAX_ID:Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    .line 14
    invoke-static {}, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;->$values()[Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    move-result-object v0

    sput-object v0, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;->$VALUES:[Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    .line 127
    new-instance v0, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock$1;

    invoke-direct {v0}, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock$1;-><init>()V

    sput-object v0, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 151
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 152
    iput p3, p0, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;->value:I

    return-void
.end method

.method public static forNumber(I)Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;
    .registers 2

    const/16 v0, 0x9

    if-eq p0, v0, :cond_25

    const/16 v0, 0x3f

    if-eq p0, v0, :cond_22

    packed-switch p0, :pswitch_data_28

    const/4 p0, 0x0

    return-object p0

    .line 115
    :pswitch_d
    sget-object p0, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;->BUILTIN_CLOCK_BOOTTIME:Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    return-object p0

    .line 114
    :pswitch_10
    sget-object p0, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;->BUILTIN_CLOCK_MONOTONIC_RAW:Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    return-object p0

    .line 113
    :pswitch_13
    sget-object p0, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;->BUILTIN_CLOCK_MONOTONIC_COARSE:Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    return-object p0

    .line 112
    :pswitch_16
    sget-object p0, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;->BUILTIN_CLOCK_MONOTONIC:Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    return-object p0

    .line 111
    :pswitch_19
    sget-object p0, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;->BUILTIN_CLOCK_REALTIME_COARSE:Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    return-object p0

    .line 110
    :pswitch_1c
    sget-object p0, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;->BUILTIN_CLOCK_REALTIME:Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    return-object p0

    .line 109
    :pswitch_1f
    sget-object p0, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;->BUILTIN_CLOCK_UNKNOWN:Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    return-object p0

    .line 117
    :cond_22
    sget-object p0, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;->BUILTIN_CLOCK_MAX_ID:Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    return-object p0

    .line 116
    :cond_25
    sget-object p0, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;->BUILTIN_CLOCK_TSC:Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    return-object p0

    :pswitch_data_28
    .packed-switch 0x0
        :pswitch_1f
        :pswitch_1c
        :pswitch_19
        :pswitch_16
        :pswitch_13
        :pswitch_10
        :pswitch_d
    .end packed-switch
.end method

.method public static internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;
    .registers 1

    .line 137
    sget-object v0, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock$BuiltinClockVerifier;->INSTANCE:Lcom/google/protobuf/Internal$EnumVerifier;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;
    .registers 2

    .line 14
    const-class v0, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    return-object p0
.end method

.method public static values()[Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;
    .registers 1

    .line 14
    sget-object v0, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;->$VALUES:[Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    invoke-virtual {v0}, [Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;

    return-object v0
.end method
