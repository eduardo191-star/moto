.class public final Lcom/android/server/bluetooth/HiddenApiListener;
.super Ljava/lang/Object;
.source "AutoOnFeature.kt"


# annotations
.annotation build Lcom/android/bluetooth/x/androidx/annotation/VisibleForTesting;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/bluetooth/HiddenApiListener$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/android/server/bluetooth/HiddenApiListener$Companion;

.field private static listener:Lcom/android/server/bluetooth/HiddenApiListener;


# instance fields
.field private final context:Landroid/content/Context;

.field private featureState:I

.field private final handler:Landroid/os/Handler;

.field private final observer:Lcom/android/server/bluetooth/HiddenApiListener$observer$1;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 0
    new-instance v0, Lcom/android/server/bluetooth/HiddenApiListener$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/server/bluetooth/HiddenApiListener$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/android/server/bluetooth/HiddenApiListener;->Companion:Lcom/android/server/bluetooth/HiddenApiListener$Companion;

    return-void
.end method

.method private constructor <init>(Landroid/os/Looper;Landroid/content/Context;Lcom/android/server/bluetooth/BluetoothAdapterState;Lkotlin/jvm/functions/Function0;)V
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

    .line 297
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 301
    iput-object p2, p0, Lcom/android/server/bluetooth/HiddenApiListener;->context:Landroid/content/Context;

    .line 320
    new-instance v5, Landroid/os/Handler;

    invoke-direct {v5, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v5, p0, Lcom/android/server/bluetooth/HiddenApiListener;->handler:Landroid/os/Handler;

    .line 323
    new-instance v6, Lcom/android/server/bluetooth/HiddenApiListener$observer$1;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/android/server/bluetooth/HiddenApiListener$observer$1;-><init>(Lcom/android/server/bluetooth/HiddenApiListener;Landroid/os/Looper;Lcom/android/server/bluetooth/BluetoothAdapterState;Lkotlin/jvm/functions/Function0;Landroid/os/Handler;)V

    iput-object v6, p0, Lcom/android/server/bluetooth/HiddenApiListener;->observer:Lcom/android/server/bluetooth/HiddenApiListener$observer$1;

    .line 353
    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-static {}, Lcom/android/server/bluetooth/AutoOnFeature;->getUSER_SETTINGS_KEY()Ljava/lang/String;

    move-result-object p3

    const/4 p4, -0x1

    invoke-static {p1, p3, p4}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/android/server/bluetooth/HiddenApiListener;->featureState:I

    .line 358
    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 359
    invoke-static {}, Lcom/android/server/bluetooth/AutoOnFeature;->getUSER_SETTINGS_KEY()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const/4 p2, 0x0

    .line 358
    invoke-virtual {p0, p1, p2, v6}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    return-void
.end method

.method public synthetic constructor <init>(Landroid/os/Looper;Landroid/content/Context;Lcom/android/server/bluetooth/BluetoothAdapterState;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 6

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/bluetooth/HiddenApiListener;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/android/server/bluetooth/BluetoothAdapterState;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method public static final synthetic access$getContext$p(Lcom/android/server/bluetooth/HiddenApiListener;)Landroid/content/Context;
    .registers 1

    .line 297
    iget-object p0, p0, Lcom/android/server/bluetooth/HiddenApiListener;->context:Landroid/content/Context;

    return-object p0
.end method

.method public static final synthetic access$getFeatureState$p(Lcom/android/server/bluetooth/HiddenApiListener;)I
    .registers 1

    .line 297
    iget p0, p0, Lcom/android/server/bluetooth/HiddenApiListener;->featureState:I

    return p0
.end method

.method public static final synthetic access$getListener$cp()Lcom/android/server/bluetooth/HiddenApiListener;
    .registers 1

    .line 297
    sget-object v0, Lcom/android/server/bluetooth/HiddenApiListener;->listener:Lcom/android/server/bluetooth/HiddenApiListener;

    return-object v0
.end method

.method public static final synthetic access$setFeatureState$p(Lcom/android/server/bluetooth/HiddenApiListener;I)V
    .registers 2

    .line 297
    iput p1, p0, Lcom/android/server/bluetooth/HiddenApiListener;->featureState:I

    return-void
.end method

.method public static final synthetic access$setListener$cp(Lcom/android/server/bluetooth/HiddenApiListener;)V
    .registers 1

    .line 297
    sput-object p0, Lcom/android/server/bluetooth/HiddenApiListener;->listener:Lcom/android/server/bluetooth/HiddenApiListener;

    return-void
.end method


# virtual methods
.method public final remove$vendor__mediatek__proprietary__packages__modules__Bluetooth__service__android_common_apex33__service_bluetooth()V
    .registers 3
    .annotation build Lcom/android/bluetooth/x/androidx/annotation/VisibleForTesting;
    .end annotation

    .line 367
    iget-object v0, p0, Lcom/android/server/bluetooth/HiddenApiListener;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/bluetooth/HiddenApiListener;->observer:Lcom/android/server/bluetooth/HiddenApiListener$observer$1;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 368
    iget-object p0, p0, Lcom/android/server/bluetooth/HiddenApiListener;->handler:Landroid/os/Handler;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method
