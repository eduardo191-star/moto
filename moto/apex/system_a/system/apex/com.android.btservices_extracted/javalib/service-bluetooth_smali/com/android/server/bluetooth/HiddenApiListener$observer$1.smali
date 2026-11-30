.class public final Lcom/android/server/bluetooth/HiddenApiListener$observer$1;
.super Landroid/database/ContentObserver;
.source "AutoOnFeature.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/bluetooth/HiddenApiListener;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/android/server/bluetooth/BluetoothAdapterState;Lkotlin/jvm/functions/Function0;)V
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

.field final synthetic $looper:Landroid/os/Looper;

.field final synthetic $state:Lcom/android/server/bluetooth/BluetoothAdapterState;

.field final synthetic this$0:Lcom/android/server/bluetooth/HiddenApiListener;


# direct methods
.method constructor <init>(Lcom/android/server/bluetooth/HiddenApiListener;Landroid/os/Looper;Lcom/android/server/bluetooth/BluetoothAdapterState;Lkotlin/jvm/functions/Function0;Landroid/os/Handler;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/bluetooth/HiddenApiListener;",
            "Landroid/os/Looper;",
            "Lcom/android/server/bluetooth/BluetoothAdapterState;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Landroid/os/Handler;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/android/server/bluetooth/HiddenApiListener$observer$1;->this$0:Lcom/android/server/bluetooth/HiddenApiListener;

    iput-object p2, p0, Lcom/android/server/bluetooth/HiddenApiListener$observer$1;->$looper:Landroid/os/Looper;

    iput-object p3, p0, Lcom/android/server/bluetooth/HiddenApiListener$observer$1;->$state:Lcom/android/server/bluetooth/BluetoothAdapterState;

    iput-object p4, p0, Lcom/android/server/bluetooth/HiddenApiListener$observer$1;->$callback_on:Lkotlin/jvm/functions/Function0;

    .line 323
    invoke-direct {p0, p5}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 7

    .line 325
    iget-object p1, p0, Lcom/android/server/bluetooth/HiddenApiListener$observer$1;->this$0:Lcom/android/server/bluetooth/HiddenApiListener;

    # getter for: Lcom/android/server/bluetooth/HiddenApiListener;->featureState:I
    invoke-static {p1}, Lcom/android/server/bluetooth/HiddenApiListener;->access$getFeatureState$p(Lcom/android/server/bluetooth/HiddenApiListener;)I

    move-result p1

    .line 327
    iget-object v0, p0, Lcom/android/server/bluetooth/HiddenApiListener$observer$1;->this$0:Lcom/android/server/bluetooth/HiddenApiListener;

    # getter for: Lcom/android/server/bluetooth/HiddenApiListener;->context:Landroid/content/Context;
    invoke-static {v0}, Lcom/android/server/bluetooth/HiddenApiListener;->access$getContext$p(Lcom/android/server/bluetooth/HiddenApiListener;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {}, Lcom/android/server/bluetooth/AutoOnFeature;->getUSER_SETTINGS_KEY()Ljava/lang/String;

    move-result-object v1

    const/4 v2, -0x1

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 328
    iget-object v1, p0, Lcom/android/server/bluetooth/HiddenApiListener$observer$1;->this$0:Lcom/android/server/bluetooth/HiddenApiListener;

    invoke-static {v1, v0}, Lcom/android/server/bluetooth/HiddenApiListener;->access$setFeatureState$p(Lcom/android/server/bluetooth/HiddenApiListener;I)V

    .line 330
    const-string v1, "AutoOnFeature"

    if-ne p1, v0, :cond_39

    .line 331
    sget-object p0, Lcom/android/server/bluetooth/Log;->Companion:Lcom/android/server/bluetooth/Log$Companion;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HiddenApi: State is unchanged: "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcom/android/server/bluetooth/Log$Companion;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_39
    if-ne p1, v2, :cond_52

    .line 336
    sget-object p0, Lcom/android/server/bluetooth/Log;->Companion:Lcom/android/server/bluetooth/Log$Companion;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HiddenApi: Feature default state got setup to "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcom/android/server/bluetooth/Log$Companion;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 340
    :cond_52
    sget-object v2, Lcom/android/server/bluetooth/Log;->Companion:Lcom/android/server/bluetooth/Log$Companion;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "HiddenApi: Feature state change from "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " to "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, v1, p1}, Lcom/android/server/bluetooth/Log$Companion;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 342
    const-string p1, "bluetooth.value_auto_on_hidden_usage"

    invoke-static {p1}, Lcom/android/bluetooth/x/com/android/modules/expresslog/Counter;->logIncrement(Ljava/lang/String;)V

    const/4 p1, 0x1

    if-ne v0, p1, :cond_7b

    .line 344
    const-string p1, "bluetooth.value_auto_on_enabled"

    goto :goto_7d

    .line 345
    :cond_7b
    const-string p1, "bluetooth.value_auto_on_disabled"

    .line 343
    :goto_7d
    invoke-static {p1}, Lcom/android/bluetooth/x/com/android/modules/expresslog/Counter;->logIncrement(Ljava/lang/String;)V

    .line 348
    iget-object p1, p0, Lcom/android/server/bluetooth/HiddenApiListener$observer$1;->$looper:Landroid/os/Looper;

    iget-object v0, p0, Lcom/android/server/bluetooth/HiddenApiListener$observer$1;->this$0:Lcom/android/server/bluetooth/HiddenApiListener;

    # getter for: Lcom/android/server/bluetooth/HiddenApiListener;->context:Landroid/content/Context;
    invoke-static {v0}, Lcom/android/server/bluetooth/HiddenApiListener;->access$getContext$p(Lcom/android/server/bluetooth/HiddenApiListener;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/bluetooth/HiddenApiListener$observer$1;->$state:Lcom/android/server/bluetooth/BluetoothAdapterState;

    iget-object p0, p0, Lcom/android/server/bluetooth/HiddenApiListener$observer$1;->$callback_on:Lkotlin/jvm/functions/Function0;

    invoke-static {p1, v0, v1, p0}, Lcom/android/server/bluetooth/AutoOnFeature;->resetAutoOnTimerForUser(Landroid/os/Looper;Landroid/content/Context;Lcom/android/server/bluetooth/BluetoothAdapterState;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method
