.class public final Lcom/android/server/bluetooth/HiddenApiListener$Companion;
.super Ljava/lang/Object;
.source "AutoOnFeature.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/bluetooth/HiddenApiListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 305
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/bluetooth/HiddenApiListener$Companion;-><init>()V

    return-void
.end method

.method public static synthetic getListener$vendor__mediatek__proprietary__packages__modules__Bluetooth__service__android_common_apex33__service_bluetooth$annotations()V
    .registers 0
    .annotation build Lcom/android/bluetooth/x/androidx/annotation/VisibleForTesting;
    .end annotation

    .line 0
    return-void
.end method


# virtual methods
.method public final getListener$vendor__mediatek__proprietary__packages__modules__Bluetooth__service__android_common_apex33__service_bluetooth()Lcom/android/server/bluetooth/HiddenApiListener;
    .registers 1

    .line 306
    # getter for: Lcom/android/server/bluetooth/HiddenApiListener;->listener:Lcom/android/server/bluetooth/HiddenApiListener;
    invoke-static {}, Lcom/android/server/bluetooth/HiddenApiListener;->access$getListener$cp()Lcom/android/server/bluetooth/HiddenApiListener;

    move-result-object p0

    return-object p0
.end method

.method public final registerUser(Landroid/os/Looper;Landroid/content/Context;Lcom/android/server/bluetooth/BluetoothAdapterState;Lkotlin/jvm/functions/Function0;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Looper;",
            "Landroid/content/Context;",
            "Lcom/android/server/bluetooth/BluetoothAdapterState;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "looper"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "state"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "callback_on"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 315
    invoke-virtual {p0}, Lcom/android/server/bluetooth/HiddenApiListener$Companion;->getListener$vendor__mediatek__proprietary__packages__modules__Bluetooth__service__android_common_apex33__service_bluetooth()Lcom/android/server/bluetooth/HiddenApiListener;

    move-result-object v0

    if-eqz v0, :cond_1d

    invoke-virtual {v0}, Lcom/android/server/bluetooth/HiddenApiListener;->remove$vendor__mediatek__proprietary__packages__modules__Bluetooth__service__android_common_apex33__service_bluetooth()V

    .line 316
    :cond_1d
    new-instance v0, Lcom/android/server/bluetooth/HiddenApiListener;

    const/4 v6, 0x0

    move-object v1, v0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v1 .. v6}, Lcom/android/server/bluetooth/HiddenApiListener;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/android/server/bluetooth/BluetoothAdapterState;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {p0, v0}, Lcom/android/server/bluetooth/HiddenApiListener$Companion;->setListener$vendor__mediatek__proprietary__packages__modules__Bluetooth__service__android_common_apex33__service_bluetooth(Lcom/android/server/bluetooth/HiddenApiListener;)V

    return-void
.end method

.method public final setListener$vendor__mediatek__proprietary__packages__modules__Bluetooth__service__android_common_apex33__service_bluetooth(Lcom/android/server/bluetooth/HiddenApiListener;)V
    .registers 2

    .line 306
    invoke-static {p1}, Lcom/android/server/bluetooth/HiddenApiListener;->access$setListener$cp(Lcom/android/server/bluetooth/HiddenApiListener;)V

    return-void
.end method
