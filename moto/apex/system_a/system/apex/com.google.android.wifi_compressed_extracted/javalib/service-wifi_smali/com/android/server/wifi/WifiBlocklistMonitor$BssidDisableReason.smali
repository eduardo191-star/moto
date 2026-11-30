.class Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;
.super Ljava/lang/Object;
.source "WifiBlocklistMonitor.java"


# instance fields
.field public final ignoreIfOnlyBssid:Z

.field public final isLowRssiSensitive:Z

.field public final reasonString:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiBlocklistMonitor;Ljava/lang/String;ZZ)V
    .registers 5

    .line 204
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 205
    iput-object p2, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;->reasonString:Ljava/lang/String;

    .line 206
    iput-boolean p3, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;->isLowRssiSensitive:Z

    .line 207
    iput-boolean p4, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;->ignoreIfOnlyBssid:Z

    return-void
.end method
