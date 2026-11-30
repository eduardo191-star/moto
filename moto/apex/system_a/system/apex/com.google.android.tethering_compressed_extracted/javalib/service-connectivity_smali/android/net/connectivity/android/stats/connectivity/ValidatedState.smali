.class public final enum Landroid/net/connectivity/android/stats/connectivity/ValidatedState;
.super Ljava/lang/Enum;
.source "ValidatedState.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/Internal$EnumLite;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/android/stats/connectivity/ValidatedState$ValidatedStateVerifier;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Landroid/net/connectivity/android/stats/connectivity/ValidatedState;",
        ">;",
        "Landroid/net/connectivity/com/google/protobuf/Internal$EnumLite;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Landroid/net/connectivity/android/stats/connectivity/ValidatedState;

.field public static final enum VS_INVALID:Landroid/net/connectivity/android/stats/connectivity/ValidatedState;

.field public static final enum VS_PARTIAL:Landroid/net/connectivity/android/stats/connectivity/ValidatedState;

.field public static final enum VS_PORTAL:Landroid/net/connectivity/android/stats/connectivity/ValidatedState;

.field public static final enum VS_UNKNOWN:Landroid/net/connectivity/android/stats/connectivity/ValidatedState;

.field public static final enum VS_VALID:Landroid/net/connectivity/android/stats/connectivity/ValidatedState;

.field private static final internalValueMap:Landroid/net/connectivity/com/google/protobuf/Internal$EnumLiteMap;


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Landroid/net/connectivity/android/stats/connectivity/ValidatedState;
    .registers 5

    .line 15
    sget-object v0, Landroid/net/connectivity/android/stats/connectivity/ValidatedState;->VS_UNKNOWN:Landroid/net/connectivity/android/stats/connectivity/ValidatedState;

    sget-object v1, Landroid/net/connectivity/android/stats/connectivity/ValidatedState;->VS_VALID:Landroid/net/connectivity/android/stats/connectivity/ValidatedState;

    sget-object v2, Landroid/net/connectivity/android/stats/connectivity/ValidatedState;->VS_INVALID:Landroid/net/connectivity/android/stats/connectivity/ValidatedState;

    sget-object v3, Landroid/net/connectivity/android/stats/connectivity/ValidatedState;->VS_PARTIAL:Landroid/net/connectivity/android/stats/connectivity/ValidatedState;

    sget-object v4, Landroid/net/connectivity/android/stats/connectivity/ValidatedState;->VS_PORTAL:Landroid/net/connectivity/android/stats/connectivity/ValidatedState;

    filled-new-array {v0, v1, v2, v3, v4}, [Landroid/net/connectivity/android/stats/connectivity/ValidatedState;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 21
    new-instance v0, Landroid/net/connectivity/android/stats/connectivity/ValidatedState;

    const-string v1, "VS_UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Landroid/net/connectivity/android/stats/connectivity/ValidatedState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/net/connectivity/android/stats/connectivity/ValidatedState;->VS_UNKNOWN:Landroid/net/connectivity/android/stats/connectivity/ValidatedState;

    .line 25
    new-instance v0, Landroid/net/connectivity/android/stats/connectivity/ValidatedState;

    const-string v1, "VS_VALID"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Landroid/net/connectivity/android/stats/connectivity/ValidatedState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/net/connectivity/android/stats/connectivity/ValidatedState;->VS_VALID:Landroid/net/connectivity/android/stats/connectivity/ValidatedState;

    .line 29
    new-instance v0, Landroid/net/connectivity/android/stats/connectivity/ValidatedState;

    const-string v1, "VS_INVALID"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Landroid/net/connectivity/android/stats/connectivity/ValidatedState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/net/connectivity/android/stats/connectivity/ValidatedState;->VS_INVALID:Landroid/net/connectivity/android/stats/connectivity/ValidatedState;

    .line 33
    new-instance v0, Landroid/net/connectivity/android/stats/connectivity/ValidatedState;

    const-string v1, "VS_PARTIAL"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Landroid/net/connectivity/android/stats/connectivity/ValidatedState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/net/connectivity/android/stats/connectivity/ValidatedState;->VS_PARTIAL:Landroid/net/connectivity/android/stats/connectivity/ValidatedState;

    .line 37
    new-instance v0, Landroid/net/connectivity/android/stats/connectivity/ValidatedState;

    const-string v1, "VS_PORTAL"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v2}, Landroid/net/connectivity/android/stats/connectivity/ValidatedState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/net/connectivity/android/stats/connectivity/ValidatedState;->VS_PORTAL:Landroid/net/connectivity/android/stats/connectivity/ValidatedState;

    .line 15
    invoke-static {}, Landroid/net/connectivity/android/stats/connectivity/ValidatedState;->$values()[Landroid/net/connectivity/android/stats/connectivity/ValidatedState;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/android/stats/connectivity/ValidatedState;->$VALUES:[Landroid/net/connectivity/android/stats/connectivity/ValidatedState;

    .line 93
    new-instance v0, Landroid/net/connectivity/android/stats/connectivity/ValidatedState$1;

    invoke-direct {v0}, Landroid/net/connectivity/android/stats/connectivity/ValidatedState$1;-><init>()V

    sput-object v0, Landroid/net/connectivity/android/stats/connectivity/ValidatedState;->internalValueMap:Landroid/net/connectivity/com/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 118
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 119
    iput p3, p0, Landroid/net/connectivity/android/stats/connectivity/ValidatedState;->value:I

    return-void
.end method

.method public static forNumber(I)Landroid/net/connectivity/android/stats/connectivity/ValidatedState;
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

    .line 83
    :cond_10
    sget-object p0, Landroid/net/connectivity/android/stats/connectivity/ValidatedState;->VS_PORTAL:Landroid/net/connectivity/android/stats/connectivity/ValidatedState;

    return-object p0

    .line 82
    :cond_13
    sget-object p0, Landroid/net/connectivity/android/stats/connectivity/ValidatedState;->VS_PARTIAL:Landroid/net/connectivity/android/stats/connectivity/ValidatedState;

    return-object p0

    .line 81
    :cond_16
    sget-object p0, Landroid/net/connectivity/android/stats/connectivity/ValidatedState;->VS_INVALID:Landroid/net/connectivity/android/stats/connectivity/ValidatedState;

    return-object p0

    .line 80
    :cond_19
    sget-object p0, Landroid/net/connectivity/android/stats/connectivity/ValidatedState;->VS_VALID:Landroid/net/connectivity/android/stats/connectivity/ValidatedState;

    return-object p0

    .line 79
    :cond_1c
    sget-object p0, Landroid/net/connectivity/android/stats/connectivity/ValidatedState;->VS_UNKNOWN:Landroid/net/connectivity/android/stats/connectivity/ValidatedState;

    return-object p0
.end method

.method public static internalGetVerifier()Landroid/net/connectivity/com/google/protobuf/Internal$EnumVerifier;
    .registers 1

    .line 103
    sget-object v0, Landroid/net/connectivity/android/stats/connectivity/ValidatedState$ValidatedStateVerifier;->INSTANCE:Landroid/net/connectivity/com/google/protobuf/Internal$EnumVerifier;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Landroid/net/connectivity/android/stats/connectivity/ValidatedState;
    .registers 2

    .line 15
    const-class v0, Landroid/net/connectivity/android/stats/connectivity/ValidatedState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/android/stats/connectivity/ValidatedState;

    return-object p0
.end method

.method public static values()[Landroid/net/connectivity/android/stats/connectivity/ValidatedState;
    .registers 1

    .line 15
    sget-object v0, Landroid/net/connectivity/android/stats/connectivity/ValidatedState;->$VALUES:[Landroid/net/connectivity/android/stats/connectivity/ValidatedState;

    invoke-virtual {v0}, [Landroid/net/connectivity/android/stats/connectivity/ValidatedState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/net/connectivity/android/stats/connectivity/ValidatedState;

    return-object v0
.end method


# virtual methods
.method public final getNumber()I
    .registers 1

    .line 64
    iget p0, p0, Landroid/net/connectivity/android/stats/connectivity/ValidatedState;->value:I

    return p0
.end method
