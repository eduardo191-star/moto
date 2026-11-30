.class Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;
.super Ljava/lang/Object;
.source "ActiveModeWarden.java"


# instance fields
.field public final bssid:Ljava/lang/String;

.field public final clientRole:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

.field public final didUserApprove:Z

.field public final listener:Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;

.field public preferSecondarySta:Z

.field public final requestorWs:Landroid/os/WorkSource;

.field public final ssid:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;Landroid/os/WorkSource;Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 8

    .line 1059
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 1050
    iput-boolean v0, p0, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->preferSecondarySta:Z

    .line 1060
    iput-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->listener:Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;

    .line 1061
    iput-object p2, p0, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->requestorWs:Landroid/os/WorkSource;

    .line 1062
    iput-object p3, p0, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->clientRole:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    .line 1063
    iput-object p4, p0, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->ssid:Ljava/lang/String;

    .line 1064
    iput-object p5, p0, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->bssid:Ljava/lang/String;

    .line 1065
    iput-boolean p6, p0, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->didUserApprove:Z

    return-void
.end method
