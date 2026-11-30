.class public final Landroid/net/connectivity/com/android/server/connectivity/ConnectivityFlags;
.super Ljava/lang/Object;
.source "ConnectivityFlags.java"


# static fields
.field public static final NO_REMATCH_ALL_REQUESTS_ON_REGISTER:Ljava/lang/String; = "no_rematch_all_requests_on_register"


# instance fields
.field private mNoRematchAllRequestsOnRegister:Z


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public loadFlags(Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;Landroid/content/Context;)V
    .registers 4

    .line 127
    const-string v0, "no_rematch_all_requests_on_register"

    invoke-virtual {p1, p2, v0}, Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;->isFeatureEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityFlags;->mNoRematchAllRequestsOnRegister:Z

    return-void
.end method

.method public noRematchAllRequestsOnRegister()Z
    .registers 1

    .line 119
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityFlags;->mNoRematchAllRequestsOnRegister:Z

    return p0
.end method
