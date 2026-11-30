.class Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;
.super Ljava/lang/Object;
.source "ConnectivityService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ConnectivityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "LegacyTypeTracker"
.end annotation


# instance fields
.field private mRestoreTimers:Landroid/util/ArrayMap;

.field private final mService:Landroid/net/connectivity/com/android/server/ConnectivityService;

.field private final mTypeLists:[Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService;)V
    .registers 3

    .line 1262
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1259
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->mRestoreTimers:Landroid/util/ArrayMap;

    .line 1263
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->mService:Landroid/net/connectivity/com/android/server/ConnectivityService;

    const/16 p1, 0x13

    .line 1264
    new-array p1, p1, [Ljava/util/ArrayList;

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->mTypeLists:[Ljava/util/ArrayList;

    return-void
.end method

.method private addSupportedType(I)V
    .registers 4

    .line 1310
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->mTypeLists:[Ljava/util/ArrayList;

    aget-object v0, p0, p1

    if-nez v0, :cond_e

    .line 1314
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    aput-object v0, p0, p1

    return-void

    .line 1311
    :cond_e
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "legacy list for type "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "already initialized"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private loadRestoreTimers()Landroid/util/ArrayMap;
    .registers 9

    .line 1340
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->mService:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmResources(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;->get()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f030001

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p0

    .line 1342
    new-instance v0, Landroid/util/ArrayMap;

    array-length v1, p0

    invoke-direct {v0, v1}, Landroid/util/ArrayMap;-><init>(I)V

    .line 1343
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_1a
    if-ge v3, v1, :cond_68

    aget-object v4, p0, v3

    .line 1344
    const-string v5, ","

    invoke-static {v4, v5}, Landroid/text/TextUtils;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 1345
    array-length v6, v5

    const/4 v7, 0x2

    if-eq v6, v7, :cond_3a

    .line 1346
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Invalid restore timer token count: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smlogwtf(Ljava/lang/String;)V

    goto :goto_65

    .line 1350
    :cond_3a
    :try_start_3a
    aget-object v6, v5, v2

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v7, 0x1

    aget-object v5, v5, v7

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v0, v6, v5}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_52
    .catch Ljava/lang/NumberFormatException; {:try_start_3a .. :try_end_52} :catch_53

    goto :goto_65

    :catch_53
    move-exception v5

    .line 1352
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Invalid restore timer number format: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v5}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smlogwtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_65
    add-int/lit8 v3, v3, 0x1

    goto :goto_1a

    :cond_68
    return-object v0
.end method

.method private maybeLogBroadcast(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/NetworkInfo$DetailedState;IZ)V
    .registers 6

    .line 1361
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Sending "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, " broadcast for type "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1362
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->toShortString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " isDefaultNetwork="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1361
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smlog(Ljava/lang/String;)V

    return-void
.end method

.method private maybeSendLegacyLockdownBroadcast(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V
    .registers 5

    .line 1370
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->mService:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mgetLegacyLockdownNai(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    move-result-object v0

    if-eq p1, v0, :cond_9

    goto :goto_21

    .line 1372
    :cond_9
    iget-object v0, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->declaredUnderlyingNetworks:[Landroid/net/Network;

    if-eqz v0, :cond_33

    iget-object v0, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->declaredUnderlyingNetworks:[Landroid/net/Network;

    array-length v0, v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_14

    goto :goto_33

    .line 1378
    :cond_14
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->mService:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->declaredUnderlyingNetworks:[Landroid/net/Network;

    const/4 v2, 0x0

    aget-object p1, p1, v2

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->getNetworkAgentInfoForNetwork(Landroid/net/Network;)Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    move-result-object p1

    if-nez p1, :cond_22

    :goto_21
    return-void

    .line 1382
    :cond_22
    iget-object v0, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkInfo:Landroid/net/NetworkInfo;

    invoke-virtual {v0}, Landroid/net/NetworkInfo;->getType()I

    move-result v0

    .line 1383
    sget-object v2, Landroid/net/NetworkInfo$DetailedState;->CONNECTED:Landroid/net/NetworkInfo$DetailedState;

    .line 1384
    invoke-direct {p0, p1, v2, v0, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->maybeLogBroadcast(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/NetworkInfo$DetailedState;IZ)V

    .line 1385
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->mService:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-virtual {p0, p1, v2, v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->sendLegacyNetworkBroadcast(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/NetworkInfo$DetailedState;I)V

    return-void

    .line 1374
    :cond_33
    :goto_33
    invoke-static {}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Legacy lockdown VPN must have exactly one underlying network: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->declaredUnderlyingNetworks:[Landroid/net/Network;

    .line 1375
    invoke-static {p1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1374
    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public add(ILandroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V
    .registers 8

    .line 1390
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->isTypeSupported(I)Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_41

    .line 1395
    :cond_7
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->mTypeLists:[Ljava/util/ArrayList;

    aget-object v0, v0, p1

    .line 1396
    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    goto :goto_41

    .line 1399
    :cond_12
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->mTypeLists:[Ljava/util/ArrayList;

    monitor-enter v1

    .line 1400
    :try_start_15
    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1401
    monitor-exit v1
    :try_end_19
    .catchall {:try_start_15 .. :try_end_19} :catchall_42

    .line 1404
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->mService:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-virtual {v1, p2}, Landroid/net/connectivity/com/android/server/ConnectivityService;->isDefaultNetwork(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Z

    move-result v1

    .line 1408
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->mService:Landroid/net/connectivity/com/android/server/ConnectivityService;

    sget-object v3, Landroid/net/NetworkInfo$DetailedState;->CONNECTED:Landroid/net/NetworkInfo$DetailedState;

    invoke-static {v2, v3}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mgetLegacyLockdownState(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/NetworkInfo$DetailedState;)Landroid/net/NetworkInfo$DetailedState;

    move-result-object v2

    .line 1409
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v4, 0x1

    if-eq v0, v4, :cond_30

    if-eqz v1, :cond_38

    .line 1410
    :cond_30
    invoke-direct {p0, p2, v2, p1, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->maybeLogBroadcast(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/NetworkInfo$DetailedState;IZ)V

    .line 1411
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->mService:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-virtual {v0, p2, v2, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->sendLegacyNetworkBroadcast(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/NetworkInfo$DetailedState;I)V

    :cond_38
    const/16 v0, 0x11

    if-ne p1, v0, :cond_41

    if-ne v2, v3, :cond_41

    .line 1415
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->maybeSendLegacyLockdownBroadcast(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    :cond_41
    :goto_41
    return-void

    :catchall_42
    move-exception p0

    .line 1401
    :try_start_43
    monitor-exit v1
    :try_end_44
    .catchall {:try_start_43 .. :try_end_44} :catchall_42

    throw p0
.end method

.method public dump(Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;)V
    .registers 11

    .line 1472
    const-string v0, "mLegacyTypeTracker:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1473
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 1474
    const-string v0, "Supported types:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const/4 v0, 0x0

    move v1, v0

    .line 1475
    :goto_f
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->mTypeLists:[Ljava/util/ArrayList;

    array-length v3, v2

    if-ge v1, v3, :cond_2c

    .line 1476
    aget-object v2, v2, v1

    if-eqz v2, :cond_29

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    :cond_29
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 1478
    :cond_2c
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 1479
    const-string v1, "Current state:"

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1480
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 1481
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->mTypeLists:[Ljava/util/ArrayList;

    monitor-enter v1

    move v2, v0

    .line 1482
    :goto_3b
    :try_start_3b
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->mTypeLists:[Ljava/util/ArrayList;

    array-length v4, v3

    if-ge v2, v4, :cond_7f

    .line 1483
    aget-object v3, v3, v2

    if-eqz v3, :cond_7c

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4b

    goto :goto_7c

    .line 1484
    :cond_4b
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->mTypeLists:[Ljava/util/ArrayList;

    aget-object v3, v3, v2

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    move v5, v0

    :goto_54
    if-ge v5, v4, :cond_7c

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    .line 1485
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->toShortString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_54

    :catchall_7a
    move-exception p0

    goto :goto_8a

    :cond_7c
    :goto_7c
    add-int/lit8 v2, v2, 0x1

    goto :goto_3b

    .line 1488
    :cond_7f
    monitor-exit v1
    :try_end_80
    .catchall {:try_start_3b .. :try_end_80} :catchall_7a

    .line 1489
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 1490
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 1491
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    return-void

    .line 1488
    :goto_8a
    :try_start_8a
    monitor-exit v1
    :try_end_8b
    .catchall {:try_start_8a .. :try_end_8b} :catchall_7a

    throw p0
.end method

.method public getNetworkForType(I)Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;
    .registers 4

    .line 1322
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->mTypeLists:[Ljava/util/ArrayList;

    monitor-enter v0

    .line 1323
    :try_start_3
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->isTypeSupported(I)Z

    move-result v1

    if-eqz v1, :cond_22

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->mTypeLists:[Ljava/util/ArrayList;

    aget-object v1, v1, p1

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_22

    .line 1324
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->mTypeLists:[Ljava/util/ArrayList;

    aget-object p0, p0, p1

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    monitor-exit v0

    return-object p0

    :catchall_20
    move-exception p0

    goto :goto_25

    .line 1326
    :cond_22
    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_3 .. :try_end_26} :catchall_20

    throw p0
.end method

.method public getRestoreTimerForType(I)I
    .registers 4

    .line 1331
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->mTypeLists:[Ljava/util/ArrayList;

    monitor-enter v0

    .line 1332
    :try_start_3
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->mRestoreTimers:Landroid/util/ArrayMap;

    if-nez v1, :cond_10

    .line 1333
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->loadRestoreTimers()Landroid/util/ArrayMap;

    move-result-object v1

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->mRestoreTimers:Landroid/util/ArrayMap;

    goto :goto_10

    :catchall_e
    move-exception p0

    goto :goto_27

    .line 1335
    :cond_10
    :goto_10
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->mRestoreTimers:Landroid/util/ArrayMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, p1, v1}, Landroid/util/ArrayMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    monitor-exit v0

    return p0

    .line 1336
    :goto_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_3 .. :try_end_28} :catchall_e

    throw p0
.end method

.method public isTypeSupported(I)Z
    .registers 3

    .line 1318
    invoke-static {p1}, Landroid/net/ConnectivityManager;->isNetworkTypeValid(I)Z

    move-result v0

    if-eqz v0, :cond_e

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->mTypeLists:[Ljava/util/ArrayList;

    aget-object p0, p0, p1

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method public loadSupportedTypes(Landroid/content/Context;Landroid/telephony/TelephonyManager;)V
    .registers 5

    .line 1271
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 1272
    const-string v1, "android.hardware.wifi"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_10

    const/4 v1, 0x1

    .line 1273
    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->addSupportedType(I)V

    .line 1275
    :cond_10
    const-string v1, "android.hardware.wifi.direct"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1d

    const/16 v1, 0xd

    .line 1276
    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->addSupportedType(I)V

    .line 1278
    :cond_1d
    invoke-virtual {p2}, Landroid/telephony/TelephonyManager;->isDataCapable()Z

    move-result p2

    if-eqz p2, :cond_50

    const/4 p2, 0x0

    .line 1281
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->addSupportedType(I)V

    const/4 p2, 0x2

    .line 1282
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->addSupportedType(I)V

    const/4 p2, 0x3

    .line 1283
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->addSupportedType(I)V

    const/4 p2, 0x4

    .line 1284
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->addSupportedType(I)V

    const/4 p2, 0x5

    .line 1285
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->addSupportedType(I)V

    const/16 p2, 0xa

    .line 1286
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->addSupportedType(I)V

    const/16 p2, 0xb

    .line 1287
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->addSupportedType(I)V

    const/16 p2, 0xc

    .line 1288
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->addSupportedType(I)V

    const/16 p2, 0xe

    .line 1289
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->addSupportedType(I)V

    const/16 p2, 0xf

    .line 1290
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->addSupportedType(I)V

    .line 1292
    :cond_50
    const-string p2, "android.hardware.bluetooth"

    invoke-virtual {v0, p2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_5c

    const/4 p2, 0x7

    .line 1293
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->addSupportedType(I)V

    .line 1295
    :cond_5c
    const-string p2, "android.hardware.type.watch"

    invoke-virtual {v0, p2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_69

    const/16 p2, 0x10

    .line 1297
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->addSupportedType(I)V

    .line 1301
    :cond_69
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->deviceSupportsEthernet(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_74

    const/16 p1, 0x9

    .line 1302
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->addSupportedType(I)V

    :cond_74
    const/16 p1, 0x11

    .line 1306
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->addSupportedType(I)V

    return-void
.end method

.method public remove(ILandroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Z)V
    .registers 9

    .line 1421
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->mTypeLists:[Ljava/util/ArrayList;

    aget-object v0, v0, p1

    if-eqz v0, :cond_6b

    .line 1422
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_d

    goto :goto_6b

    :cond_d
    const/4 v1, 0x0

    .line 1425
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-virtual {v2, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 1427
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->mTypeLists:[Ljava/util/ArrayList;

    monitor-enter v3

    .line 1428
    :try_start_1b
    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_25

    .line 1429
    monitor-exit v3

    return-void

    :catchall_23
    move-exception p0

    goto :goto_69

    .line 1431
    :cond_25
    monitor-exit v3
    :try_end_26
    .catchall {:try_start_1b .. :try_end_26} :catchall_23

    if-nez v2, :cond_2a

    if-eqz p3, :cond_34

    .line 1434
    :cond_2a
    sget-object v3, Landroid/net/NetworkInfo$DetailedState;->DISCONNECTED:Landroid/net/NetworkInfo$DetailedState;

    invoke-direct {p0, p2, v3, p1, p3}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->maybeLogBroadcast(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/NetworkInfo$DetailedState;IZ)V

    .line 1435
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->mService:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-virtual {p3, p2, v3, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->sendLegacyNetworkBroadcast(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/NetworkInfo$DetailedState;I)V

    .line 1438
    :cond_34
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_6b

    if-eqz v2, :cond_6b

    .line 1439
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Other network available for type "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ", sending connected broadcast"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smlog(Ljava/lang/String;)V

    .line 1441
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    .line 1442
    sget-object p3, Landroid/net/NetworkInfo$DetailedState;->CONNECTED:Landroid/net/NetworkInfo$DetailedState;

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->mService:Landroid/net/connectivity/com/android/server/ConnectivityService;

    .line 1443
    invoke-virtual {v0, p2}, Landroid/net/connectivity/com/android/server/ConnectivityService;->isDefaultNetwork(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Z

    move-result v0

    .line 1442
    invoke-direct {p0, p2, p3, p1, v0}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->maybeLogBroadcast(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/NetworkInfo$DetailedState;IZ)V

    .line 1444
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->mService:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-virtual {p0, p2, p3, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->sendLegacyNetworkBroadcast(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/NetworkInfo$DetailedState;I)V

    return-void

    .line 1431
    :goto_69
    :try_start_69
    monitor-exit v3
    :try_end_6a
    .catchall {:try_start_69 .. :try_end_6a} :catchall_23

    throw p0

    :cond_6b
    :goto_6b
    return-void
.end method

.method public remove(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Z)V
    .registers 5

    const/4 v0, 0x0

    .line 1451
    :goto_1
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->mTypeLists:[Ljava/util/ArrayList;

    array-length v1, v1

    if-ge v0, v1, :cond_c

    .line 1452
    invoke-virtual {p0, v0, p1, p2}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->remove(ILandroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_c
    return-void
.end method

.method public update(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V
    .registers 8

    .line 1458
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->mService:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->isDefaultNetwork(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Z

    move-result v0

    .line 1459
    iget-object v1, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkInfo:Landroid/net/NetworkInfo;

    invoke-virtual {v1}, Landroid/net/NetworkInfo;->getDetailedState()Landroid/net/NetworkInfo$DetailedState;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    .line 1460
    :goto_e
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->mTypeLists:[Ljava/util/ArrayList;

    array-length v5, v4

    if-ge v3, v5, :cond_38

    .line 1461
    aget-object v4, v4, v3

    if-eqz v4, :cond_1f

    .line 1462
    invoke-virtual {v4, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1f

    const/4 v5, 0x1

    goto :goto_20

    :cond_1f
    move v5, v2

    :goto_20
    if-eqz v5, :cond_29

    .line 1463
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    if-ne p1, v4, :cond_29

    goto :goto_2d

    :cond_29
    if-eqz v5, :cond_35

    if-eqz v0, :cond_35

    .line 1465
    :goto_2d
    invoke-direct {p0, p1, v1, v3, v0}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->maybeLogBroadcast(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/NetworkInfo$DetailedState;IZ)V

    .line 1466
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyTypeTracker;->mService:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-virtual {v4, p1, v1, v3}, Landroid/net/connectivity/com/android/server/ConnectivityService;->sendLegacyNetworkBroadcast(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/NetworkInfo$DetailedState;I)V

    :cond_35
    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    :cond_38
    return-void
.end method
