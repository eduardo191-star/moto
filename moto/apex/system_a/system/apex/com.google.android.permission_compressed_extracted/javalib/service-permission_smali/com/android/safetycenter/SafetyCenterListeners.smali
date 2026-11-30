.class final Lcom/android/safetycenter/SafetyCenterListeners;
.super Ljava/lang/Object;
.source "SafetyCenterListeners.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/safetycenter/SafetyCenterListeners$OnSafetyCenterDataChangedListenerWrapper;
    }
.end annotation


# instance fields
.field private final mSafetyCenterDataChangedListeners:Landroid/util/SparseArray;

.field private final mSafetyCenterDataFactory:Lcom/android/safetycenter/SafetyCenterDataFactory;


# direct methods
.method constructor <init>(Lcom/android/safetycenter/SafetyCenterDataFactory;)V
    .registers 3

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/safetycenter/SafetyCenterListeners;->mSafetyCenterDataChangedListeners:Landroid/util/SparseArray;

    .line 54
    iput-object p1, p0, Lcom/android/safetycenter/SafetyCenterListeners;->mSafetyCenterDataFactory:Lcom/android/safetycenter/SafetyCenterDataFactory;

    return-void
.end method

.method private assembleSafetyCenterDataIfAbsent(Landroid/util/ArrayMap;Ljava/lang/String;Lcom/android/safetycenter/UserProfileGroup;)Landroid/safetycenter/SafetyCenterData;
    .registers 5

    .line 229
    invoke-virtual {p1, p2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/safetycenter/SafetyCenterData;

    if-eqz v0, :cond_9

    return-object v0

    .line 233
    :cond_9
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterListeners;->mSafetyCenterDataFactory:Lcom/android/safetycenter/SafetyCenterDataFactory;

    .line 234
    invoke-virtual {p0, p2, p3}, Lcom/android/safetycenter/SafetyCenterDataFactory;->assembleSafetyCenterData(Ljava/lang/String;Lcom/android/safetycenter/UserProfileGroup;)Landroid/safetycenter/SafetyCenterData;

    move-result-object p0

    .line 235
    invoke-virtual {p1, p2, p0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method static deliverDataForListener(Landroid/safetycenter/IOnSafetyCenterDataChangedListener;Landroid/safetycenter/SafetyCenterData;)V
    .registers 3

    .line 64
    :try_start_0
    invoke-interface {p0, p1}, Landroid/safetycenter/IOnSafetyCenterDataChangedListener;->onSafetyCenterDataChanged(Landroid/safetycenter/SafetyCenterData;)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception p0

    .line 66
    const-string p1, "SafetyCenterListeners"

    const-string v0, "Error delivering SafetyCenterData to listener"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private static deliverErrorForListener(Landroid/safetycenter/IOnSafetyCenterDataChangedListener;Landroid/safetycenter/SafetyCenterErrorDetails;)V
    .registers 3

    .line 78
    :try_start_0
    invoke-interface {p0, p1}, Landroid/safetycenter/IOnSafetyCenterDataChangedListener;->onError(Landroid/safetycenter/SafetyCenterErrorDetails;)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception p0

    .line 80
    const-string p1, "SafetyCenterListeners"

    const-string v0, "Error delivering SafetyCenterErrorDetails to listener"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private deliverUpdateForUser(ILcom/android/safetycenter/UserProfileGroup;Landroid/util/ArrayMap;ZLandroid/safetycenter/SafetyCenterErrorDetails;)V
    .registers 9

    .line 195
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterListeners;->mSafetyCenterDataChangedListeners:Landroid/util/SparseArray;

    .line 196
    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/RemoteCallbackList;

    if-nez p1, :cond_b

    return-void

    .line 200
    :cond_b
    invoke-virtual {p1}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    :cond_f
    :goto_f
    if-lez v0, :cond_33

    add-int/lit8 v0, v0, -0x1

    .line 206
    :try_start_13
    invoke-virtual {p1, v0}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v1

    check-cast v1, Lcom/android/safetycenter/SafetyCenterListeners$OnSafetyCenterDataChangedListenerWrapper;

    if-eqz p4, :cond_29

    .line 211
    invoke-virtual {v1}, Lcom/android/safetycenter/SafetyCenterListeners$OnSafetyCenterDataChangedListenerWrapper;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 209
    invoke-direct {p0, p3, v2, p2}, Lcom/android/safetycenter/SafetyCenterListeners;->assembleSafetyCenterDataIfAbsent(Landroid/util/ArrayMap;Ljava/lang/String;Lcom/android/safetycenter/UserProfileGroup;)Landroid/safetycenter/SafetyCenterData;

    move-result-object v2

    .line 214
    invoke-static {v1, v2}, Lcom/android/safetycenter/SafetyCenterListeners;->deliverDataForListener(Landroid/safetycenter/IOnSafetyCenterDataChangedListener;Landroid/safetycenter/SafetyCenterData;)V

    goto :goto_29

    :catchall_27
    move-exception p0

    goto :goto_2f

    :cond_29
    :goto_29
    if-eqz p5, :cond_f

    .line 217
    invoke-static {v1, p5}, Lcom/android/safetycenter/SafetyCenterListeners;->deliverErrorForListener(Landroid/safetycenter/IOnSafetyCenterDataChangedListener;Landroid/safetycenter/SafetyCenterErrorDetails;)V
    :try_end_2e
    .catchall {:try_start_13 .. :try_end_2e} :catchall_27

    goto :goto_f

    .line 221
    :goto_2f
    invoke-virtual {p1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 222
    throw p0

    .line 221
    :cond_33
    invoke-virtual {p1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method


# virtual methods
.method addListener(Landroid/safetycenter/IOnSafetyCenterDataChangedListener;Ljava/lang/String;I)Landroid/safetycenter/IOnSafetyCenterDataChangedListener;
    .registers 6

    .line 131
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterListeners;->mSafetyCenterDataChangedListeners:Landroid/util/SparseArray;

    .line 132
    invoke-virtual {v0, p3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/RemoteCallbackList;

    if-nez v0, :cond_f

    .line 134
    new-instance v0, Landroid/os/RemoteCallbackList;

    invoke-direct {v0}, Landroid/os/RemoteCallbackList;-><init>()V

    .line 136
    :cond_f
    new-instance v1, Lcom/android/safetycenter/SafetyCenterListeners$OnSafetyCenterDataChangedListenerWrapper;

    invoke-direct {v1, p1, p2}, Lcom/android/safetycenter/SafetyCenterListeners$OnSafetyCenterDataChangedListenerWrapper;-><init>(Landroid/safetycenter/IOnSafetyCenterDataChangedListener;Ljava/lang/String;)V

    .line 138
    invoke-virtual {v0, v1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    move-result p1

    if-nez p1, :cond_1c

    const/4 p0, 0x0

    return-object p0

    .line 142
    :cond_1c
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterListeners;->mSafetyCenterDataChangedListeners:Landroid/util/SparseArray;

    invoke-virtual {p0, p3, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-object v1
.end method

.method clear()V
    .registers 4

    const/4 v0, 0x0

    .line 178
    :goto_1
    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterListeners;->mSafetyCenterDataChangedListeners:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    .line 186
    iget-object v2, p0, Lcom/android/safetycenter/SafetyCenterListeners;->mSafetyCenterDataChangedListeners:Landroid/util/SparseArray;

    if-ge v0, v1, :cond_1a

    .line 180
    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/RemoteCallbackList;

    if-nez v1, :cond_14

    goto :goto_17

    .line 184
    :cond_14
    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->kill()V

    :goto_17
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 186
    :cond_1a
    invoke-virtual {v2}, Landroid/util/SparseArray;->clear()V

    return-void
.end method

.method clearForUser(I)V
    .registers 3

    .line 167
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterListeners;->mSafetyCenterDataChangedListeners:Landroid/util/SparseArray;

    .line 168
    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/RemoteCallbackList;

    if-nez v0, :cond_b

    return-void

    .line 172
    :cond_b
    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->kill()V

    .line 173
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterListeners;->mSafetyCenterDataChangedListeners:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->remove(I)V

    return-void
.end method

.method deliverDataForUserProfileGroup(Lcom/android/safetycenter/UserProfileGroup;)V
    .registers 10

    .line 89
    new-instance v3, Landroid/util/ArrayMap;

    invoke-direct {v3}, Landroid/util/ArrayMap;-><init>()V

    .line 90
    invoke-virtual {p1}, Lcom/android/safetycenter/UserProfileGroup;->getAllRunningProfilesUserIds()[I

    move-result-object v6

    const/4 v0, 0x0

    move v7, v0

    .line 91
    :goto_b
    array-length v0, v6

    if-ge v7, v0, :cond_1a

    .line 92
    aget v1, v6, v7

    const/4 v4, 0x1

    const/4 v5, 0x0

    move-object v0, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lcom/android/safetycenter/SafetyCenterListeners;->deliverUpdateForUser(ILcom/android/safetycenter/UserProfileGroup;Landroid/util/ArrayMap;ZLandroid/safetycenter/SafetyCenterErrorDetails;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_b

    :cond_1a
    return-void
.end method

.method deliverErrorForUserProfileGroup(Lcom/android/safetycenter/UserProfileGroup;Landroid/safetycenter/SafetyCenterErrorDetails;)V
    .registers 11

    .line 107
    new-instance v3, Landroid/util/ArrayMap;

    invoke-direct {v3}, Landroid/util/ArrayMap;-><init>()V

    .line 108
    invoke-virtual {p1}, Lcom/android/safetycenter/UserProfileGroup;->getAllRunningProfilesUserIds()[I

    move-result-object v6

    const/4 v0, 0x0

    move v7, v0

    .line 109
    :goto_b
    array-length v0, v6

    if-ge v7, v0, :cond_1a

    .line 110
    aget v1, v6, v7

    const/4 v4, 0x0

    move-object v0, p0

    move-object v2, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/android/safetycenter/SafetyCenterListeners;->deliverUpdateForUser(ILcom/android/safetycenter/UserProfileGroup;Landroid/util/ArrayMap;ZLandroid/safetycenter/SafetyCenterErrorDetails;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_b

    :cond_1a
    return-void
.end method

.method dump(Ljava/io/PrintWriter;)V
    .registers 10

    .line 241
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterListeners;->mSafetyCenterDataChangedListeners:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    .line 242
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "DATA CHANGED LISTENERS ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " user IDs)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v1, 0x0

    move v2, v1

    :goto_1e
    if-ge v2, v0, :cond_81

    .line 244
    iget-object v3, p0, Lcom/android/safetycenter/SafetyCenterListeners;->mSafetyCenterDataChangedListeners:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v3

    .line 245
    iget-object v4, p0, Lcom/android/safetycenter/SafetyCenterListeners;->mSafetyCenterDataChangedListeners:Landroid/util/SparseArray;

    .line 246
    invoke-virtual {v4, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/RemoteCallbackList;

    if-nez v4, :cond_31

    goto :goto_7e

    .line 250
    :cond_31
    invoke-virtual {v4}, Landroid/os/RemoteCallbackList;->getRegisteredCallbackCount()I

    move-result v5

    .line 251
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\t["

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "] user "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " ("

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " listeners)"

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    move v3, v1

    :goto_5c
    if-ge v3, v5, :cond_7e

    .line 253
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\t\t["

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "] "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Landroid/os/RemoteCallbackList;->getRegisteredCallbackItem(I)Landroid/os/IInterface;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_5c

    :cond_7e
    :goto_7e
    add-int/lit8 v2, v2, 0x1

    goto :goto_1e

    .line 256
    :cond_81
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    return-void
.end method

.method removeListener(Landroid/safetycenter/IOnSafetyCenterDataChangedListener;I)Z
    .registers 4

    .line 153
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterListeners;->mSafetyCenterDataChangedListeners:Landroid/util/SparseArray;

    .line 154
    invoke-virtual {v0, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/RemoteCallbackList;

    if-nez v0, :cond_c

    const/4 p0, 0x0

    return p0

    .line 158
    :cond_c
    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    move-result p1

    .line 159
    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->getRegisteredCallbackCount()I

    move-result v0

    if-nez v0, :cond_1b

    .line 160
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterListeners;->mSafetyCenterDataChangedListeners:Landroid/util/SparseArray;

    invoke-virtual {p0, p2}, Landroid/util/SparseArray;->remove(I)V

    :cond_1b
    return p1
.end method
