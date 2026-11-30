.class public final enum Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;
.super Ljava/lang/Enum;
.source "ProcessStatsConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/Internal$EnumLite;


# static fields
.field private static final synthetic $VALUES:[Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;

.field public static final enum DISABLE_INITIAL_DUMP:Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;

.field public static final enum DISABLE_ON_DEMAND:Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;

.field public static final enum QUIRKS_UNSPECIFIED:Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;

.field private static final internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;
    .registers 3

    .line 228
    sget-object v0, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;->QUIRKS_UNSPECIFIED:Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;

    sget-object v1, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;->DISABLE_INITIAL_DUMP:Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;

    sget-object v2, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;->DISABLE_ON_DEMAND:Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;

    filled-new-array {v0, v1, v2}, [Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 233
    new-instance v0, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;

    const-string v1, "QUIRKS_UNSPECIFIED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;->QUIRKS_UNSPECIFIED:Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;

    .line 243
    new-instance v0, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;

    const-string v1, "DISABLE_INITIAL_DUMP"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;->DISABLE_INITIAL_DUMP:Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;

    .line 248
    new-instance v0, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;

    const-string v1, "DISABLE_ON_DEMAND"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;->DISABLE_ON_DEMAND:Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;

    .line 228
    invoke-static {}, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;->$values()[Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;

    move-result-object v0

    sput-object v0, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;->$VALUES:[Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;

    .line 300
    new-instance v0, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks$1;

    invoke-direct {v0}, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks$1;-><init>()V

    sput-object v0, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 324
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 325
    iput p3, p0, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;->value:I

    return-void
.end method

.method public static forNumber(I)Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;
    .registers 2

    if-eqz p0, :cond_10

    const/4 v0, 0x1

    if-eq p0, v0, :cond_d

    const/4 v0, 0x2

    if-eq p0, v0, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 290
    :cond_a
    sget-object p0, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;->DISABLE_ON_DEMAND:Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;

    return-object p0

    .line 289
    :cond_d
    sget-object p0, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;->DISABLE_INITIAL_DUMP:Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;

    return-object p0

    .line 288
    :cond_10
    sget-object p0, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;->QUIRKS_UNSPECIFIED:Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;

    return-object p0
.end method

.method public static internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;
    .registers 1

    .line 310
    sget-object v0, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks$QuirksVerifier;->INSTANCE:Lcom/google/protobuf/Internal$EnumVerifier;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;
    .registers 2

    .line 228
    const-class v0, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;

    return-object p0
.end method

.method public static values()[Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;
    .registers 1

    .line 228
    sget-object v0, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;->$VALUES:[Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;

    invoke-virtual {v0}, [Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Quirks;

    return-object v0
.end method
