.class public final synthetic Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;

    check-cast p1, Landroid/ranging/RangingDevice;

    invoke-static {p0, p1}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;->$r8$lambda$4hW5gRYiAnroyOEJDeyGw-g04nU(Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/wifipd/WifiPdConfig;

    move-result-object p0

    return-object p0
.end method
