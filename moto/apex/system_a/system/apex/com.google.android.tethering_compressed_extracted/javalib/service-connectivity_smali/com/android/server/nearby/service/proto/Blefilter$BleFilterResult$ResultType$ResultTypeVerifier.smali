.class final Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType$ResultTypeVerifier;
.super Ljava/lang/Object;
.source "Blefilter.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/Internal$EnumVerifier;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ResultTypeVerifier"
.end annotation


# static fields
.field static final INSTANCE:Landroid/net/connectivity/com/google/protobuf/Internal$EnumVerifier;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 3848
    new-instance v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType$ResultTypeVerifier;

    invoke-direct {v0}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType$ResultTypeVerifier;-><init>()V

    sput-object v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType$ResultTypeVerifier;->INSTANCE:Landroid/net/connectivity/com/google/protobuf/Internal$EnumVerifier;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 3845
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public isInRange(I)Z
    .registers 2

    .line 3851
    invoke-static {p1}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;->forNumber(I)Lcom/android/server/nearby/service/proto/Blefilter$BleFilterResult$ResultType;

    move-result-object p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method
