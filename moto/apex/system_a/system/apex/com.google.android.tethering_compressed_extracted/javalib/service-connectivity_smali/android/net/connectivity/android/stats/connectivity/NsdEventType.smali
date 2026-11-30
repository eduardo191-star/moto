.class public final enum Landroid/net/connectivity/android/stats/connectivity/NsdEventType;
.super Ljava/lang/Enum;
.source "NsdEventType.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/Internal$EnumLite;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/android/stats/connectivity/NsdEventType$NsdEventTypeVerifier;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Landroid/net/connectivity/android/stats/connectivity/NsdEventType;",
        ">;",
        "Landroid/net/connectivity/com/google/protobuf/Internal$EnumLite;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

.field public static final enum NET_DISCOVER:Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

.field public static final enum NET_REGISTER:Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

.field public static final enum NET_RESOLVE:Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

.field public static final enum NET_SERVICE_INFO_CALLBACK:Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

.field public static final enum NET_UNKNOWN:Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

.field private static final internalValueMap:Landroid/net/connectivity/com/google/protobuf/Internal$EnumLiteMap;


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Landroid/net/connectivity/android/stats/connectivity/NsdEventType;
    .registers 5

    .line 11
    sget-object v0, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->NET_UNKNOWN:Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    sget-object v1, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->NET_REGISTER:Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    sget-object v2, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->NET_DISCOVER:Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    sget-object v3, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->NET_RESOLVE:Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    sget-object v4, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->NET_SERVICE_INFO_CALLBACK:Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    filled-new-array {v0, v1, v2, v3, v4}, [Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 17
    new-instance v0, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    const-string v1, "NET_UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->NET_UNKNOWN:Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    .line 21
    new-instance v0, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    const-string v1, "NET_REGISTER"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->NET_REGISTER:Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    .line 25
    new-instance v0, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    const-string v1, "NET_DISCOVER"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->NET_DISCOVER:Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    .line 29
    new-instance v0, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    const-string v1, "NET_RESOLVE"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->NET_RESOLVE:Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    .line 33
    new-instance v0, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    const-string v1, "NET_SERVICE_INFO_CALLBACK"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v2}, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->NET_SERVICE_INFO_CALLBACK:Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    .line 11
    invoke-static {}, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->$values()[Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->$VALUES:[Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    .line 89
    new-instance v0, Landroid/net/connectivity/android/stats/connectivity/NsdEventType$1;

    invoke-direct {v0}, Landroid/net/connectivity/android/stats/connectivity/NsdEventType$1;-><init>()V

    sput-object v0, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->internalValueMap:Landroid/net/connectivity/com/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 114
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 115
    iput p3, p0, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->value:I

    return-void
.end method

.method public static forNumber(I)Landroid/net/connectivity/android/stats/connectivity/NsdEventType;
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

    .line 79
    :cond_10
    sget-object p0, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->NET_SERVICE_INFO_CALLBACK:Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    return-object p0

    .line 78
    :cond_13
    sget-object p0, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->NET_RESOLVE:Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    return-object p0

    .line 77
    :cond_16
    sget-object p0, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->NET_DISCOVER:Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    return-object p0

    .line 76
    :cond_19
    sget-object p0, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->NET_REGISTER:Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    return-object p0

    .line 75
    :cond_1c
    sget-object p0, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->NET_UNKNOWN:Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    return-object p0
.end method

.method public static internalGetVerifier()Landroid/net/connectivity/com/google/protobuf/Internal$EnumVerifier;
    .registers 1

    .line 99
    sget-object v0, Landroid/net/connectivity/android/stats/connectivity/NsdEventType$NsdEventTypeVerifier;->INSTANCE:Landroid/net/connectivity/com/google/protobuf/Internal$EnumVerifier;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Landroid/net/connectivity/android/stats/connectivity/NsdEventType;
    .registers 2

    .line 11
    const-class v0, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    return-object p0
.end method

.method public static values()[Landroid/net/connectivity/android/stats/connectivity/NsdEventType;
    .registers 1

    .line 11
    sget-object v0, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->$VALUES:[Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    invoke-virtual {v0}, [Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    return-object v0
.end method


# virtual methods
.method public final getNumber()I
    .registers 1

    .line 60
    iget p0, p0, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->value:I

    return p0
.end method
