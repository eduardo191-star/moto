.class Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;
.super Ljava/lang/Object;
.source "MultiInternetManager.java"


# instance fields
.field public bssid:Ljava/lang/String;

.field public connectionStartTimeMillis:J

.field private mConnected:Z

.field private mValidated:Z

.field public requestorWorkSource:Landroid/os/WorkSource;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/MultiInternetManager;Landroid/os/WorkSource;J)V
    .registers 5

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 97
    iput-object p2, p0, Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;->requestorWorkSource:Landroid/os/WorkSource;

    .line 98
    iput-wide p3, p0, Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;->connectionStartTimeMillis:J

    const/4 p1, 0x0

    .line 100
    iput-boolean p1, p0, Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;->mConnected:Z

    .line 101
    iput-boolean p1, p0, Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;->mValidated:Z

    const/4 p1, 0x0

    .line 102
    iput-object p1, p0, Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;->bssid:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public isConnected()Z
    .registers 1

    .line 112
    iget-boolean p0, p0, Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;->mConnected:Z

    return p0
.end method

.method public isValidated()Z
    .registers 1

    .line 122
    iget-boolean p0, p0, Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;->mValidated:Z

    return p0
.end method

.method public setConnected(Z)Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;
    .registers 2

    .line 106
    iput-boolean p1, p0, Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;->mConnected:Z

    return-object p0
.end method

.method public setValidated(Z)Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;
    .registers 2

    .line 116
    iput-boolean p1, p0, Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;->mValidated:Z

    return-object p0
.end method
