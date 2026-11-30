.class public final Lcom/android/server/bluetooth/Timer;
.super Ljava/lang/Object;
.source "AutoOnFeature.kt"


# annotations
.annotation build Lcom/android/bluetooth/x/androidx/annotation/VisibleForTesting;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/bluetooth/Timer$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/android/server/bluetooth/Timer$Companion;

.field private static final STORAGE_KEY:Ljava/lang/String;


# instance fields
.field private final context:Landroid/content/Context;

.field private final handler:Landroid/os/Handler;

.field private final now:Ljava/time/LocalDateTime;

.field private final receiver:Landroid/content/BroadcastReceiver;

.field private final target:Ljava/time/LocalDateTime;

.field private final timeToSleep:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/android/server/bluetooth/Timer$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/server/bluetooth/Timer$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/android/server/bluetooth/Timer;->Companion:Lcom/android/server/bluetooth/Timer$Companion;

    .line 194
    const-string v0, "bluetooth_internal_automatic_turn_on_timer"

    sput-object v0, Lcom/android/server/bluetooth/Timer;->STORAGE_KEY:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Landroid/os/Looper;Landroid/content/Context;Landroid/content/BroadcastReceiver;Lkotlin/jvm/functions/Function0;Ljava/time/LocalDateTime;Ljava/time/LocalDateTime;J)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Looper;",
            "Landroid/content/Context;",
            "Landroid/content/BroadcastReceiver;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Ljava/time/LocalDateTime;",
            "Ljava/time/LocalDateTime;",
            "J)V"
        }
    .end annotation

    .line 154
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 158
    iput-object p2, p0, Lcom/android/server/bluetooth/Timer;->context:Landroid/content/Context;

    .line 159
    iput-object p3, p0, Lcom/android/server/bluetooth/Timer;->receiver:Landroid/content/BroadcastReceiver;

    .line 161
    iput-object p5, p0, Lcom/android/server/bluetooth/Timer;->now:Ljava/time/LocalDateTime;

    .line 162
    iput-object p6, p0, Lcom/android/server/bluetooth/Timer;->target:Ljava/time/LocalDateTime;

    .line 163
    iput-wide p7, p0, Lcom/android/server/bluetooth/Timer;->timeToSleep:J

    .line 165
    new-instance p5, Landroid/os/Handler;

    invoke-direct {p5, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p5, p0, Lcom/android/server/bluetooth/Timer;->handler:Landroid/os/Handler;

    .line 168
    sget-object p1, Lcom/android/server/bluetooth/Timer;->Companion:Lcom/android/server/bluetooth/Timer$Companion;

    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "getContentResolver(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    # invokes: Lcom/android/server/bluetooth/Timer$Companion;->writeDateToStorage(Ljava/time/LocalDateTime;Landroid/content/ContentResolver;)Z
    invoke-static {p1, p6, v0}, Lcom/android/server/bluetooth/Timer$Companion;->access$writeDateToStorage(Lcom/android/server/bluetooth/Timer$Companion;Ljava/time/LocalDateTime;Landroid/content/ContentResolver;)Z

    .line 169
    new-instance p1, Lcom/android/server/bluetooth/Timer$1;

    invoke-direct {p1, p0, p4}, Lcom/android/server/bluetooth/Timer$1;-><init>(Lcom/android/server/bluetooth/Timer;Lkotlin/jvm/functions/Function0;)V

    .line 177
    invoke-static {p7, p8}, Lkotlin/time/Duration;->getInWholeMilliseconds-impl(J)J

    move-result-wide p6

    .line 169
    invoke-virtual {p5, p1, p6, p7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 179
    sget-object p1, Lcom/android/server/bluetooth/Log;->Companion:Lcom/android/server/bluetooth/Log$Companion;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string p6, "["

    invoke-virtual {p4, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "]: Scheduling next Bluetooth restart"

    invoke-virtual {p4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p4, "AutoOnFeature"

    invoke-virtual {p1, p4, p0}, Lcom/android/server/bluetooth/Log$Companion;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    new-instance p0, Landroid/content/IntentFilter;

    invoke-direct {p0}, Landroid/content/IntentFilter;-><init>()V

    .line 184
    const-string p1, "android.intent.action.DATE_CHANGED"

    invoke-virtual {p0, p1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 185
    const-string p1, "android.intent.action.TIMEZONE_CHANGED"

    invoke-virtual {p0, p1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 186
    const-string p1, "android.intent.action.TIME_SET"

    invoke-virtual {p0, p1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 187
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    const/4 p1, 0x0

    .line 181
    invoke-virtual {p2, p3, p0, p1, p5}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/os/Looper;Landroid/content/Context;Landroid/content/BroadcastReceiver;Lkotlin/jvm/functions/Function0;Ljava/time/LocalDateTime;Ljava/time/LocalDateTime;JLkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 10

    .line 0
    invoke-direct/range {p0 .. p8}, Lcom/android/server/bluetooth/Timer;-><init>(Landroid/os/Looper;Landroid/content/Context;Landroid/content/BroadcastReceiver;Lkotlin/jvm/functions/Function0;Ljava/time/LocalDateTime;Ljava/time/LocalDateTime;J)V

    return-void
.end method

.method public static final synthetic access$getSTORAGE_KEY$cp()Ljava/lang/String;
    .registers 1

    .line 154
    sget-object v0, Lcom/android/server/bluetooth/Timer;->STORAGE_KEY:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public final cancel$vendor__mediatek__proprietary__packages__modules__Bluetooth__service__android_common_apex33__service_bluetooth()V
    .registers 4
    .annotation build Lcom/android/bluetooth/x/androidx/annotation/VisibleForTesting;
    .end annotation

    .line 245
    sget-object v0, Lcom/android/server/bluetooth/Log;->Companion:Lcom/android/server/bluetooth/Log$Companion;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "]: Cancelling timer"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AutoOnFeature"

    invoke-virtual {v0, v2, v1}, Lcom/android/server/bluetooth/Log$Companion;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 246
    iget-object v0, p0, Lcom/android/server/bluetooth/Timer;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/server/bluetooth/Timer;->receiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 247
    iget-object v0, p0, Lcom/android/server/bluetooth/Timer;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 248
    sget-object v0, Lcom/android/server/bluetooth/Timer;->Companion:Lcom/android/server/bluetooth/Timer$Companion;

    iget-object p0, p0, Lcom/android/server/bluetooth/Timer;->context:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "getContentResolver(...)"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    # invokes: Lcom/android/server/bluetooth/Timer$Companion;->resetStorage(Landroid/content/ContentResolver;)V
    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Timer$Companion;->access$resetStorage(Lcom/android/server/bluetooth/Timer$Companion;Landroid/content/ContentResolver;)V

    return-void
.end method

.method public final pause$vendor__mediatek__proprietary__packages__modules__Bluetooth__service__android_common_apex33__service_bluetooth()V
    .registers 4

    .line 237
    sget-object v0, Lcom/android/server/bluetooth/Log;->Companion:Lcom/android/server/bluetooth/Log$Companion;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "]: Pausing timer"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AutoOnFeature"

    invoke-virtual {v0, v2, v1}, Lcom/android/server/bluetooth/Log$Companion;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 238
    iget-object v0, p0, Lcom/android/server/bluetooth/Timer;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/server/bluetooth/Timer;->receiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 239
    iget-object p0, p0, Lcom/android/server/bluetooth/Timer;->handler:Landroid/os/Handler;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 251
    iget-object v0, p0, Lcom/android/server/bluetooth/Timer;->now:Ljava/time/LocalDateTime;

    iget-object v1, p0, Lcom/android/server/bluetooth/Timer;->target:Ljava/time/LocalDateTime;

    iget-wide v2, p0, Lcom/android/server/bluetooth/Timer;->timeToSleep:J

    invoke-static {v2, v3}, Lkotlin/time/Duration;->toString-impl(J)Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Timer scheduled "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " for target="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " (="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " delay)."

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
