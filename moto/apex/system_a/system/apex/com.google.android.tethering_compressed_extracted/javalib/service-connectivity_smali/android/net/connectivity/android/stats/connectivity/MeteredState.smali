.class public final enum Landroid/net/connectivity/android/stats/connectivity/MeteredState;
.super Ljava/lang/Enum;
.source "MeteredState.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/Internal$EnumLite;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/android/stats/connectivity/MeteredState$MeteredStateVerifier;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Landroid/net/connectivity/android/stats/connectivity/MeteredState;",
        ">;",
        "Landroid/net/connectivity/com/google/protobuf/Internal$EnumLite;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Landroid/net/connectivity/android/stats/connectivity/MeteredState;

.field public static final enum METERED_NO:Landroid/net/connectivity/android/stats/connectivity/MeteredState;

.field public static final enum METERED_TEMPORARILY_UNMETERED:Landroid/net/connectivity/android/stats/connectivity/MeteredState;

.field public static final enum METERED_UNKNOWN:Landroid/net/connectivity/android/stats/connectivity/MeteredState;

.field public static final enum METERED_YES:Landroid/net/connectivity/android/stats/connectivity/MeteredState;

.field private static final internalValueMap:Landroid/net/connectivity/com/google/protobuf/Internal$EnumLiteMap;


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Landroid/net/connectivity/android/stats/connectivity/MeteredState;
    .registers 4

    .line 15
    sget-object v0, Landroid/net/connectivity/android/stats/connectivity/MeteredState;->METERED_UNKNOWN:Landroid/net/connectivity/android/stats/connectivity/MeteredState;

    sget-object v1, Landroid/net/connectivity/android/stats/connectivity/MeteredState;->METERED_NO:Landroid/net/connectivity/android/stats/connectivity/MeteredState;

    sget-object v2, Landroid/net/connectivity/android/stats/connectivity/MeteredState;->METERED_YES:Landroid/net/connectivity/android/stats/connectivity/MeteredState;

    sget-object v3, Landroid/net/connectivity/android/stats/connectivity/MeteredState;->METERED_TEMPORARILY_UNMETERED:Landroid/net/connectivity/android/stats/connectivity/MeteredState;

    filled-new-array {v0, v1, v2, v3}, [Landroid/net/connectivity/android/stats/connectivity/MeteredState;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 21
    new-instance v0, Landroid/net/connectivity/android/stats/connectivity/MeteredState;

    const-string v1, "METERED_UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Landroid/net/connectivity/android/stats/connectivity/MeteredState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/net/connectivity/android/stats/connectivity/MeteredState;->METERED_UNKNOWN:Landroid/net/connectivity/android/stats/connectivity/MeteredState;

    .line 25
    new-instance v0, Landroid/net/connectivity/android/stats/connectivity/MeteredState;

    const-string v1, "METERED_NO"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Landroid/net/connectivity/android/stats/connectivity/MeteredState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/net/connectivity/android/stats/connectivity/MeteredState;->METERED_NO:Landroid/net/connectivity/android/stats/connectivity/MeteredState;

    .line 29
    new-instance v0, Landroid/net/connectivity/android/stats/connectivity/MeteredState;

    const-string v1, "METERED_YES"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Landroid/net/connectivity/android/stats/connectivity/MeteredState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/net/connectivity/android/stats/connectivity/MeteredState;->METERED_YES:Landroid/net/connectivity/android/stats/connectivity/MeteredState;

    .line 33
    new-instance v0, Landroid/net/connectivity/android/stats/connectivity/MeteredState;

    const-string v1, "METERED_TEMPORARILY_UNMETERED"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Landroid/net/connectivity/android/stats/connectivity/MeteredState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/net/connectivity/android/stats/connectivity/MeteredState;->METERED_TEMPORARILY_UNMETERED:Landroid/net/connectivity/android/stats/connectivity/MeteredState;

    .line 15
    invoke-static {}, Landroid/net/connectivity/android/stats/connectivity/MeteredState;->$values()[Landroid/net/connectivity/android/stats/connectivity/MeteredState;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/android/stats/connectivity/MeteredState;->$VALUES:[Landroid/net/connectivity/android/stats/connectivity/MeteredState;

    .line 84
    new-instance v0, Landroid/net/connectivity/android/stats/connectivity/MeteredState$1;

    invoke-direct {v0}, Landroid/net/connectivity/android/stats/connectivity/MeteredState$1;-><init>()V

    sput-object v0, Landroid/net/connectivity/android/stats/connectivity/MeteredState;->internalValueMap:Landroid/net/connectivity/com/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 109
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 110
    iput p3, p0, Landroid/net/connectivity/android/stats/connectivity/MeteredState;->value:I

    return-void
.end method

.method public static forNumber(I)Landroid/net/connectivity/android/stats/connectivity/MeteredState;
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

    .line 74
    :cond_d
    sget-object p0, Landroid/net/connectivity/android/stats/connectivity/MeteredState;->METERED_TEMPORARILY_UNMETERED:Landroid/net/connectivity/android/stats/connectivity/MeteredState;

    return-object p0

    .line 73
    :cond_10
    sget-object p0, Landroid/net/connectivity/android/stats/connectivity/MeteredState;->METERED_YES:Landroid/net/connectivity/android/stats/connectivity/MeteredState;

    return-object p0

    .line 72
    :cond_13
    sget-object p0, Landroid/net/connectivity/android/stats/connectivity/MeteredState;->METERED_NO:Landroid/net/connectivity/android/stats/connectivity/MeteredState;

    return-object p0

    .line 71
    :cond_16
    sget-object p0, Landroid/net/connectivity/android/stats/connectivity/MeteredState;->METERED_UNKNOWN:Landroid/net/connectivity/android/stats/connectivity/MeteredState;

    return-object p0
.end method

.method public static internalGetVerifier()Landroid/net/connectivity/com/google/protobuf/Internal$EnumVerifier;
    .registers 1

    .line 94
    sget-object v0, Landroid/net/connectivity/android/stats/connectivity/MeteredState$MeteredStateVerifier;->INSTANCE:Landroid/net/connectivity/com/google/protobuf/Internal$EnumVerifier;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Landroid/net/connectivity/android/stats/connectivity/MeteredState;
    .registers 2

    .line 15
    const-class v0, Landroid/net/connectivity/android/stats/connectivity/MeteredState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/android/stats/connectivity/MeteredState;

    return-object p0
.end method

.method public static values()[Landroid/net/connectivity/android/stats/connectivity/MeteredState;
    .registers 1

    .line 15
    sget-object v0, Landroid/net/connectivity/android/stats/connectivity/MeteredState;->$VALUES:[Landroid/net/connectivity/android/stats/connectivity/MeteredState;

    invoke-virtual {v0}, [Landroid/net/connectivity/android/stats/connectivity/MeteredState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/net/connectivity/android/stats/connectivity/MeteredState;

    return-object v0
.end method


# virtual methods
.method public final getNumber()I
    .registers 1

    .line 56
    iget p0, p0, Landroid/net/connectivity/android/stats/connectivity/MeteredState;->value:I

    return p0
.end method
