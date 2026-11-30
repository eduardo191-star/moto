.class public final synthetic Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiRttController$getCapabilities_1_6Callback;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;

    return-void
.end method


# virtual methods
.method public final onValues(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;)V
    .registers 3

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;

    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->$r8$lambda$m0_MzR9OFoAa2NuqjewCVWjpDPQ(Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;)V

    return-void
.end method
