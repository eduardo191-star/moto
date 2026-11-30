.class public final synthetic Lcom/android/server/wifi/WifiNative$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiNative$SoftApHalCallback;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiNative$SoftApHalCallback;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiNative$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/WifiNative$SoftApHalCallback;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/WifiNative$SoftApHalCallback;

    invoke-interface {p0}, Lcom/android/server/wifi/WifiNative$SoftApHalCallback;->onFailure()V

    return-void
.end method
