.class public Lcom/android/server/wifi/ExternalPnoScanRequestManager;
.super Ljava/lang/Object;
.source "ExternalPnoScanRequestManager.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mCurrentRequest:Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;

.field private mCurrentRequestOnPnoNetworkFoundCount:I

.field private final mHandler:Landroid/os/Handler;

.field private mVerboseLoggingEnabled:Z


# direct methods
.method public constructor <init>(Landroid/os/Handler;Landroid/content/Context;)V
    .registers 4

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 55
    iput v0, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->mCurrentRequestOnPnoNetworkFoundCount:I

    .line 57
    iput-boolean v0, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->mVerboseLoggingEnabled:Z

    .line 65
    iput-object p1, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->mHandler:Landroid/os/Handler;

    .line 66
    iput-object p2, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->mContext:Landroid/content/Context;

    return-void
.end method

.method private removeCurrentRequest()V
    .registers 6

    .line 130
    const-string v0, "ExternalPnoScanRequestManager"

    const-string v1, "mBinder.unlinkToDeath on request:"

    iget-object v2, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->mCurrentRequest:Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;

    const/4 v3, 0x0

    if-eqz v2, :cond_3c

    .line 132
    :try_start_9
    invoke-static {v2}, Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;->-$$Nest$fgetmBinder(Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;)Landroid/os/IBinder;

    move-result-object v2

    invoke-interface {v2, p0, v3}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 133
    iget-boolean v2, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->mVerboseLoggingEnabled:Z

    if-eqz v2, :cond_3c

    .line 134
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->mCurrentRequest:Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_25
    .catch Ljava/util/NoSuchElementException; {:try_start_9 .. :try_end_25} :catch_26

    goto :goto_3c

    :catch_26
    move-exception v1

    .line 137
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Encountered remote exception in unlinkToDeath="

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/util/NoSuchElementException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3c
    :goto_3c
    const/4 v0, 0x0

    .line 140
    iput-object v0, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->mCurrentRequest:Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;

    .line 141
    iput v3, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->mCurrentRequestOnPnoNetworkFoundCount:I

    return-void
.end method

.method private sendScanResultAvailableBroadcastToPackage(Ljava/lang/String;)V
    .registers 5

    .line 199
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.net.wifi.SCAN_RESULTS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 200
    const-string v1, "resultsUpdated"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 201
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 202
    iget-object p1, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->mContext:Landroid/content/Context;

    sget-object v1, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 203
    iget-boolean p1, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->mVerboseLoggingEnabled:Z

    if-eqz p1, :cond_30

    .line 204
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Successfully sent out targeted broadcast for:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->mCurrentRequest:Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ExternalPnoScanRequestManager"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_30
    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 2

    .line 264
    const-string p0, "ExternalPnoScanRequestManager"

    const-string v0, "Binder died."

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 4

    .line 271
    const-string p1, "Dump of ExternalPnoScanRequestManager"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 272
    const-string p1, "ExternalPnoScanRequestManager - Log Begin ----"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 273
    iget-object p1, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->mCurrentRequest:Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;

    if-eqz p1, :cond_1d

    .line 274
    const-string p1, "Current external PNO scan request:"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 275
    iget-object p1, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->mCurrentRequest:Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;

    invoke-virtual {p1}, Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_22

    .line 277
    :cond_1d
    const-string p1, "No external PNO scan request set."

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 279
    :goto_22
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mCurrentRequestOnPnoNetworkFoundCount: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->mCurrentRequestOnPnoNetworkFoundCount:I

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 281
    const-string p0, "ExternalPnoScanRequestManager - Log End ----"

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 89
    iput-boolean p1, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public getExternalPnoScanFrequencies()Ljava/util/Set;
    .registers 2

    .line 81
    iget-object v0, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->mCurrentRequest:Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;

    if-nez v0, :cond_7

    sget-object p0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    return-object p0

    .line 82
    :cond_7
    new-instance v0, Landroid/util/ArraySet;

    iget-object p0, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->mCurrentRequest:Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;

    invoke-static {p0}, Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;->-$$Nest$fgetmFrequencies(Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;)Ljava/util/Set;

    move-result-object p0

    invoke-direct {v0, p0}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public getExternalPnoScanSsids()Ljava/util/Set;
    .registers 2

    .line 73
    iget-object v0, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->mCurrentRequest:Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;

    if-nez v0, :cond_7

    sget-object p0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    return-object p0

    .line 74
    :cond_7
    new-instance v0, Landroid/util/ArraySet;

    iget-object p0, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->mCurrentRequest:Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;

    invoke-static {p0}, Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;->-$$Nest$fgetmSsidStrings(Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;)Ljava/util/Set;

    move-result-object p0

    invoke-direct {v0, p0}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public onScanResultsAvailable(Ljava/util/List;)V
    .registers 7

    .line 168
    iget-object v0, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->mCurrentRequest:Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;

    if-nez v0, :cond_5

    goto :goto_46

    .line 171
    :cond_5
    iget v0, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->mCurrentRequestOnPnoNetworkFoundCount:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->mCurrentRequestOnPnoNetworkFoundCount:I

    .line 172
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 173
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_14
    :goto_14
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_40

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/ScanDetail;

    .line 174
    iget-object v3, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->mCurrentRequest:Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;

    invoke-static {v3}, Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;->-$$Nest$fgetmSsidStrings(Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;)Ljava/util/Set;

    move-result-object v3

    .line 175
    invoke-virtual {v2}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v4

    invoke-virtual {v4}, Landroid/net/wifi/ScanResult;->getWifiSsid()Landroid/net/wifi/WifiSsid;

    move-result-object v4

    invoke-virtual {v4}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object v4

    .line 174
    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_14

    .line 176
    invoke-virtual {v2}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_14

    .line 179
    :cond_40
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_47

    :goto_46
    return-void

    .line 184
    :cond_47
    iget-boolean p1, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->mVerboseLoggingEnabled:Z

    const-string v2, "ExternalPnoScanRequestManager"

    if-eqz p1, :cond_60

    .line 185
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v3, "On network found for request:"

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->mCurrentRequest:Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 187
    :cond_60
    iget-object p1, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->mCurrentRequest:Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;

    invoke-static {p1}, Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;->-$$Nest$fgetmPackageName(Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->sendScanResultAvailableBroadcastToPackage(Ljava/lang/String;)V

    .line 189
    :try_start_69
    iget-object p1, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->mCurrentRequest:Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;

    invoke-static {p1}, Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;->-$$Nest$fgetmCallback(Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;)Landroid/net/wifi/IPnoScanResultsCallback;

    move-result-object p1

    invoke-interface {p1, v0}, Landroid/net/wifi/IPnoScanResultsCallback;->onScanResultsAvailable(Ljava/util/List;)V

    .line 190
    iget-object p1, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->mCurrentRequest:Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;

    invoke-static {p1}, Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;->-$$Nest$fgetmCallback(Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;)Landroid/net/wifi/IPnoScanResultsCallback;

    move-result-object p1

    invoke-interface {p1, v1}, Landroid/net/wifi/IPnoScanResultsCallback;->onRemoved(I)V
    :try_end_7b
    .catch Landroid/os/RemoteException; {:try_start_69 .. :try_end_7b} :catch_7c

    goto :goto_92

    :catch_7c
    move-exception p1

    .line 192
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to send PNO results via callback due to remote exception="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 193
    invoke-virtual {p1}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 192
    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    :goto_92
    invoke-direct {p0}, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->removeCurrentRequest()V

    return-void
.end method

.method public removeRequest(I)Z
    .registers 4

    .line 149
    iget-object v0, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->mCurrentRequest:Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;

    if-eqz v0, :cond_33

    invoke-static {v0}, Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;->-$$Nest$fgetmUid(Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;)I

    move-result v0

    if-eq p1, v0, :cond_b

    goto :goto_33

    .line 154
    :cond_b
    :try_start_b
    iget-object p1, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->mCurrentRequest:Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;

    invoke-static {p1}, Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;->-$$Nest$fgetmCallback(Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;)Landroid/net/wifi/IPnoScanResultsCallback;

    move-result-object p1

    const/4 v0, 0x2

    invoke-interface {p1, v0}, Landroid/net/wifi/IPnoScanResultsCallback;->onRemoved(I)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_15} :catch_16

    goto :goto_2e

    :catch_16
    move-exception p1

    .line 156
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Encountered remote exception in onRemoved="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ExternalPnoScanRequestManager"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 158
    :goto_2e
    invoke-direct {p0}, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->removeCurrentRequest()V

    const/4 p0, 0x1

    return p0

    :cond_33
    :goto_33
    const/4 p0, 0x0

    return p0
.end method

.method public setRequest(ILjava/lang/String;Landroid/os/IBinder;Landroid/net/wifi/IPnoScanResultsCallback;Ljava/util/List;[I)Z
    .registers 17

    .line 98
    iget-object v0, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->mCurrentRequest:Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;

    const/4 v1, 0x0

    const-string v2, "ExternalPnoScanRequestManager"

    if-eqz v0, :cond_24

    invoke-static {v0}, Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;->-$$Nest$fgetmUid(Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;)I

    move-result v0

    if-eq p1, v0, :cond_24

    const/4 p0, 0x2

    .line 100
    :try_start_e
    invoke-interface {p4, p0}, Landroid/net/wifi/IPnoScanResultsCallback;->onRegisterFailed(I)V
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_e .. :try_end_11} :catch_12

    goto :goto_23

    .line 102
    :catch_12
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "RemoteException failed to trigger onRegisterFailed for callback="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_23
    return v1

    .line 107
    :cond_24
    new-instance v3, Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;

    move v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    move-object v8, p5

    move-object/from16 v9, p6

    invoke-direct/range {v3 .. v9}, Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;-><init>(ILjava/lang/String;Landroid/os/IBinder;Landroid/net/wifi/IPnoScanResultsCallback;Ljava/util/List;[I)V

    .line 110
    :try_start_30
    invoke-static {v3}, Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;->-$$Nest$fgetmBinder(Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;)Landroid/os/IBinder;

    move-result-object p1

    invoke-interface {p1, p0, v1}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_37
    .catch Landroid/os/RemoteException; {:try_start_30 .. :try_end_37} :catch_72

    .line 116
    :try_start_37
    invoke-static {v3}, Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;->-$$Nest$fgetmCallback(Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;)Landroid/net/wifi/IPnoScanResultsCallback;

    move-result-object p1

    invoke-interface {p1}, Landroid/net/wifi/IPnoScanResultsCallback;->onRegisterSuccess()V
    :try_end_3e
    .catch Landroid/os/RemoteException; {:try_start_37 .. :try_end_3e} :catch_5a

    .line 121
    invoke-direct {p0}, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->removeCurrentRequest()V

    .line 122
    iget-boolean p1, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->mVerboseLoggingEnabled:Z

    if-eqz p1, :cond_56

    .line 123
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Successfully set external PNO scan request:"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 125
    :cond_56
    iput-object v3, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->mCurrentRequest:Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;

    const/4 p0, 0x1

    return p0

    :catch_5a
    move-exception v0

    move-object p0, v0

    .line 118
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Failed to register request due to remote exception:"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :catch_72
    move-exception v0

    move-object p0, v0

    .line 112
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "mBinder.linkToDeath failed: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method
