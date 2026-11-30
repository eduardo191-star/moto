.class Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;
.super Lcom/android/wifi/x/android/net/NetworkFactory;
.source "WifiAwareDataPathStateManager.java"


# instance fields
.field private mWaitingForTermination:Z

.field final synthetic this$0:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;Landroid/os/Looper;Landroid/content/Context;Landroid/net/NetworkCapabilities;)V
    .registers 5

    .line 963
    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->this$0:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    .line 964
    const-string p1, "WIFI_AWARE_FACTORY"

    invoke-direct {p0, p2, p3, p1, p4}, Lcom/android/wifi/x/android/net/NetworkFactory;-><init>(Landroid/os/Looper;Landroid/content/Context;Ljava/lang/String;Landroid/net/NetworkCapabilities;)V

    const/4 p1, 0x0

    .line 961
    iput-boolean p1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->mWaitingForTermination:Z

    return-void
.end method


# virtual methods
.method public acceptRequest(Landroid/net/NetworkRequest;)Z
    .registers 14

    .line 977
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->this$0:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;)Z

    move-result v0

    const-string v1, "WifiAwareNetworkFactory.acceptRequest: request="

    const-string v2, "WifiAwareDataPathStMgr"

    if-eqz v0, :cond_1b

    .line 978
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 981
    :cond_1b
    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getNetworkSpecifier()Landroid/net/NetworkSpecifier;

    move-result-object v0

    .line 982
    instance-of v3, v0, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    const/4 v4, 0x0

    if-nez v3, :cond_39

    .line 983
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " - not a WifiAwareNetworkSpecifier"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v4

    .line 988
    :cond_39
    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->this$0:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-static {v3}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->-$$Nest$fgetmMgr(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;)Lcom/android/server/wifi/aware/WifiAwareStateManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->isUsageEnabled()Z

    move-result v3

    if-nez v3, :cond_63

    .line 989
    invoke-static {}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->-$$Nest$sfgetsVdbg()Z

    move-result v0

    if-eqz v0, :cond_5f

    .line 990
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " -- Aware disabled"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 993
    :cond_5f
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/net/NetworkFactory;->releaseRequestAsUnfulfillableByAnyFactory(Landroid/net/NetworkRequest;)V

    return v4

    .line 997
    :cond_63
    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->this$0:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-static {v3}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->-$$Nest$fgetmInterfaces(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;)Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_87

    .line 998
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " -- No Aware interfaces are up"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1000
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/net/NetworkFactory;->releaseRequestAsUnfulfillableByAnyFactory(Landroid/net/NetworkRequest;)V

    return v4

    .line 1004
    :cond_87
    move-object v6, v0

    check-cast v6, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    .line 1008
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->this$0:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->-$$Nest$fgetmNetworkRequestsCache(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;)Landroid/util/ArrayMap;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;

    const/16 v3, 0x68

    const/4 v11, 0x1

    if-eqz v0, :cond_c2

    .line 1010
    invoke-static {}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->-$$Nest$sfgetsVdbg()Z

    move-result v5

    if-eqz v5, :cond_ba

    .line 1011
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " - already in cache with state="

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->state:I

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1015
    :cond_ba
    iget p1, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->state:I

    if-ne p1, v3, :cond_c1

    .line 1016
    iput-boolean v11, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->mWaitingForTermination:Z

    return v4

    :cond_c1
    return v11

    .line 1025
    :cond_c2
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->this$0:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->-$$Nest$fgetmMgr(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;)Lcom/android/server/wifi/aware/WifiAwareStateManager;

    move-result-object v7

    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->this$0:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->-$$Nest$fgetmWifiPermissionsUtil(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;)Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-result-object v8

    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->this$0:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->-$$Nest$fgetmPermissionsWrapper(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;)Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    move-result-object v9

    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->this$0:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    iget-boolean v10, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mAllowNdpResponderFromAnyOverride:Z

    move-object v5, p1

    invoke-static/range {v5 .. v10}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->processNetworkSpecifier(Landroid/net/NetworkRequest;Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;Lcom/android/server/wifi/aware/WifiAwareStateManager;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/util/WifiPermissionsWrapper;Z)Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;

    move-result-object p1

    if-nez p1, :cond_f7

    .line 1029
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " - can\'t parse network specifier"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1031
    invoke-virtual {p0, v5}, Lcom/android/wifi/x/android/net/NetworkFactory;->releaseRequestAsUnfulfillableByAnyFactory(Landroid/net/NetworkRequest;)V

    return v4

    .line 1036
    :cond_f7
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->this$0:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    .line 1037
    invoke-virtual {p1}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->getCanonicalDescriptor()Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$CanonicalConnectionInfo;

    move-result-object v7

    invoke-static {v0, v7}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->-$$Nest$mgetNetworkRequestByCanonicalDescriptor(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$CanonicalConnectionInfo;)Ljava/util/Map$Entry;

    move-result-object v0

    .line 1054
    iget-object v7, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->this$0:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    if-eqz v0, :cond_14d

    .line 1039
    invoke-static {v7}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;)Z

    move-result p1

    if-eqz p1, :cond_136

    .line 1040
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", already has a primary request="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1041
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " with state="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1042
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;

    iget v1, v1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->state:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1040
    invoke-static {v2, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1045
    :cond_136
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;

    iget p1, p1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->state:I

    if-ne p1, v3, :cond_143

    .line 1047
    iput-boolean v11, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->mWaitingForTermination:Z

    goto :goto_14c

    .line 1049
    :cond_143
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;

    invoke-virtual {p0, v5}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->updateToSupportNewRequest(Landroid/net/NetworkRequest;)V

    :goto_14c
    return v4

    .line 1054
    :cond_14d
    invoke-virtual {v7}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->getNumOfNdps()I

    move-result v0

    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->this$0:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-static {v3}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->-$$Nest$fgetmMgr(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;)Lcom/android/server/wifi/aware/WifiAwareStateManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getCapabilities()Lcom/android/server/wifi/aware/Capabilities;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/server/wifi/aware/Capabilities;->getMaxNdpSessions()I

    move-result v3

    if-lt v0, v3, :cond_179

    .line 1055
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "no more NDP available"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1057
    invoke-virtual {p0, v5}, Lcom/android/wifi/x/android/net/NetworkFactory;->releaseRequestAsUnfulfillableByAnyFactory(Landroid/net/NetworkRequest;)V

    return v4

    .line 1061
    :cond_179
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->this$0:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->-$$Nest$fgetmNetworkRequestsCache(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;)Landroid/util/ArrayMap;

    move-result-object v0

    invoke-virtual {v0, v6, p1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1062
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->this$0:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-static {p0}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->-$$Nest$fgetmAwareMetrics(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;)Lcom/android/server/wifi/aware/WifiAwareMetrics;

    move-result-object p0

    iget p1, v6, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->type:I

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordNdpRequestType(I)V

    return v11
.end method

.method letAppKnowThatRequestsAreUnavailable(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;)V
    .registers 3

    .line 1187
    iget-object p1, p1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->equivalentRequests:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/NetworkRequest;

    .line 1188
    invoke-virtual {p0, v0}, Lcom/android/wifi/x/android/net/NetworkFactory;->releaseRequestAsUnfulfillableByAnyFactory(Landroid/net/NetworkRequest;)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method protected needNetworkFor(Landroid/net/NetworkRequest;)V
    .registers 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 1069
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->this$0:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-static {v2}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;)Z

    move-result v2

    const-string v3, "WifiAwareNetworkFactory.needNetworkFor: networkRequest="

    const-string v4, "WifiAwareDataPathStMgr"

    if-eqz v2, :cond_13

    .line 1070
    invoke-static {v4, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1073
    :cond_13
    invoke-virtual {v1}, Landroid/net/NetworkRequest;->getNetworkSpecifier()Landroid/net/NetworkSpecifier;

    move-result-object v2

    .line 1075
    instance-of v5, v2, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    if-eqz v5, :cond_1f

    .line 1076
    check-cast v2, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    :goto_1d
    move-object v6, v2

    goto :goto_21

    :cond_1f
    const/4 v2, 0x0

    goto :goto_1d

    .line 1078
    :goto_21
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->this$0:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-static {v2}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->-$$Nest$fgetmNetworkRequestsCache(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;)Landroid/util/ArrayMap;

    move-result-object v2

    invoke-virtual {v2, v6}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;

    if-nez v2, :cond_44

    .line 1080
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " not in cache!?"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1085
    :cond_44
    iget v5, v2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->state:I

    const/16 v7, 0x64

    if-eq v5, v7, :cond_65

    .line 1086
    invoke-static {}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->-$$Nest$sfgetsVdbg()Z

    move-result v0

    if-eqz v0, :cond_64

    .line 1087
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " - already in progress"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_64
    return-void

    .line 1094
    :cond_65
    iget-object v1, v2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->networkSpecifier:Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    iget v1, v1, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->role:I

    if-nez v1, :cond_f0

    .line 1096
    iget-object v1, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->this$0:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-static {v1, v2}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->-$$Nest$mselectInterfaceForRequest(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->interfaceName:Ljava/lang/String;

    if-nez v1, :cond_98

    .line 1098
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "needNetworkFor: request "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " no interface available"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1100
    iget-object v1, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->this$0:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-static {v1}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->-$$Nest$fgetmNetworkRequestsCache(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;)Landroid/util/ArrayMap;

    move-result-object v1

    invoke-virtual {v1, v6}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1101
    invoke-virtual {v0, v2}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->letAppKnowThatRequestsAreUnavailable(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;)V

    return-void

    .line 1105
    :cond_98
    iget-object v1, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->this$0:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-static {v1, v2}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->-$$Nest$mselectChannelForRequest(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;)I

    move-result v1

    .line 1107
    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->this$0:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-static {v3}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->-$$Nest$fgetmContext(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;)Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f02006e

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v3

    if-eqz v3, :cond_cd

    iget-object v3, v2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->networkSpecifier:Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    .line 1108
    invoke-virtual {v3}, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->getChannelFrequencyMhz()I

    move-result v3

    if-eqz v3, :cond_cd

    .line 1109
    iget-object v1, v2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->networkSpecifier:Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    invoke-virtual {v1}, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->getChannelFrequencyMhz()I

    move-result v1

    .line 1110
    iget-object v3, v2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->networkSpecifier:Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    invoke-virtual {v3}, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->isChannelRequired()Z

    move-result v3

    if-eqz v3, :cond_c9

    const/4 v3, 0x2

    goto :goto_ca

    :cond_c9
    const/4 v3, 0x1

    :goto_ca
    move v9, v1

    move v8, v3

    goto :goto_cf

    :cond_cd
    const/4 v3, 0x0

    goto :goto_ca

    .line 1114
    :goto_cf
    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->this$0:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->-$$Nest$fgetmMgr(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;)Lcom/android/server/wifi/aware/WifiAwareStateManager;

    move-result-object v5

    iget v7, v6, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->peerId:I

    iget-object v10, v2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->specifiedPeerDiscoveryMac:[B

    iget-object v11, v2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->interfaceName:Ljava/lang/String;

    iget-object v0, v2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->networkSpecifier:Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    .line 1117
    invoke-virtual {v0}, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->isOutOfBand()Z

    move-result v12

    iget v14, v6, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->clientId:I

    iget v15, v6, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->sessionId:I

    const/16 v16, 0x0

    const/4 v13, 0x0

    .line 1114
    invoke-virtual/range {v5 .. v16}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->initiateDataPathSetup(Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;III[BLjava/lang/String;Z[BIILandroid/net/wifi/aware/AwareDataPathRequest;)V

    const/16 v0, 0x66

    .line 1119
    iput v0, v2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->state:I

    return-void

    :cond_f0
    const/16 v0, 0x67

    .line 1122
    iput v0, v2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->state:I

    return-void
.end method

.method protected releaseNetworkFor(Landroid/net/NetworkRequest;)V
    .registers 7

    .line 1128
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->this$0:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;)Z

    move-result v0

    const-string v1, "WifiAwareNetworkFactory.releaseNetworkFor: networkRequest="

    const-string v2, "WifiAwareDataPathStMgr"

    if-eqz v0, :cond_1b

    .line 1129
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1133
    :cond_1b
    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getNetworkSpecifier()Landroid/net/NetworkSpecifier;

    move-result-object v0

    .line 1135
    instance-of v3, v0, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    if-eqz v3, :cond_26

    .line 1136
    check-cast v0, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    goto :goto_27

    :cond_26
    const/4 v0, 0x0

    .line 1139
    :goto_27
    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->this$0:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-static {v3}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->-$$Nest$fgetmNetworkRequestsCache(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;)Landroid/util/ArrayMap;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;

    if-nez v3, :cond_4a

    .line 1141
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " not in cache!?"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1146
    :cond_4a
    iget-object v4, v3, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->networkAgent:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkAgent;

    if-eqz v4, :cond_71

    .line 1147
    invoke-static {}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->-$$Nest$sfgetsVdbg()Z

    move-result p0

    if-eqz p0, :cond_ee

    .line 1148
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", nnri="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ": agent already created - deferring ending data-path to agent.unwanted()"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1161
    :cond_71
    invoke-virtual {v3, p1}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->removeSupportForRequest(Landroid/net/NetworkRequest;)V

    .line 1162
    iget-object v1, v3, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->equivalentRequests:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_d7

    .line 1163
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->this$0:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-static {v1}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;)Z

    move-result v1

    if-eqz v1, :cond_95

    .line 1164
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "releaseNetworkFor: there are no further requests, networkRequest="

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1167
    :cond_95
    iget-object p1, v3, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->ndpInfos:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result p1

    if-eqz p1, :cond_cd

    .line 1168
    invoke-static {}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->-$$Nest$sfgetsVdbg()Z

    move-result p1

    if-eqz p1, :cond_a8

    const-string p1, "releaseNetworkFor: in progress NDP being terminated"

    invoke-static {v2, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_a8
    const/4 p1, 0x0

    .line 1169
    :goto_a9
    iget-object v0, v3, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->ndpInfos:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-ge p1, v0, :cond_c8

    .line 1170
    iget-object v0, v3, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->ndpInfos:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v0

    .line 1171
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->this$0:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-static {v1, v0}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->-$$Nest$mcleanNetworkValidationTask(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;I)V

    .line 1172
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->this$0:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-static {v1}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->-$$Nest$fgetmMgr(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;)Lcom/android/server/wifi/aware/WifiAwareStateManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->endDataPath(I)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_a9

    :cond_c8
    const/16 p0, 0x68

    .line 1174
    iput p0, v3, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->state:I

    return-void

    .line 1176
    :cond_cd
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->this$0:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-static {p0}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->-$$Nest$fgetmNetworkRequestsCache(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;)Landroid/util/ArrayMap;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 1179
    :cond_d7
    invoke-static {}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->-$$Nest$sfgetsVdbg()Z

    move-result p0

    if-eqz p0, :cond_ee

    .line 1180
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "releaseNetworkFor: equivalent requests exist - not terminating networkRequest="

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_ee
    return-void
.end method

.method public tickleConnectivityIfWaiting()V
    .registers 3

    .line 968
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->mWaitingForTermination:Z

    if-eqz v0, :cond_17

    .line 969
    invoke-static {}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->-$$Nest$sfgetsVdbg()Z

    move-result v0

    if-eqz v0, :cond_11

    const-string v0, "WifiAwareDataPathStMgr"

    const-string v1, "tickleConnectivityIfWaiting: was waiting!"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_11
    const/4 v0, 0x0

    .line 970
    iput-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->mWaitingForTermination:Z

    .line 971
    invoke-virtual {p0}, Lcom/android/wifi/x/android/net/NetworkFactory;->reevaluateAllRequests()V

    :cond_17
    return-void
.end method
