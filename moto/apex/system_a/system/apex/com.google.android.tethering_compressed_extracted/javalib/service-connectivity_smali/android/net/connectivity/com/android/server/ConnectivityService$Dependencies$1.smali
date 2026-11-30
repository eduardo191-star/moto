.class Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies$1;
.super Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;
.source "ConnectivityService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;->getClatCoordinator(Landroid/net/connectivity/android/net/INetd;)Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$netd:Landroid/net/connectivity/android/net/INetd;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;Landroid/net/connectivity/android/net/INetd;)V
    .registers 3

    .line 1891
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies$1;->val$netd:Landroid/net/connectivity/android/net/INetd;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;-><init>()V

    return-void
.end method


# virtual methods
.method public getNetd()Landroid/net/connectivity/android/net/INetd;
    .registers 1

    .line 1894
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies$1;->val$netd:Landroid/net/connectivity/android/net/INetd;

    return-object p0
.end method
