.class public Landroid/net/connectivity/com/android/server/connectivity/VpnNetworkPreferenceInfo;
.super Ljava/lang/Object;
.source "VpnNetworkPreferenceInfo.java"

# interfaces
.implements Landroid/net/connectivity/com/android/server/connectivity/NetworkPreferenceList$NetworkPreference;


# instance fields
.field public final mSession:Ljava/lang/String;

.field public final mUidRanges:Landroid/util/ArraySet;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/util/ArraySet;)V
    .registers 3

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/VpnNetworkPreferenceInfo;->mSession:Ljava/lang/String;

    .line 38
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/VpnNetworkPreferenceInfo;->mUidRanges:Landroid/util/ArraySet;

    return-void
.end method


# virtual methods
.method public bridge synthetic getKey()Ljava/lang/Object;
    .registers 1

    .line 26
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/VpnNetworkPreferenceInfo;->getKey()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Ljava/lang/String;
    .registers 1

    .line 49
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/VpnNetworkPreferenceInfo;->mSession:Ljava/lang/String;

    return-object p0
.end method

.method public getUidRangesNoCopy()Landroid/util/ArraySet;
    .registers 1

    .line 54
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/VpnNetworkPreferenceInfo;->mUidRanges:Landroid/util/ArraySet;

    return-object p0
.end method

.method public isCancel()Z
    .registers 1

    .line 43
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/VpnNetworkPreferenceInfo;->mUidRanges:Landroid/util/ArraySet;

    invoke-virtual {p0}, Landroid/util/ArraySet;->isEmpty()Z

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 59
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[VpnNetworkPreference session = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/VpnNetworkPreferenceInfo;->mSession:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " uidRanges = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/VpnNetworkPreferenceInfo;->mUidRanges:Landroid/util/ArraySet;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
