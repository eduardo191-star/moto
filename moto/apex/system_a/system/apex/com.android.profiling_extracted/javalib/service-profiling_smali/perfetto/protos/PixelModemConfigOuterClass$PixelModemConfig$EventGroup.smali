.class public final enum Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;
.super Ljava/lang/Enum;
.source "PixelModemConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/Internal$EnumLite;


# static fields
.field private static final synthetic $VALUES:[Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;

.field public static final enum EVENT_GROUP_HIGH_AND_LOW_BANDWIDTH:Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;

.field public static final enum EVENT_GROUP_LOW_BANDWIDTH:Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;

.field public static final enum EVENT_GROUP_UNKNOWN:Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;

.field private static final internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;
    .registers 3

    .line 107
    sget-object v0, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;->EVENT_GROUP_UNKNOWN:Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;

    sget-object v1, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;->EVENT_GROUP_LOW_BANDWIDTH:Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;

    sget-object v2, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;->EVENT_GROUP_HIGH_AND_LOW_BANDWIDTH:Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;

    filled-new-array {v0, v1, v2}, [Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 112
    new-instance v0, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;

    const-string v1, "EVENT_GROUP_UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;->EVENT_GROUP_UNKNOWN:Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;

    .line 120
    new-instance v0, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;

    const-string v1, "EVENT_GROUP_LOW_BANDWIDTH"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;->EVENT_GROUP_LOW_BANDWIDTH:Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;

    .line 128
    new-instance v0, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;

    const-string v1, "EVENT_GROUP_HIGH_AND_LOW_BANDWIDTH"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;->EVENT_GROUP_HIGH_AND_LOW_BANDWIDTH:Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;

    .line 107
    invoke-static {}, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;->$values()[Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;

    move-result-object v0

    sput-object v0, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;->$VALUES:[Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;

    .line 182
    new-instance v0, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup$1;

    invoke-direct {v0}, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup$1;-><init>()V

    sput-object v0, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 206
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 207
    iput p3, p0, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;->value:I

    return-void
.end method

.method public static forNumber(I)Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;
    .registers 2

    if-eqz p0, :cond_10

    const/4 v0, 0x1

    if-eq p0, v0, :cond_d

    const/4 v0, 0x2

    if-eq p0, v0, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 172
    :cond_a
    sget-object p0, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;->EVENT_GROUP_HIGH_AND_LOW_BANDWIDTH:Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;

    return-object p0

    .line 171
    :cond_d
    sget-object p0, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;->EVENT_GROUP_LOW_BANDWIDTH:Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;

    return-object p0

    .line 170
    :cond_10
    sget-object p0, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;->EVENT_GROUP_UNKNOWN:Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;

    return-object p0
.end method

.method public static internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;
    .registers 1

    .line 192
    sget-object v0, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup$EventGroupVerifier;->INSTANCE:Lcom/google/protobuf/Internal$EnumVerifier;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;
    .registers 2

    .line 107
    const-class v0, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;

    return-object p0
.end method

.method public static values()[Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;
    .registers 1

    .line 107
    sget-object v0, Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;->$VALUES:[Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;

    invoke-virtual {v0}, [Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lperfetto/protos/PixelModemConfigOuterClass$PixelModemConfig$EventGroup;

    return-object v0
.end method
