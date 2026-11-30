.class public abstract Lcom/android/server/uwb/discovery/DiscoveryProvider;
.super Ljava/lang/Object;
.source "DiscoveryProvider.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "DiscoveryProvider"


# instance fields
.field protected mStarted:Z


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 26
    iput-boolean v0, p0, Lcom/android/server/uwb/discovery/DiscoveryProvider;->mStarted:Z

    return-void
.end method


# virtual methods
.method public isStarted()Z
    .registers 1

    .line 34
    iget-boolean p0, p0, Lcom/android/server/uwb/discovery/DiscoveryProvider;->mStarted:Z

    return p0
.end method

.method public start()Z
    .registers 2

    .line 43
    invoke-virtual {p0}, Lcom/android/server/uwb/discovery/DiscoveryProvider;->isStarted()Z

    move-result p0

    if-eqz p0, :cond_f

    .line 44
    sget-object p0, Lcom/android/server/uwb/discovery/DiscoveryProvider;->TAG:Ljava/lang/String;

    const-string v0, "Discovery already started."

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_f
    const/4 p0, 0x1

    return p0
.end method

.method public stop()Z
    .registers 2

    .line 56
    invoke-virtual {p0}, Lcom/android/server/uwb/discovery/DiscoveryProvider;->isStarted()Z

    move-result p0

    if-nez p0, :cond_f

    .line 57
    sget-object p0, Lcom/android/server/uwb/discovery/DiscoveryProvider;->TAG:Ljava/lang/String;

    const-string v0, "Discovery already stopped."

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_f
    const/4 p0, 0x1

    return p0
.end method
