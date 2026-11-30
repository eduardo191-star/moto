.class public final synthetic Lcom/android/server/wifi/WifiCarrierInfoManager$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

.field public final synthetic f$1:Landroid/net/wifi/WifiContext;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiCarrierInfoManager;Landroid/net/wifi/WifiContext;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    iput-object p2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$$ExternalSyntheticLambda0;->f$1:Landroid/net/wifi/WifiContext;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$$ExternalSyntheticLambda0;->f$1:Landroid/net/wifi/WifiContext;

    check-cast p1, Ljava/lang/Boolean;

    invoke-static {v0, p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->$r8$lambda$QhDhabR9cJkC9O-VgitUx3dAeBY(Lcom/android/server/wifi/WifiCarrierInfoManager;Landroid/net/wifi/WifiContext;Ljava/lang/Boolean;)V

    return-void
.end method
