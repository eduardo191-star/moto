.class public Landroid/net/connectivity/com/android/server/connectivity/ProfileNetworkPreferenceInfo;
.super Ljava/lang/Object;
.source "ProfileNetworkPreferenceInfo.java"

# interfaces
.implements Landroid/net/connectivity/com/android/server/connectivity/NetworkPreferenceList$NetworkPreference;


# instance fields
.field public final allowFallback:Z

.field public final blockingNonEnterprise:Z

.field public final capabilities:Landroid/net/NetworkCapabilities;

.field public final user:Landroid/os/UserHandle;


# direct methods
.method public constructor <init>(Landroid/os/UserHandle;Landroid/net/NetworkCapabilities;ZZ)V
    .registers 5

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/ProfileNetworkPreferenceInfo;->user:Landroid/os/UserHandle;

    if-nez p2, :cond_9

    const/4 p1, 0x0

    goto :goto_e

    .line 41
    :cond_9
    new-instance p1, Landroid/net/NetworkCapabilities;

    invoke-direct {p1, p2}, Landroid/net/NetworkCapabilities;-><init>(Landroid/net/NetworkCapabilities;)V

    :goto_e
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/ProfileNetworkPreferenceInfo;->capabilities:Landroid/net/NetworkCapabilities;

    .line 42
    iput-boolean p3, p0, Landroid/net/connectivity/com/android/server/connectivity/ProfileNetworkPreferenceInfo;->allowFallback:Z

    .line 43
    iput-boolean p4, p0, Landroid/net/connectivity/com/android/server/connectivity/ProfileNetworkPreferenceInfo;->blockingNonEnterprise:Z

    return-void
.end method


# virtual methods
.method public getKey()Landroid/os/UserHandle;
    .registers 1

    .line 54
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/ProfileNetworkPreferenceInfo;->user:Landroid/os/UserHandle;

    return-object p0
.end method

.method public bridge synthetic getKey()Ljava/lang/Object;
    .registers 1

    .line 27
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/ProfileNetworkPreferenceInfo;->getKey()Landroid/os/UserHandle;

    move-result-object p0

    return-object p0
.end method

.method public isCancel()Z
    .registers 1

    .line 48
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/ProfileNetworkPreferenceInfo;->capabilities:Landroid/net/NetworkCapabilities;

    if-nez p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 59
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[ProfileNetworkPreference user="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/ProfileNetworkPreferenceInfo;->user:Landroid/os/UserHandle;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " caps="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/ProfileNetworkPreferenceInfo;->capabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " allowFallback="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Landroid/net/connectivity/com/android/server/connectivity/ProfileNetworkPreferenceInfo;->allowFallback:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " blockingNonEnterprise="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/ProfileNetworkPreferenceInfo;->blockingNonEnterprise:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
