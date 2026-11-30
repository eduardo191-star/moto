.class interface abstract Lcom/android/server/wifi/hal/IWifiRttController;
.super Ljava/lang/Object;
.source "IWifiRttController.java"


# virtual methods
.method public abstract dump(Ljava/io/PrintWriter;)V
.end method

.method public abstract enableVerboseLogging(Z)V
.end method

.method public abstract getRttCapabilities()Lcom/android/server/wifi/hal/WifiRttController$Capabilities;
.end method

.method public abstract rangeCancel(ILjava/util/List;)Z
.end method

.method public abstract rangeRequest(ILandroid/net/wifi/rtt/RangingRequest;)Z
.end method

.method public abstract registerRangingResultsCallback(Lcom/android/server/wifi/hal/WifiRttController$RttControllerRangingResultsCallback;)V
.end method

.method public abstract setup()Z
.end method

.method public abstract validate()Z
.end method
