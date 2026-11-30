.class public final enum Lcom/android/server/art/proto/PreRebootStats$JobType;
.super Ljava/lang/Enum;
.source "PreRebootStats.java"

# interfaces
.implements Lcom/android/server/art/jarjar/com/google/protobuf/Internal$EnumLite;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/proto/PreRebootStats;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "JobType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/server/art/proto/PreRebootStats$JobType;",
        ">;",
        "Lcom/android/server/art/jarjar/com/google/protobuf/Internal$EnumLite;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/art/proto/PreRebootStats$JobType;

.field public static final enum JOB_TYPE_MAINLINE:Lcom/android/server/art/proto/PreRebootStats$JobType;

.field public static final enum JOB_TYPE_OTA:Lcom/android/server/art/proto/PreRebootStats$JobType;

.field public static final enum JOB_TYPE_UNKNOWN:Lcom/android/server/art/proto/PreRebootStats$JobType;

.field public static final enum UNRECOGNIZED:Lcom/android/server/art/proto/PreRebootStats$JobType;

.field private static final internalValueMap:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$EnumLiteMap;


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Lcom/android/server/art/proto/PreRebootStats$JobType;
    .registers 4

    .line 206
    sget-object v0, Lcom/android/server/art/proto/PreRebootStats$JobType;->JOB_TYPE_UNKNOWN:Lcom/android/server/art/proto/PreRebootStats$JobType;

    sget-object v1, Lcom/android/server/art/proto/PreRebootStats$JobType;->JOB_TYPE_OTA:Lcom/android/server/art/proto/PreRebootStats$JobType;

    sget-object v2, Lcom/android/server/art/proto/PreRebootStats$JobType;->JOB_TYPE_MAINLINE:Lcom/android/server/art/proto/PreRebootStats$JobType;

    sget-object v3, Lcom/android/server/art/proto/PreRebootStats$JobType;->UNRECOGNIZED:Lcom/android/server/art/proto/PreRebootStats$JobType;

    filled-new-array {v0, v1, v2, v3}, [Lcom/android/server/art/proto/PreRebootStats$JobType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 211
    new-instance v0, Lcom/android/server/art/proto/PreRebootStats$JobType;

    const-string v1, "JOB_TYPE_UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/art/proto/PreRebootStats$JobType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/art/proto/PreRebootStats$JobType;->JOB_TYPE_UNKNOWN:Lcom/android/server/art/proto/PreRebootStats$JobType;

    .line 215
    new-instance v0, Lcom/android/server/art/proto/PreRebootStats$JobType;

    const-string v1, "JOB_TYPE_OTA"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/art/proto/PreRebootStats$JobType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/art/proto/PreRebootStats$JobType;->JOB_TYPE_OTA:Lcom/android/server/art/proto/PreRebootStats$JobType;

    .line 219
    new-instance v0, Lcom/android/server/art/proto/PreRebootStats$JobType;

    const-string v1, "JOB_TYPE_MAINLINE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/art/proto/PreRebootStats$JobType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/art/proto/PreRebootStats$JobType;->JOB_TYPE_MAINLINE:Lcom/android/server/art/proto/PreRebootStats$JobType;

    .line 220
    new-instance v0, Lcom/android/server/art/proto/PreRebootStats$JobType;

    const/4 v1, 0x3

    const/4 v2, -0x1

    const-string v3, "UNRECOGNIZED"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/server/art/proto/PreRebootStats$JobType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/art/proto/PreRebootStats$JobType;->UNRECOGNIZED:Lcom/android/server/art/proto/PreRebootStats$JobType;

    .line 206
    invoke-static {}, Lcom/android/server/art/proto/PreRebootStats$JobType;->$values()[Lcom/android/server/art/proto/PreRebootStats$JobType;

    move-result-object v0

    sput-object v0, Lcom/android/server/art/proto/PreRebootStats$JobType;->$VALUES:[Lcom/android/server/art/proto/PreRebootStats$JobType;

    .line 270
    new-instance v0, Lcom/android/server/art/proto/PreRebootStats$JobType$1;

    invoke-direct {v0}, Lcom/android/server/art/proto/PreRebootStats$JobType$1;-><init>()V

    sput-object v0, Lcom/android/server/art/proto/PreRebootStats$JobType;->internalValueMap:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 294
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 295
    iput p3, p0, Lcom/android/server/art/proto/PreRebootStats$JobType;->value:I

    return-void
.end method

.method public static forNumber(I)Lcom/android/server/art/proto/PreRebootStats$JobType;
    .registers 2

    if-eqz p0, :cond_10

    const/4 v0, 0x1

    if-eq p0, v0, :cond_d

    const/4 v0, 0x2

    if-eq p0, v0, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 260
    :cond_a
    sget-object p0, Lcom/android/server/art/proto/PreRebootStats$JobType;->JOB_TYPE_MAINLINE:Lcom/android/server/art/proto/PreRebootStats$JobType;

    return-object p0

    .line 259
    :cond_d
    sget-object p0, Lcom/android/server/art/proto/PreRebootStats$JobType;->JOB_TYPE_OTA:Lcom/android/server/art/proto/PreRebootStats$JobType;

    return-object p0

    .line 258
    :cond_10
    sget-object p0, Lcom/android/server/art/proto/PreRebootStats$JobType;->JOB_TYPE_UNKNOWN:Lcom/android/server/art/proto/PreRebootStats$JobType;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/art/proto/PreRebootStats$JobType;
    .registers 2

    .line 206
    const-class v0, Lcom/android/server/art/proto/PreRebootStats$JobType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/art/proto/PreRebootStats$JobType;

    return-object p0
.end method

.method public static values()[Lcom/android/server/art/proto/PreRebootStats$JobType;
    .registers 1

    .line 206
    sget-object v0, Lcom/android/server/art/proto/PreRebootStats$JobType;->$VALUES:[Lcom/android/server/art/proto/PreRebootStats$JobType;

    invoke-virtual {v0}, [Lcom/android/server/art/proto/PreRebootStats$JobType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/art/proto/PreRebootStats$JobType;

    return-object v0
.end method


# virtual methods
.method public final getNumber()I
    .registers 2

    .line 239
    sget-object v0, Lcom/android/server/art/proto/PreRebootStats$JobType;->UNRECOGNIZED:Lcom/android/server/art/proto/PreRebootStats$JobType;

    if-eq p0, v0, :cond_7

    .line 243
    iget p0, p0, Lcom/android/server/art/proto/PreRebootStats$JobType;->value:I

    return p0

    .line 240
    :cond_7
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Can\'t get the number of an unknown enum value."

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
