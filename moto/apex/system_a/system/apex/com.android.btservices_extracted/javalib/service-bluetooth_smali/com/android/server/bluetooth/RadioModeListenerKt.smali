.class public final Lcom/android/server/bluetooth/RadioModeListenerKt;
.super Ljava/lang/Object;
.source "RadioModeListener.kt"


# static fields
.field private static final TAG:Ljava/lang/String; = "BluetoothRadioModeListener"


# direct methods
.method public static final synthetic access$getRadioModeValue(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    .line 1
    invoke-static {p0, p1, p2}, Lcom/android/server/bluetooth/RadioModeListenerKt;->getRadioModeValue(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static final getRadioModeValue(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    .line 69
    invoke-static {p0, p1}, Lcom/android/server/bluetooth/RadioModeListenerKt;->isSensitive(Landroid/content/ContentResolver;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 70
    invoke-static {p0, p2}, Lcom/android/server/bluetooth/RadioModeListenerKt;->isGlobalModeOn(Landroid/content/ContentResolver;Ljava/lang/String;)Z

    move-result p0

    goto :goto_29

    .line 72
    :cond_b
    sget-object p0, Lcom/android/server/bluetooth/Log;->Companion:Lcom/android/server/bluetooth/Log$Companion;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Not sensitive to "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " change. Forced to false"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "BluetoothRadioModeListener"

    invoke-virtual {p0, p2, p1}, Lcom/android/server/bluetooth/Log$Companion;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    :goto_29
    return p0
.end method

.method public static final initializeRadioModeListener(Landroid/os/Looper;Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)Z
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Looper;",
            "Landroid/content/ContentResolver;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;)Z"
        }
    .end annotation

    const-string v0, "looper"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "resolver"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "radio"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "modeKey"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "callback"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 42
    new-instance v6, Landroid/os/Handler;

    invoke-direct {v6, p0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance p0, Lcom/android/server/bluetooth/RadioModeListenerKt$initializeRadioModeListener$observer$1;

    move-object v1, p0

    move-object v2, p4

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v1 .. v6}, Lcom/android/server/bluetooth/RadioModeListenerKt$initializeRadioModeListener$observer$1;-><init>(Lkotlin/jvm/functions/Function1;Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Landroid/os/Handler;)V

    .line 51
    invoke-static {p2}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p4

    const/4 v0, 0x0

    .line 50
    invoke-virtual {p1, p4, v0, p0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 56
    invoke-static {p3}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p4

    .line 55
    invoke-virtual {p1, p4, v0, p0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 60
    invoke-static {p1, p2, p3}, Lcom/android/server/bluetooth/RadioModeListenerKt;->getRadioModeValue(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static final isGlobalModeOn(Landroid/content/ContentResolver;Ljava/lang/String;)Z
    .registers 3

    const/4 v0, 0x0

    .line 93
    invoke-static {p0, p1, v0}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    const/4 p1, 0x1

    if-ne p0, p1, :cond_9

    move v0, p1

    :cond_9
    return v0
.end method

.method private static final isSensitive(Landroid/content/ContentResolver;Ljava/lang/String;)Z
    .registers 5

    .line 83
    invoke-static {p0, p1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    if-eqz p0, :cond_12

    const/4 v0, 0x2

    const/4 v1, 0x0

    .line 84
    const-string v2, "bluetooth"

    invoke-static {p0, v2, p1, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p1, 0x1

    :cond_12
    return p1
.end method
