.class public final enum Lcom/android/server/art/proto/PreRebootStats$FailureReason;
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
    name = "FailureReason"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/server/art/proto/PreRebootStats$FailureReason;",
        ">;",
        "Lcom/android/server/art/jarjar/com/google/protobuf/Internal$EnumLite;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/art/proto/PreRebootStats$FailureReason;

.field public static final enum FAILURE_CHROOT_SETUP:Lcom/android/server/art/proto/PreRebootStats$FailureReason;

.field public static final enum FAILURE_CLASS_LOADER:Lcom/android/server/art/proto/PreRebootStats$FailureReason;

.field public static final enum FAILURE_UNSPECIFIED:Lcom/android/server/art/proto/PreRebootStats$FailureReason;

.field public static final enum FAILURE_UPDATE_ENGINE:Lcom/android/server/art/proto/PreRebootStats$FailureReason;

.field public static final enum UNRECOGNIZED:Lcom/android/server/art/proto/PreRebootStats$FailureReason;

.field private static final internalValueMap:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$EnumLiteMap;


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Lcom/android/server/art/proto/PreRebootStats$FailureReason;
    .registers 5

    .line 308
    sget-object v0, Lcom/android/server/art/proto/PreRebootStats$FailureReason;->FAILURE_UNSPECIFIED:Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    sget-object v1, Lcom/android/server/art/proto/PreRebootStats$FailureReason;->FAILURE_UPDATE_ENGINE:Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    sget-object v2, Lcom/android/server/art/proto/PreRebootStats$FailureReason;->FAILURE_CHROOT_SETUP:Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    sget-object v3, Lcom/android/server/art/proto/PreRebootStats$FailureReason;->FAILURE_CLASS_LOADER:Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    sget-object v4, Lcom/android/server/art/proto/PreRebootStats$FailureReason;->UNRECOGNIZED:Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 317
    new-instance v0, Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    const-string v1, "FAILURE_UNSPECIFIED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/art/proto/PreRebootStats$FailureReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/art/proto/PreRebootStats$FailureReason;->FAILURE_UNSPECIFIED:Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    .line 325
    new-instance v0, Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    const-string v1, "FAILURE_UPDATE_ENGINE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/art/proto/PreRebootStats$FailureReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/art/proto/PreRebootStats$FailureReason;->FAILURE_UPDATE_ENGINE:Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    .line 333
    new-instance v0, Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    const-string v1, "FAILURE_CHROOT_SETUP"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/art/proto/PreRebootStats$FailureReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/art/proto/PreRebootStats$FailureReason;->FAILURE_CHROOT_SETUP:Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    .line 341
    new-instance v0, Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    const-string v1, "FAILURE_CLASS_LOADER"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/art/proto/PreRebootStats$FailureReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/art/proto/PreRebootStats$FailureReason;->FAILURE_CLASS_LOADER:Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    .line 342
    new-instance v0, Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    const/4 v1, 0x4

    const/4 v2, -0x1

    const-string v3, "UNRECOGNIZED"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/server/art/proto/PreRebootStats$FailureReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/art/proto/PreRebootStats$FailureReason;->UNRECOGNIZED:Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    .line 308
    invoke-static {}, Lcom/android/server/art/proto/PreRebootStats$FailureReason;->$values()[Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    move-result-object v0

    sput-object v0, Lcom/android/server/art/proto/PreRebootStats$FailureReason;->$VALUES:[Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    .line 413
    new-instance v0, Lcom/android/server/art/proto/PreRebootStats$FailureReason$1;

    invoke-direct {v0}, Lcom/android/server/art/proto/PreRebootStats$FailureReason$1;-><init>()V

    sput-object v0, Lcom/android/server/art/proto/PreRebootStats$FailureReason;->internalValueMap:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 437
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 438
    iput p3, p0, Lcom/android/server/art/proto/PreRebootStats$FailureReason;->value:I

    return-void
.end method

.method public static forNumber(I)Lcom/android/server/art/proto/PreRebootStats$FailureReason;
    .registers 2

    if-eqz p0, :cond_16

    const/4 v0, 0x1

    if-eq p0, v0, :cond_13

    const/4 v0, 0x2

    if-eq p0, v0, :cond_10

    const/4 v0, 0x3

    if-eq p0, v0, :cond_d

    const/4 p0, 0x0

    return-object p0

    .line 403
    :cond_d
    sget-object p0, Lcom/android/server/art/proto/PreRebootStats$FailureReason;->FAILURE_CLASS_LOADER:Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    return-object p0

    .line 402
    :cond_10
    sget-object p0, Lcom/android/server/art/proto/PreRebootStats$FailureReason;->FAILURE_CHROOT_SETUP:Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    return-object p0

    .line 401
    :cond_13
    sget-object p0, Lcom/android/server/art/proto/PreRebootStats$FailureReason;->FAILURE_UPDATE_ENGINE:Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    return-object p0

    .line 400
    :cond_16
    sget-object p0, Lcom/android/server/art/proto/PreRebootStats$FailureReason;->FAILURE_UNSPECIFIED:Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/art/proto/PreRebootStats$FailureReason;
    .registers 2

    .line 308
    const-class v0, Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    return-object p0
.end method

.method public static values()[Lcom/android/server/art/proto/PreRebootStats$FailureReason;
    .registers 1

    .line 308
    sget-object v0, Lcom/android/server/art/proto/PreRebootStats$FailureReason;->$VALUES:[Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    invoke-virtual {v0}, [Lcom/android/server/art/proto/PreRebootStats$FailureReason;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    return-object v0
.end method


# virtual methods
.method public final getNumber()I
    .registers 2

    .line 381
    sget-object v0, Lcom/android/server/art/proto/PreRebootStats$FailureReason;->UNRECOGNIZED:Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    if-eq p0, v0, :cond_7

    .line 385
    iget p0, p0, Lcom/android/server/art/proto/PreRebootStats$FailureReason;->value:I

    return p0

    .line 382
    :cond_7
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Can\'t get the number of an unknown enum value."

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
