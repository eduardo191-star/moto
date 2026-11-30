.class public abstract Lcom/android/server/wifi/InsecureEapNetworkHandler$InsecureEapNetworkHandlerCallbacks;
.super Ljava/lang/Object;
.source "InsecureEapNetworkHandler.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1045
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract onAccept(Ljava/lang/String;I)V
.end method

.method public abstract onError(Ljava/lang/String;)V
.end method

.method public abstract onReject(Ljava/lang/String;Z)V
.end method
