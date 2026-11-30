.class final Lcom/android/server/bluetooth/Timer$1;
.super Ljava/lang/Object;
.source "AutoOnFeature.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/bluetooth/Timer;-><init>(Landroid/os/Looper;Landroid/content/Context;Landroid/content/BroadcastReceiver;Lkotlin/jvm/functions/Function0;Ljava/time/LocalDateTime;Ljava/time/LocalDateTime;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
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

.field final synthetic this$0:Lcom/android/server/bluetooth/Timer;


# direct methods
.method constructor <init>(Lcom/android/server/bluetooth/Timer;Lkotlin/jvm/functions/Function0;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/bluetooth/Timer;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 0
    iput-object p1, p0, Lcom/android/server/bluetooth/Timer$1;->this$0:Lcom/android/server/bluetooth/Timer;

    iput-object p2, p0, Lcom/android/server/bluetooth/Timer$1;->$callback_on:Lkotlin/jvm/functions/Function0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 171
    sget-object v0, Lcom/android/server/bluetooth/Log;->Companion:Lcom/android/server/bluetooth/Log$Companion;

    iget-object v1, p0, Lcom/android/server/bluetooth/Timer$1;->this$0:Lcom/android/server/bluetooth/Timer;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "]: Bluetooth restarting now"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AutoOnFeature"

    invoke-virtual {v0, v2, v1}, Lcom/android/server/bluetooth/Log$Companion;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 172
    iget-object v0, p0, Lcom/android/server/bluetooth/Timer$1;->$callback_on:Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 173
    iget-object p0, p0, Lcom/android/server/bluetooth/Timer$1;->this$0:Lcom/android/server/bluetooth/Timer;

    invoke-virtual {p0}, Lcom/android/server/bluetooth/Timer;->cancel$vendor__mediatek__proprietary__packages__modules__Bluetooth__service__android_common_apex33__service_bluetooth()V

    const/4 p0, 0x0

    .line 175
    invoke-static {p0}, Lcom/android/server/bluetooth/AutoOnFeature;->setTimer(Lcom/android/server/bluetooth/Timer;)V

    return-void
.end method
