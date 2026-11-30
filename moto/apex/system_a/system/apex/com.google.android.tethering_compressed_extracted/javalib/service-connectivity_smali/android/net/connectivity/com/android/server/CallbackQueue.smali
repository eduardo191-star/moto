.class public Landroid/net/connectivity/com/android/server/CallbackQueue;
.super Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;
.source "CallbackQueue.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/CallbackQueue$CallbackConsumer;
    }
.end annotation


# direct methods
.method public static synthetic $r8$lambda$VPELrN8sR2snkJcwY_x6YUh9oac(II)Z
    .registers 2

    .line 109
    if-ne p1, p0, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_4
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$YLfzsUPRitx4uhrM63fYOTqFWgo(II)Z
    .registers 2

    .line 100
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/CallbackQueue;->getNetId(I)I

    move-result p1

    if-ne p1, p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$wfPErH3XnuXRD8WvJ7xWfK0Z_L0(Landroid/net/connectivity/com/android/server/CallbackQueue$CallbackConsumer;I)V
    .registers 3

    .line 81
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/CallbackQueue;->getNetId(I)I

    move-result v0

    .line 82
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/CallbackQueue;->getCallbackId(I)I

    move-result p1

    .line 83
    invoke-interface {p0, v0, p1}, Landroid/net/connectivity/com/android/server/CallbackQueue$CallbackConsumer;->accept(II)V

    return-void
.end method

.method public constructor <init>([I)V
    .registers 2

    .line 44
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;-><init>([I)V

    return-void
.end method

.method private static getCallbackId(I)I
    .registers 2

    .line 0
    const v0, 0xffff

    and-int/2addr p0, v0

    return p0
.end method

.method private static getCallbackInt(II)I
    .registers 3

    .line 0
    shl-int/lit8 p0, p0, 0x10

    const v0, 0xffff

    and-int/2addr p1, v0

    or-int/2addr p0, p1

    return p0
.end method

.method private static getNetId(I)I
    .registers 1

    .line 0
    ushr-int/lit8 p0, p0, 0x10

    return p0
.end method


# virtual methods
.method public addCallback(II)V
    .registers 3

    .line 116
    invoke-static {p1, p2}, Landroid/net/connectivity/com/android/server/CallbackQueue;->getCallbackInt(II)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;->add(I)V

    return-void
.end method

.method public forEach(Landroid/net/connectivity/com/android/server/CallbackQueue$CallbackConsumer;)V
    .registers 3

    .line 80
    new-instance v0, Landroid/net/connectivity/com/android/server/CallbackQueue$$ExternalSyntheticLambda2;

    invoke-direct {v0, p1}, Landroid/net/connectivity/com/android/server/CallbackQueue$$ExternalSyntheticLambda2;-><init>(Landroid/net/connectivity/com/android/server/CallbackQueue$CallbackConsumer;)V

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;->forEach(Ljava/util/function/IntConsumer;)V

    return-void
.end method

.method public hasCallback(II)Z
    .registers 3

    .line 91
    invoke-static {p1, p2}, Landroid/net/connectivity/com/android/server/CallbackQueue;->getCallbackInt(II)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;->contains(I)Z

    move-result p0

    return p0
.end method

.method public removeCallbacks(II)Z
    .registers 3

    .line 108
    invoke-static {p1, p2}, Landroid/net/connectivity/com/android/server/CallbackQueue;->getCallbackInt(II)I

    move-result p1

    .line 109
    new-instance p2, Landroid/net/connectivity/com/android/server/CallbackQueue$$ExternalSyntheticLambda0;

    invoke-direct {p2, p1}, Landroid/net/connectivity/com/android/server/CallbackQueue$$ExternalSyntheticLambda0;-><init>(I)V

    invoke-virtual {p0, p2}, Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;->removeValues(Ljava/util/function/IntPredicate;)Z

    move-result p0

    return p0
.end method

.method public removeCallbacksForNetId(I)Z
    .registers 3

    .line 100
    new-instance v0, Landroid/net/connectivity/com/android/server/CallbackQueue$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1}, Landroid/net/connectivity/com/android/server/CallbackQueue$$ExternalSyntheticLambda1;-><init>(I)V

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;->removeValues(Ljava/util/function/IntPredicate;)Z

    move-result p0

    return p0
.end method

.method protected valueToString(I)Ljava/lang/String;
    .registers 3

    .line 121
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/CallbackQueue;->getCallbackId(I)I

    move-result p0

    .line 122
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/CallbackQueue;->getNetId(I)I

    move-result p1

    .line 123
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Landroid/net/ConnectivityManager;->getCallbackName(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "("

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
