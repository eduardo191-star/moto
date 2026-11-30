.class public final synthetic Lcom/android/server/wifi/hal/WifiP2pIfaceHidlImpl$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiIface$getNameCallback;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiP2pIfaceHidlImpl;

.field public final synthetic f$1:Lcom/android/server/wifi/util/GeneralUtil$Mutable;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiP2pIfaceHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiP2pIfaceHidlImpl$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/hal/WifiP2pIfaceHidlImpl;

    iput-object p2, p0, Lcom/android/server/wifi/hal/WifiP2pIfaceHidlImpl$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    return-void
.end method


# virtual methods
.method public final onValues(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiP2pIfaceHidlImpl$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/hal/WifiP2pIfaceHidlImpl;

    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiP2pIfaceHidlImpl$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-static {v0, p0, p1, p2}, Lcom/android/server/wifi/hal/WifiP2pIfaceHidlImpl;->$r8$lambda$G6VDON_XETtKzDzCL1F72QUooEo(Lcom/android/server/wifi/hal/WifiP2pIfaceHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)V

    return-void
.end method
