.class public Lcom/android/server/uwb/pm/ProfileManager;
.super Ljava/lang/Object;
.source "ProfileManager.java"


# instance fields
.field public final mAppServiceProfileMap:Ljava/util/Map;

.field private final mContext:Landroid/content/Context;

.field private final mHandler:Landroid/os/Handler;

.field private mHasNewDataToSerialize:Z

.field public final mRangingSessionTable:Ljava/util/Map;

.field public final mServiceProfileMap:Ljava/util/Map;

.field private final mUwbConfigStore:Lcom/android/server/uwb/UwbConfigStore;

.field private final mUwbInjector:Lcom/android/server/uwb/UwbInjector;


# direct methods
.method public static synthetic $r8$lambda$9_YPp_O86W3ZMRgl7KoLuxnteP0(Lcom/android/server/uwb/pm/ProfileManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/uwb/pm/ProfileManager;->lambda$removeServiceProfile$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$rychENjZ6uNkX0pL5lFpinAXqcE(Lcom/android/server/uwb/pm/ProfileManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/uwb/pm/ProfileManager;->lambda$addServiceProfile$0()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmHasNewDataToSerialize(Lcom/android/server/uwb/pm/ProfileManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/uwb/pm/ProfileManager;->mHasNewDataToSerialize:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmHasNewDataToSerialize(Lcom/android/server/uwb/pm/ProfileManager;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/uwb/pm/ProfileManager;->mHasNewDataToSerialize:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;Lcom/android/server/uwb/UwbConfigStore;Lcom/android/server/uwb/UwbInjector;)V
    .registers 6

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/uwb/pm/ProfileManager;->mServiceProfileMap:Ljava/util/Map;

    .line 60
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/uwb/pm/ProfileManager;->mAppServiceProfileMap:Ljava/util/Map;

    .line 63
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/uwb/pm/ProfileManager;->mRangingSessionTable:Ljava/util/Map;

    const/4 v0, 0x0

    .line 73
    iput-boolean v0, p0, Lcom/android/server/uwb/pm/ProfileManager;->mHasNewDataToSerialize:Z

    .line 78
    iput-object p1, p0, Lcom/android/server/uwb/pm/ProfileManager;->mContext:Landroid/content/Context;

    .line 79
    iput-object p2, p0, Lcom/android/server/uwb/pm/ProfileManager;->mHandler:Landroid/os/Handler;

    .line 80
    iput-object p3, p0, Lcom/android/server/uwb/pm/ProfileManager;->mUwbConfigStore:Lcom/android/server/uwb/UwbConfigStore;

    .line 81
    iput-object p4, p0, Lcom/android/server/uwb/pm/ProfileManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 82
    new-instance p1, Lcom/android/server/uwb/pm/ProfileManager$ServiceProfileStoreData;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/android/server/uwb/pm/ProfileManager$ServiceProfileStoreData;-><init>(Lcom/android/server/uwb/pm/ProfileManager;Lcom/android/server/uwb/pm/ProfileManager-IA;)V

    .line 83
    invoke-virtual {p4, p1}, Lcom/android/server/uwb/UwbInjector;->makeServiceProfileData(Lcom/android/server/uwb/data/ServiceProfileData$DataSource;)Lcom/android/server/uwb/data/ServiceProfileData;

    move-result-object p0

    .line 82
    invoke-virtual {p3, p0}, Lcom/android/server/uwb/UwbConfigStore;->registerStoreData(Lcom/android/server/uwb/UwbConfigStore$StoreData;)Z

    return-void
.end method

.method private synthetic lambda$addServiceProfile$0()V
    .registers 2

    .line 142
    iget-object p0, p0, Lcom/android/server/uwb/pm/ProfileManager;->mUwbConfigStore:Lcom/android/server/uwb/UwbConfigStore;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/server/uwb/UwbConfigStore;->saveToStore(Z)Z

    return-void
.end method

.method private synthetic lambda$removeServiceProfile$1()V
    .registers 2

    .line 167
    iget-object p0, p0, Lcom/android/server/uwb/pm/ProfileManager;->mUwbConfigStore:Lcom/android/server/uwb/UwbConfigStore;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/server/uwb/UwbConfigStore;->saveToStore(Z)Z

    return-void
.end method


# virtual methods
.method public activateProfile(Landroid/content/AttributionSource;Landroid/uwb/SessionHandle;Ljava/util/UUID;Landroid/uwb/IUwbRangingCallbacks;Ljava/lang/String;)V
    .registers 17

    .line 348
    iget-object v0, p0, Lcom/android/server/uwb/pm/ProfileManager;->mServiceProfileMap:Ljava/util/Map;

    invoke-interface {v0, p3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "UwbServiceProfileStore"

    if-nez v0, :cond_10

    .line 349
    const-string p0, "UUID not found"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 352
    :cond_10
    iget-object v0, p0, Lcom/android/server/uwb/pm/ProfileManager;->mServiceProfileMap:Ljava/util/Map;

    invoke-interface {v0, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    move-object v7, p3

    check-cast v7, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;

    .line 354
    iget p3, v7, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;->serviceID:I

    const/4 v0, 0x1

    if-eq p3, v0, :cond_24

    .line 363
    const-string p0, "Service ID not supported yet"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 357
    :cond_24
    new-instance v2, Lcom/android/server/uwb/pm/PacsControleeSession;

    iget-object v5, p0, Lcom/android/server/uwb/pm/ProfileManager;->mContext:Landroid/content/Context;

    iget-object v6, p0, Lcom/android/server/uwb/pm/ProfileManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    iget-object v9, p0, Lcom/android/server/uwb/pm/ProfileManager;->mHandler:Landroid/os/Handler;

    move-object v4, p1

    move-object v3, p2

    move-object v8, p4

    move-object/from16 v10, p5

    invoke-direct/range {v2 .. v10}, Lcom/android/server/uwb/pm/PacsControleeSession;-><init>(Landroid/uwb/SessionHandle;Landroid/content/AttributionSource;Landroid/content/Context;Lcom/android/server/uwb/UwbInjector;Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;Landroid/uwb/IUwbRangingCallbacks;Landroid/os/Handler;Ljava/lang/String;)V

    .line 360
    iget-object p0, p0, Lcom/android/server/uwb/pm/ProfileManager;->mRangingSessionTable:Ljava/util/Map;

    invoke-interface {p0, p2, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 369
    :try_start_39
    invoke-interface {p4, p2}, Landroid/uwb/IUwbRangingCallbacks;->onRangingOpened(Landroid/uwb/SessionHandle;)V

    .line 370
    const-string p0, "IUwbRangingCallbacks - onRangingOpened"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_41
    .catch Ljava/lang/Exception; {:try_start_39 .. :try_end_41} :catch_42

    return-void

    :catch_42
    move-exception v0

    move-object p0, v0

    .line 372
    const-string p1, "IUwbRangingCallbacks - onRangingOpened : Failed"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 373
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public addServiceProfile(I)Ljava/util/Optional;
    .registers 8

    .line 119
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    const/4 v1, 0x0

    .line 122
    :cond_5
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v2

    const/4 v3, 0x1

    add-int/2addr v1, v3

    .line 124
    iget-object v4, p0, Lcom/android/server/uwb/pm/ProfileManager;->mServiceProfileMap:Ljava/util/Map;

    invoke-interface {v4, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    const/16 v5, 0xa

    if-eqz v4, :cond_17

    if-lt v1, v5, :cond_5

    :cond_17
    if-ne v1, v5, :cond_1e

    .line 127
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object p0

    return-object p0

    .line 129
    :cond_1e
    new-instance v1, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;

    .line 130
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v4

    iget-object v5, p0, Lcom/android/server/uwb/pm/ProfileManager;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v2, v4, v5, p1}, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;-><init>(Ljava/util/UUID;ILjava/lang/String;I)V

    .line 131
    iget-object p1, p0, Lcom/android/server/uwb/pm/ProfileManager;->mServiceProfileMap:Ljava/util/Map;

    invoke-interface {p1, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 132
    iget-object p1, p0, Lcom/android/server/uwb/pm/ProfileManager;->mAppServiceProfileMap:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {p1, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_57

    .line 133
    iget-object p1, p0, Lcom/android/server/uwb/pm/ProfileManager;->mAppServiceProfileMap:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {p1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 134
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 135
    iget-object v1, p0, Lcom/android/server/uwb/pm/ProfileManager;->mAppServiceProfileMap:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_68

    .line 137
    :cond_57
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 138
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 139
    iget-object v1, p0, Lcom/android/server/uwb/pm/ProfileManager;->mAppServiceProfileMap:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 141
    :goto_68
    iput-boolean v3, p0, Lcom/android/server/uwb/pm/ProfileManager;->mHasNewDataToSerialize:Z

    .line 142
    iget-object p1, p0, Lcom/android/server/uwb/pm/ProfileManager;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/android/server/uwb/pm/ProfileManager$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/uwb/pm/ProfileManager$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/uwb/pm/ProfileManager;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 143
    invoke-static {v2}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    return-object p0
.end method

.method public closeRanging(Landroid/uwb/SessionHandle;)V
    .registers 3

    .line 401
    iget-object v0, p0, Lcom/android/server/uwb/pm/ProfileManager;->mRangingSessionTable:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 402
    iget-object v0, p0, Lcom/android/server/uwb/pm/ProfileManager;->mRangingSessionTable:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/uwb/pm/RangingSessionController;

    .line 404
    invoke-virtual {v0}, Lcom/android/server/uwb/pm/RangingSessionController;->closeSession()V

    .line 405
    iget-object p0, p0, Lcom/android/server/uwb/pm/ProfileManager;->mRangingSessionTable:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 407
    :cond_19
    const-string p0, "UwbServiceProfileStore"

    const-string p1, "Session Handle not found"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public hasSession(Landroid/uwb/SessionHandle;)Z
    .registers 2

    .line 114
    iget-object p0, p0, Lcom/android/server/uwb/pm/ProfileManager;->mRangingSessionTable:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public loadServiceProfile(Ljava/util/Map;)V
    .registers 6

    .line 318
    iget-object v0, p0, Lcom/android/server/uwb/pm/ProfileManager;->mServiceProfileMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 319
    iget-object v0, p0, Lcom/android/server/uwb/pm/ProfileManager;->mAppServiceProfileMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 320
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_12
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 321
    iget-object v1, p0, Lcom/android/server/uwb/pm/ProfileManager;->mServiceProfileMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/UUID;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 322
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;

    iget v1, v1, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;->uid:I

    .line 323
    iget-object v2, p0, Lcom/android/server/uwb/pm/ProfileManager;->mAppServiceProfileMap:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_62

    .line 324
    iget-object v2, p0, Lcom/android/server/uwb/pm/ProfileManager;->mAppServiceProfileMap:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 325
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 326
    iget-object v0, p0, Lcom/android/server/uwb/pm/ProfileManager;->mAppServiceProfileMap:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_12

    .line 328
    :cond_62
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 329
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 330
    iget-object v0, p0, Lcom/android/server/uwb/pm/ProfileManager;->mAppServiceProfileMap:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_12

    :cond_7a
    return-void
.end method

.method public removeServiceProfile(Ljava/util/UUID;)I
    .registers 5

    .line 148
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 149
    iget-object v1, p0, Lcom/android/server/uwb/pm/ProfileManager;->mServiceProfileMap:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_57

    .line 150
    iget-object v1, p0, Lcom/android/server/uwb/pm/ProfileManager;->mServiceProfileMap:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;

    .line 151
    iget-object v2, p0, Lcom/android/server/uwb/pm/ProfileManager;->mServiceProfileMap:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 153
    iget-object p1, p0, Lcom/android/server/uwb/pm/ProfileManager;->mAppServiceProfileMap:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4b

    .line 154
    iget-object p1, p0, Lcom/android/server/uwb/pm/ProfileManager;->mAppServiceProfileMap:Ljava/util/Map;

    .line 155
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 156
    invoke-interface {p1, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 157
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    .line 160
    iget-object v2, p0, Lcom/android/server/uwb/pm/ProfileManager;->mAppServiceProfileMap:Ljava/util/Map;

    if-eqz v1, :cond_44

    .line 158
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4b

    .line 160
    :cond_44
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v2, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 167
    :cond_4b
    :goto_4b
    iget-object p1, p0, Lcom/android/server/uwb/pm/ProfileManager;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/android/server/uwb/pm/ProfileManager$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/android/server/uwb/pm/ProfileManager$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/uwb/pm/ProfileManager;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const/4 p0, 0x0

    return p0

    :cond_57
    const/4 p0, 0x2

    return p0
.end method

.method public startRanging(Landroid/uwb/SessionHandle;)V
    .registers 3

    .line 379
    iget-object v0, p0, Lcom/android/server/uwb/pm/ProfileManager;->mRangingSessionTable:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 380
    iget-object p0, p0, Lcom/android/server/uwb/pm/ProfileManager;->mRangingSessionTable:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/uwb/pm/RangingSessionController;

    .line 382
    invoke-virtual {p0}, Lcom/android/server/uwb/pm/RangingSessionController;->startSession()V

    return-void

    .line 384
    :cond_14
    const-string p0, "UwbServiceProfileStore"

    const-string p1, "Session Handle not found"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public stopRanging(Landroid/uwb/SessionHandle;)V
    .registers 3

    .line 390
    iget-object v0, p0, Lcom/android/server/uwb/pm/ProfileManager;->mRangingSessionTable:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 391
    iget-object p0, p0, Lcom/android/server/uwb/pm/ProfileManager;->mRangingSessionTable:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/uwb/pm/RangingSessionController;

    .line 393
    invoke-virtual {p0}, Lcom/android/server/uwb/pm/RangingSessionController;->stopSession()V

    return-void

    .line 395
    :cond_14
    const-string p0, "UwbServiceProfileStore"

    const-string p1, "Session Handle not found"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
