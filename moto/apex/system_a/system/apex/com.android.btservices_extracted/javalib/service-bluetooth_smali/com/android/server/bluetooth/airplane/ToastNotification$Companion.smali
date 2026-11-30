.class public final Lcom/android/server/bluetooth/airplane/ToastNotification$Companion;
.super Ljava/lang/Object;
.source "ModeListener.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/bluetooth/airplane/ToastNotification;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 194
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/bluetooth/airplane/ToastNotification$Companion;-><init>()V

    return-void
.end method

.method private final userNeedToBeNotified(Landroid/content/ContentResolver;)Z
    .registers 5

    .line 199
    const-string p0, "bluetooth_airplane_toast_count"

    const/4 v0, 0x0

    invoke-static {p1, p0, v0}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    const/16 v2, 0xa

    if-lt v1, v2, :cond_c

    return v0

    :cond_c
    const/4 v0, 0x1

    add-int/2addr v1, v0

    .line 203
    invoke-static {p1, p0, v1}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    return v0
.end method


# virtual methods
.method public final displayIfNeeded(Landroid/content/ContentResolver;Lkotlin/jvm/functions/Function0;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/ContentResolver;",
            "Lkotlin/jvm/functions/Function0<",
            "+",
            "Landroid/content/Context;",
            ">;)V"
        }
    .end annotation

    const-string v0, "resolver"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "getUser"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 208
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/airplane/ToastNotification$Companion;->userNeedToBeNotified(Landroid/content/ContentResolver;)Z

    move-result p0

    const-string p1, "AirplaneModeListener"

    if-nez p0, :cond_1a

    .line 209
    sget-object p0, Lcom/android/server/bluetooth/Log;->Companion:Lcom/android/server/bluetooth/Log$Companion;

    const-string p2, "Dismissed Toast notification"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/bluetooth/Log$Companion;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 212
    :cond_1a
    invoke-interface {p2}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/Context;

    .line 213
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    .line 216
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    .line 217
    const-string v1, "string"

    const-string v2, "android"

    const-string v3, "bluetooth_airplane_mode_toast"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 215
    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    const-string v0, "getString(...)"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 219
    invoke-static {p0, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 220
    sget-object p0, Lcom/android/server/bluetooth/Log;->Companion:Lcom/android/server/bluetooth/Log$Companion;

    const-string p2, "Displayed Toast notification"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/bluetooth/Log$Companion;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
