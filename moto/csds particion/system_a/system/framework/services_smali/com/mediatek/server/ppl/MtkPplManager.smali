.class public Lcom/mediatek/server/ppl/MtkPplManager;
.super Ljava/lang/Object;
.source "MtkPplManager.java"


# static fields
.field public static final PPL_LOCK:Ljava/lang/String; = "com.mediatek.ppl.NOTIFY_LOCK"

.field public static final PPL_UNLOCK:Ljava/lang/String; = "com.mediatek.ppl.NOTIFY_UNLOCK"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public calculateStatusBarStatus(Z)I
    .registers 3
    .param p1, "pplStatus"    # Z

    .line 49
    const/4 v0, 0x0

    return v0
.end method

.method public filterPplAction(Ljava/lang/String;)Z
    .registers 3
    .param p1, "action"    # Ljava/lang/String;

    .line 57
    const/4 v0, 0x0

    return v0
.end method

.method public getPplLockStatus()Z
    .registers 2

    .line 53
    const/4 v0, 0x0

    return v0
.end method

.method public registerPplIntents()Landroid/content/IntentFilter;
    .registers 2

    .line 45
    const/4 v0, 0x0

    return-object v0
.end method

.method public registerPplReceiver(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 60
    return-void
.end method
