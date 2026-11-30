.class public final Lcom/android/server/bluetooth/AutoOnFeature$resetAutoOnTimerForUser$receiver$1;
.super Landroid/content/BroadcastReceiver;
.source "AutoOnFeature.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/bluetooth/AutoOnFeature;->resetAutoOnTimerForUser(Landroid/os/Looper;Landroid/content/Context;Lcom/android/server/bluetooth/BluetoothAdapterState;Lkotlin/jvm/functions/Function0;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $callback_on:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $context:Landroid/content/Context;

.field final synthetic $looper:Landroid/os/Looper;

.field final synthetic $state:Lcom/android/server/bluetooth/BluetoothAdapterState;


# direct methods
.method constructor <init>(Landroid/os/Looper;Landroid/content/Context;Lcom/android/server/bluetooth/BluetoothAdapterState;Lkotlin/jvm/functions/Function0;)V
    .registers 5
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

    iput-object p1, p0, Lcom/android/server/bluetooth/AutoOnFeature$resetAutoOnTimerForUser$receiver$1;->$looper:Landroid/os/Looper;

    iput-object p2, p0, Lcom/android/server/bluetooth/AutoOnFeature$resetAutoOnTimerForUser$receiver$1;->$context:Landroid/content/Context;

    iput-object p3, p0, Lcom/android/server/bluetooth/AutoOnFeature$resetAutoOnTimerForUser$receiver$1;->$state:Lcom/android/server/bluetooth/BluetoothAdapterState;

    iput-object p4, p0, Lcom/android/server/bluetooth/AutoOnFeature$resetAutoOnTimerForUser$receiver$1;->$callback_on:Lkotlin/jvm/functions/Function0;

    .line 80
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "intent"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 82
    sget-object p1, Lcom/android/server/bluetooth/Log;->Companion:Lcom/android/server/bluetooth/Log$Companion;

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Received "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " that trigger a new alarm scheduling"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "AutoOnFeature"

    invoke-virtual {p1, v0, p2}, Lcom/android/server/bluetooth/Log$Companion;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    invoke-static {}, Lcom/android/server/bluetooth/AutoOnFeature;->pause()V

    .line 84
    iget-object p1, p0, Lcom/android/server/bluetooth/AutoOnFeature$resetAutoOnTimerForUser$receiver$1;->$looper:Landroid/os/Looper;

    iget-object p2, p0, Lcom/android/server/bluetooth/AutoOnFeature$resetAutoOnTimerForUser$receiver$1;->$context:Landroid/content/Context;

    iget-object v0, p0, Lcom/android/server/bluetooth/AutoOnFeature$resetAutoOnTimerForUser$receiver$1;->$state:Lcom/android/server/bluetooth/BluetoothAdapterState;

    iget-object p0, p0, Lcom/android/server/bluetooth/AutoOnFeature$resetAutoOnTimerForUser$receiver$1;->$callback_on:Lkotlin/jvm/functions/Function0;

    invoke-static {p1, p2, v0, p0}, Lcom/android/server/bluetooth/AutoOnFeature;->resetAutoOnTimerForUser(Landroid/os/Looper;Landroid/content/Context;Lcom/android/server/bluetooth/BluetoothAdapterState;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method
