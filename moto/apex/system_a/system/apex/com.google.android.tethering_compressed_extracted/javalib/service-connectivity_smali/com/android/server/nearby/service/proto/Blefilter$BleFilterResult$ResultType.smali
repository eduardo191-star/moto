.class public final enum Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;
.super Ljava/lang/Enum;
.source "Blefilter.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/Internal$EnumLite;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ResultType"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType$ResultTypeVerifier;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;",
        ">;",
        "Landroid/net/connectivity/com/google/protobuf/Internal$EnumLite;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;

.field public static final enum RESULT_FAST_PAIR:Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;

.field public static final enum RESULT_NONE:Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;

.field public static final enum RESULT_PRESENCE:Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;

.field private static final internalValueMap:Landroid/net/connectivity/com/google/protobuf/Internal$EnumLiteMap;


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;
    .registers 3

    .line 3773
    sget-object v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;->RESULT_NONE:Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;

    sget-object v1, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;->RESULT_PRESENCE:Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;

    sget-object v2, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;->RESULT_FAST_PAIR:Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;

    filled-new-array {v0, v1, v2}, [Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 3778
    new-instance v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;

    const-string v1, "RESULT_NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;->RESULT_NONE:Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;

    .line 3782
    new-instance v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;

    const-string v1, "RESULT_PRESENCE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;->RESULT_PRESENCE:Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;

    .line 3786
    new-instance v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;

    const-string v1, "RESULT_FAST_PAIR"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;->RESULT_FAST_PAIR:Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;

    .line 3773
    invoke-static {}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;->$values()[Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;

    move-result-object v0

    sput-object v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;->$VALUES:[Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;

    .line 3832
    new-instance v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType$1;

    invoke-direct {v0}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType$1;-><init>()V

    sput-object v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;->internalValueMap:Landroid/net/connectivity/com/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 3857
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 3858
    iput p3, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;->value:I

    return-void
.end method

.method public static forNumber(I)Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;
    .registers 2

    if-eqz p0, :cond_10

    const/4 v0, 0x1

    if-eq p0, v0, :cond_d

    const/4 v0, 0x2

    if-eq p0, v0, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 3822
    :cond_a
    sget-object p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;->RESULT_FAST_PAIR:Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;

    return-object p0

    .line 3821
    :cond_d
    sget-object p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;->RESULT_PRESENCE:Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;

    return-object p0

    .line 3820
    :cond_10
    sget-object p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;->RESULT_NONE:Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;

    return-object p0
.end method

.method public static internalGetVerifier()Landroid/net/connectivity/com/google/protobuf/Internal$EnumVerifier;
    .registers 1

    .line 3842
    sget-object v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType$ResultTypeVerifier;->INSTANCE:Landroid/net/connectivity/com/google/protobuf/Internal$EnumVerifier;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;
    .registers 2

    .line 3773
    const-class v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;

    return-object p0
.end method

.method public static values()[Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;
    .registers 1

    .line 3773
    sget-object v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;->$VALUES:[Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;

    invoke-virtual {v0}, [Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;

    return-object v0
.end method
