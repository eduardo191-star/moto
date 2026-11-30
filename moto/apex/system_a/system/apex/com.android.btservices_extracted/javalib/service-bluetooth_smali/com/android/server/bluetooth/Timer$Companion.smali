.class public final Lcom/android/server/bluetooth/Timer$Companion;
.super Ljava/lang/Object;
.source "AutoOnFeature.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/bluetooth/Timer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAutoOnFeature.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AutoOnFeature.kt\ncom/android/server/bluetooth/Timer$Companion\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,371:1\n1#2:372\n*E\n"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 193
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/bluetooth/Timer$Companion;-><init>()V

    return-void
.end method

.method public static final synthetic access$resetStorage(Lcom/android/server/bluetooth/Timer$Companion;Landroid/content/ContentResolver;)V
    .registers 2

    .line 193
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/Timer$Companion;->resetStorage(Landroid/content/ContentResolver;)V

    return-void
.end method

.method public static final synthetic access$writeDateToStorage(Lcom/android/server/bluetooth/Timer$Companion;Ljava/time/LocalDateTime;Landroid/content/ContentResolver;)Z
    .registers 3

    .line 193
    invoke-direct {p0, p1, p2}, Lcom/android/server/bluetooth/Timer$Companion;->writeDateToStorage(Ljava/time/LocalDateTime;Landroid/content/ContentResolver;)Z

    move-result p0

    return p0
.end method

.method private final getDateFromStorage(Landroid/content/ContentResolver;)Ljava/time/LocalDateTime;
    .registers 2

    .line 201
    invoke-virtual {p0}, Lcom/android/server/bluetooth/Timer$Companion;->getSTORAGE_KEY$vendor__mediatek__proprietary__packages__modules__Bluetooth__service__android_common_apex33__service_bluetooth()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_f

    .line 202
    invoke-static {p0}, Ljava/time/LocalDateTime;->parse(Ljava/lang/CharSequence;)Ljava/time/LocalDateTime;

    move-result-object p0

    goto :goto_10

    :cond_f
    const/4 p0, 0x0

    :goto_10
    return-object p0
.end method

.method public static synthetic getSTORAGE_KEY$vendor__mediatek__proprietary__packages__modules__Bluetooth__service__android_common_apex33__service_bluetooth$annotations()V
    .registers 0
    .annotation build Lcom/android/bluetooth/x/androidx/annotation/VisibleForTesting;
    .end annotation

    .line 0
    return-void
.end method

.method private final nextTimeout(Ljava/time/LocalDateTime;)Ljava/time/LocalDateTime;
    .registers 4

    .line 232
    invoke-virtual {p1}, Ljava/time/LocalDateTime;->toLocalDate()Ljava/time/LocalDate;

    move-result-object p0

    const/4 p1, 0x5

    const/4 v0, 0x0

    invoke-static {p1, v0}, Ljava/time/LocalTime;->of(II)Ljava/time/LocalTime;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/time/LocalDateTime;->of(Ljava/time/LocalDate;Ljava/time/LocalTime;)Ljava/time/LocalDateTime;

    move-result-object p0

    const-wide/16 v0, 0x1

    invoke-virtual {p0, v0, v1}, Ljava/time/LocalDateTime;->plusDays(J)Ljava/time/LocalDateTime;

    move-result-object p0

    return-object p0
.end method

.method private final resetStorage(Landroid/content/ContentResolver;)V
    .registers 3

    .line 206
    invoke-virtual {p0}, Lcom/android/server/bluetooth/Timer$Companion;->getSTORAGE_KEY$vendor__mediatek__proprietary__packages__modules__Bluetooth__service__android_common_apex33__service_bluetooth()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p1, p0, v0}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    return-void
.end method

.method private final writeDateToStorage(Ljava/time/LocalDateTime;Landroid/content/ContentResolver;)Z
    .registers 3

    .line 197
    invoke-virtual {p0}, Lcom/android/server/bluetooth/Timer$Companion;->getSTORAGE_KEY$vendor__mediatek__proprietary__packages__modules__Bluetooth__service__android_common_apex33__service_bluetooth()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Ljava/time/LocalDateTime;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p0, p1}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public final getSTORAGE_KEY$vendor__mediatek__proprietary__packages__modules__Bluetooth__service__android_common_apex33__service_bluetooth()Ljava/lang/String;
    .registers 1

    .line 194
    # getter for: Lcom/android/server/bluetooth/Timer;->STORAGE_KEY:Ljava/lang/String;
    invoke-static {}, Lcom/android/server/bluetooth/Timer;->access$getSTORAGE_KEY$cp()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final start(Landroid/os/Looper;Landroid/content/Context;Landroid/content/BroadcastReceiver;Lkotlin/jvm/functions/Function0;)Lcom/android/server/bluetooth/Timer;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Looper;",
            "Landroid/content/Context;",
            "Landroid/content/BroadcastReceiver;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)",
            "Lcom/android/server/bluetooth/Timer;"
        }
    .end annotation

    const-string v0, "looper"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "receiver"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "callback_on"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 215
    invoke-static {}, Ljava/time/LocalDateTime;->now()Ljava/time/LocalDateTime;

    move-result-object v6

    .line 216
    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "getContentResolver(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/android/server/bluetooth/Timer$Companion;->getDateFromStorage(Landroid/content/ContentResolver;)Ljava/time/LocalDateTime;

    move-result-object v0

    if-nez v0, :cond_2e

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, v6}, Lcom/android/server/bluetooth/Timer$Companion;->nextTimeout(Ljava/time/LocalDateTime;)Ljava/time/LocalDateTime;

    move-result-object v0

    :cond_2e
    move-object v7, v0

    .line 218
    sget-object v0, Ljava/time/temporal/ChronoUnit;->NANOS:Ljava/time/temporal/ChronoUnit;

    invoke-virtual {v6, v7, v0}, Ljava/time/LocalDateTime;->until(Ljava/time/temporal/Temporal;Ljava/time/temporal/TemporalUnit;)J

    move-result-wide v2

    sget-object v0, Lkotlin/time/DurationUnit;->NANOSECONDS:Lkotlin/time/DurationUnit;

    invoke-static {v2, v3, v0}, Lkotlin/time/DurationKt;->toDuration(JLkotlin/time/DurationUnit;)J

    move-result-wide v8

    .line 220
    invoke-static {v8, v9}, Lkotlin/time/Duration;->isNegative-impl(J)Z

    move-result v0

    if-eqz v0, :cond_70

    .line 221
    sget-object p1, Lcom/android/server/bluetooth/Log;->Companion:Lcom/android/server/bluetooth/Log$Companion;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Starting now ("

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ") as it was scheduled for "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v0, "AutoOnFeature"

    invoke-virtual {p1, v0, p3}, Lcom/android/server/bluetooth/Log$Companion;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 222
    invoke-interface {p4}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 223
    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/Timer$Companion;->resetStorage(Landroid/content/ContentResolver;)V

    const/4 p0, 0x0

    return-object p0

    .line 227
    :cond_70
    new-instance p0, Lcom/android/server/bluetooth/Timer;

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v10, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v1 .. v10}, Lcom/android/server/bluetooth/Timer;-><init>(Landroid/os/Looper;Landroid/content/Context;Landroid/content/BroadcastReceiver;Lkotlin/jvm/functions/Function0;Ljava/time/LocalDateTime;Ljava/time/LocalDateTime;JLkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object p0
.end method
