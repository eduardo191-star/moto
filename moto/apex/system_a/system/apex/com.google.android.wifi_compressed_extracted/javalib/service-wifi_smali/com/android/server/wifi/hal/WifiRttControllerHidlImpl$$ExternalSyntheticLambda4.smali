.class public final synthetic Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttController$getBoundIfaceCallback;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Lcom/android/server/wifi/util/GeneralUtil$Mutable;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;

    iput-object p2, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$$ExternalSyntheticLambda4;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$$ExternalSyntheticLambda4;->f$2:Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    return-void
.end method


# virtual methods
.method public final onValues(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiIface;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;

    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$$ExternalSyntheticLambda4;->f$1:Ljava/lang/String;

    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$$ExternalSyntheticLambda4;->f$2:Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-static {v0, v1, p0, p1, p2}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->$r8$lambda$uzbLj_glYXp5ZbgBSfvws7WkBI8(Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiIface;)V

    return-void
.end method
