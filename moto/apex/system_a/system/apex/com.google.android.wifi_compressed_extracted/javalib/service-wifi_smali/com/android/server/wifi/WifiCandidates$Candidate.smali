.class public interface abstract Lcom/android/server/wifi/WifiCandidates$Candidate;
.super Ljava/lang/Object;
.source "WifiCandidates.java"


# virtual methods
.method public abstract getChannelWidth()I
.end method

.method public abstract getEventStatistics(Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;)Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;
.end method

.method public abstract getFrequency()I
.end method

.method public abstract getKey()Lcom/android/server/wifi/WifiCandidates$Key;
.end method

.method public abstract getLastSelectionWeight()D
.end method

.method public abstract getNetworkConfigId()I
.end method

.method public abstract getNominatorId()I
.end method

.method public abstract getNumRebootsSinceLastUse()I
.end method

.method public abstract getPredictedMultiLinkThroughputMbps()I
.end method

.method public abstract getPredictedThroughputMbps()I
.end method

.method public abstract getScanRssi()I
.end method

.method public abstract hasNoInternetAccess()Z
.end method

.method public abstract isCarrierOrPrivileged()Z
.end method

.method public abstract isCurrentNetwork()Z
.end method

.method public abstract isEphemeral()Z
.end method

.method public abstract isIpProvisioningTimedOut()Z
.end method

.method public abstract isMetered()Z
.end method

.method public abstract isMultiLinkCapable()Z
.end method

.method public abstract isNoInternetAccessExpected()Z
.end method

.method public abstract isOemPaid()Z
.end method

.method public abstract isOemPrivate()Z
.end method

.method public abstract isOpenNetwork()Z
.end method

.method public abstract isPrivateConfig()Z
.end method

.method public abstract isRestricted()Z
.end method

.method public abstract isTrusted()Z
.end method

.method public abstract isUserSelected()Z
.end method

.method public abstract setPredictedMultiLinkThroughputMbps(I)V
.end method
