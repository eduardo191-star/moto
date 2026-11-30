.class public final synthetic Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

.field public final synthetic f$1:I

.field public final synthetic f$2:[I

.field public final synthetic f$3:Landroid/net/wifi/aware/IWifiAwareMacAddressProvider;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/aware/WifiAwareStateManager;I[ILandroid/net/wifi/aware/IWifiAwareMacAddressProvider;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iput p2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda4;->f$1:I

    iput-object p3, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda4;->f$2:[I

    iput-object p4, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda4;->f$3:Landroid/net/wifi/aware/IWifiAwareMacAddressProvider;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda4;->f$1:I

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda4;->f$2:[I

    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$$ExternalSyntheticLambda4;->f$3:Landroid/net/wifi/aware/IWifiAwareMacAddressProvider;

    invoke-static {v0, v1, v2, p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->$r8$lambda$YfqWvek6BaccR-rCytyUZmPhi-s(Lcom/android/server/wifi/aware/WifiAwareStateManager;I[ILandroid/net/wifi/aware/IWifiAwareMacAddressProvider;)V

    return-void
.end method
