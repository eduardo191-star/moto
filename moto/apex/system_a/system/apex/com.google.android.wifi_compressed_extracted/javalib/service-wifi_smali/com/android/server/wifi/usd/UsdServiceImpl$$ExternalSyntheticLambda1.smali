.class public final synthetic Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/usd/UsdServiceImpl;

.field public final synthetic f$1:Landroid/net/wifi/usd/SubscribeConfig;

.field public final synthetic f$2:Landroid/net/wifi/usd/ISubscribeSessionCallback;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/usd/UsdServiceImpl;Landroid/net/wifi/usd/SubscribeConfig;Landroid/net/wifi/usd/ISubscribeSessionCallback;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/usd/UsdServiceImpl;

    iput-object p2, p0, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda1;->f$1:Landroid/net/wifi/usd/SubscribeConfig;

    iput-object p3, p0, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda1;->f$2:Landroid/net/wifi/usd/ISubscribeSessionCallback;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/usd/UsdServiceImpl;

    iget-object v1, p0, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda1;->f$1:Landroid/net/wifi/usd/SubscribeConfig;

    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdServiceImpl$$ExternalSyntheticLambda1;->f$2:Landroid/net/wifi/usd/ISubscribeSessionCallback;

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/usd/UsdServiceImpl;->$r8$lambda$P_arpjaRNHqSRBfXI0uYcDd8YbU(Lcom/android/server/wifi/usd/UsdServiceImpl;Landroid/net/wifi/usd/SubscribeConfig;Landroid/net/wifi/usd/ISubscribeSessionCallback;)V

    return-void
.end method
