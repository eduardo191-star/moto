.class public final synthetic Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda34;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface$getApfPacketFilterCapabilitiesCallback;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Lcom/android/server/wifi/util/GeneralUtil$Mutable;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda34;->f$0:Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;

    iput-object p2, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda34;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda34;->f$2:Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    return-void
.end method


# virtual methods
.method public final onValues(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaApfPacketFilterCapabilities;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda34;->f$0:Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;

    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda34;->f$1:Ljava/lang/String;

    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda34;->f$2:Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-static {v0, v1, p0, p1, p2}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->$r8$lambda$199MUyvm5sOKQsDP7fj3ppLS0gw(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaApfPacketFilterCapabilities;)V

    return-void
.end method
