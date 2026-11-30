.class final Landroid/net/connectivity/com/android/server/ConnectivityService$OemNetworkRequestFactory;
.super Ljava/lang/Object;
.source "ConnectivityService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ConnectivityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "OemNetworkRequestFactory"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService;)V
    .registers 2

    .line 15891
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$OemNetworkRequestFactory;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private createDefaultPerAppNetCap()Landroid/net/NetworkCapabilities;
    .registers 3

    .line 16014
    new-instance v0, Landroid/net/NetworkCapabilities;

    invoke-direct {v0}, Landroid/net/NetworkCapabilities;-><init>()V

    const/16 v1, 0xc

    .line 16015
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->addCapability(I)Landroid/net/NetworkCapabilities;

    .line 16016
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v1

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$OemNetworkRequestFactory;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmContext(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Landroid/net/NetworkCapabilities;->setRequestorUidAndPackageName(ILjava/lang/String;)Landroid/net/NetworkCapabilities;

    return-object v0
.end method

.method private createNriFromOemNetworkPreferences(ILjava/util/Set;)Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;
    .registers 6

    .line 15949
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, -0x2

    if-eq p1, v1, :cond_6f

    const/4 v1, -0x1

    if-eq p1, v1, :cond_57

    const/4 v2, 0x1

    if-eq p1, v2, :cond_3d

    const/4 v1, 0x2

    if-eq p1, v1, :cond_2e

    const/4 v1, 0x3

    if-eq p1, v1, :cond_26

    const/4 v1, 0x4

    if-ne p1, v1, :cond_1f

    .line 15966
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$OemNetworkRequestFactory;->createOemPrivateNetworkRequest()Landroid/net/NetworkRequest;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_76

    .line 15978
    :cond_1f
    const-string p0, "createNriFromOemNetworkPreferences() called with invalid preference of "

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0

    .line 15963
    :cond_26
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$OemNetworkRequestFactory;->createOemPaidNetworkRequest()Landroid/net/NetworkRequest;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_76

    .line 15959
    :cond_2e
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$OemNetworkRequestFactory;->createUnmeteredNetworkRequest()Landroid/net/NetworkRequest;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 15960
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$OemNetworkRequestFactory;->createOemPaidNetworkRequest()Landroid/net/NetworkRequest;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_76

    .line 15953
    :cond_3d
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$OemNetworkRequestFactory;->createUnmeteredNetworkRequest()Landroid/net/NetworkRequest;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 15954
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$OemNetworkRequestFactory;->createOemPaidNetworkRequest()Landroid/net/NetworkRequest;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 15955
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$OemNetworkRequestFactory;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    sget-object v2, Landroid/net/NetworkRequest$Type;->TRACK_DEFAULT:Landroid/net/NetworkRequest$Type;

    invoke-static {p1, v1, v2}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mcreateDefaultInternetRequestForTransport(Landroid/net/connectivity/com/android/server/ConnectivityService;ILandroid/net/NetworkRequest$Type;)Landroid/net/NetworkRequest;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_76

    .line 15969
    :cond_57
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$OemNetworkRequestFactory;->createUnmeteredNetworkRequest()Landroid/net/NetworkRequest;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 15970
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$OemNetworkRequestFactory;->createTestNetworkRequest()Landroid/net/NetworkRequest;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 15971
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$OemNetworkRequestFactory;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mcreateDefaultRequest(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/NetworkRequest;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_76

    .line 15974
    :cond_6f
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$OemNetworkRequestFactory;->createTestNetworkRequest()Landroid/net/NetworkRequest;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 15982
    :goto_76
    new-instance p1, Landroid/util/ArraySet;

    invoke-direct {p1}, Landroid/util/ArraySet;-><init>()V

    .line 15983
    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_7f
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_98

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 15984
    new-instance v2, Landroid/net/UidRange;

    invoke-direct {v2, v1, v1}, Landroid/net/UidRange;-><init>(II)V

    invoke-virtual {p1, v2}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    goto :goto_7f

    .line 15986
    :cond_98
    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smsetNetworkRequestUids(Ljava/util/List;Ljava/util/Set;)V

    .line 15987
    new-instance p1, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$OemNetworkRequestFactory;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result p2

    const/16 v1, 0xa

    invoke-direct {p1, p0, p2, v0, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;-><init>(Landroid/net/connectivity/com/android/server/ConnectivityService;ILjava/util/List;I)V

    return-object p1
.end method

.method private createOemPaidNetworkRequest()Landroid/net/NetworkRequest;
    .registers 3

    .line 15999
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$OemNetworkRequestFactory;->createDefaultPerAppNetCap()Landroid/net/NetworkCapabilities;

    move-result-object v0

    const/16 v1, 0x16

    .line 16000
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->addCapability(I)Landroid/net/NetworkCapabilities;

    move-result-object v0

    const/16 v1, 0xd

    .line 16001
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->removeCapability(I)Landroid/net/NetworkCapabilities;

    move-result-object v0

    .line 16002
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$OemNetworkRequestFactory;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    sget-object v1, Landroid/net/NetworkRequest$Type;->REQUEST:Landroid/net/NetworkRequest$Type;

    invoke-static {p0, v1, v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mcreateNetworkRequest(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/NetworkRequest$Type;Landroid/net/NetworkCapabilities;)Landroid/net/NetworkRequest;

    move-result-object p0

    return-object p0
.end method

.method private createOemPrivateNetworkRequest()Landroid/net/NetworkRequest;
    .registers 3

    .line 16007
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$OemNetworkRequestFactory;->createDefaultPerAppNetCap()Landroid/net/NetworkCapabilities;

    move-result-object v0

    const/16 v1, 0x1a

    .line 16008
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->addCapability(I)Landroid/net/NetworkCapabilities;

    move-result-object v0

    const/16 v1, 0xd

    .line 16009
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->removeCapability(I)Landroid/net/NetworkCapabilities;

    move-result-object v0

    .line 16010
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$OemNetworkRequestFactory;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    sget-object v1, Landroid/net/NetworkRequest$Type;->REQUEST:Landroid/net/NetworkRequest$Type;

    invoke-static {p0, v1, v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mcreateNetworkRequest(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/NetworkRequest$Type;Landroid/net/NetworkCapabilities;)Landroid/net/NetworkRequest;

    move-result-object p0

    return-object p0
.end method

.method private createTestNetworkRequest()Landroid/net/NetworkRequest;
    .registers 3

    .line 16021
    new-instance v0, Landroid/net/NetworkCapabilities;

    invoke-direct {v0}, Landroid/net/NetworkCapabilities;-><init>()V

    .line 16022
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities;->clearAll()V

    const/4 v1, 0x7

    .line 16023
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->addTransportType(I)Landroid/net/NetworkCapabilities;

    .line 16024
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$OemNetworkRequestFactory;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    sget-object v1, Landroid/net/NetworkRequest$Type;->REQUEST:Landroid/net/NetworkRequest$Type;

    invoke-static {p0, v1, v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mcreateNetworkRequest(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/NetworkRequest$Type;Landroid/net/NetworkCapabilities;)Landroid/net/NetworkRequest;

    move-result-object p0

    return-object p0
.end method

.method private createUidsFromOemNetworkPreferences(Landroid/net/OemNetworkPreferences;)Landroid/util/SparseArray;
    .registers 10

    .line 15913
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    .line 15914
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$OemNetworkRequestFactory;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmContext(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 15915
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$OemNetworkRequestFactory;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmContext(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/content/Context;

    move-result-object p0

    const-class v2, Landroid/os/UserManager;

    .line 15916
    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/UserManager;

    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Landroid/os/UserManager;->getUserHandles(Z)Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_86

    .line 15917
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_2b

    goto :goto_86

    .line 15924
    :cond_2b
    invoke-virtual {p1}, Landroid/net/OemNetworkPreferences;->getNetworkPreferences()Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_37
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_93

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 15925
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 15927
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :catch_51
    :goto_51
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_37

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/UserHandle;

    .line 15929
    :try_start_5d
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    const/4 v7, 0x0

    invoke-virtual {v1, v6, v7, v5}, Landroid/content/pm/PackageManager;->getApplicationInfoAsUser(Ljava/lang/String;ILandroid/os/UserHandle;)Landroid/content/pm/ApplicationInfo;

    move-result-object v5

    iget v5, v5, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 15930
    invoke-virtual {v0, v3}, Landroid/util/SparseArray;->contains(I)Z

    move-result v6

    if-nez v6, :cond_78

    .line 15931
    new-instance v6, Landroid/util/ArraySet;

    invoke-direct {v6}, Landroid/util/ArraySet;-><init>()V

    invoke-virtual {v0, v3, v6}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 15933
    :cond_78
    invoke-virtual {v0, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Set;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v6, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_85
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_5d .. :try_end_85} :catch_51

    goto :goto_51

    .line 15918
    :cond_86
    :goto_86
    invoke-static {}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$sfgetVDBG()Z

    move-result p0

    if-nez p0, :cond_94

    invoke-static {}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$sfgetDDBG()Z

    move-result p0

    if-eqz p0, :cond_93

    goto :goto_94

    :cond_93
    return-object v0

    .line 15919
    :cond_94
    :goto_94
    const-string p0, "No users currently available for setting the OEM network preference."

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smlog(Ljava/lang/String;)V

    return-object v0
.end method

.method private createUnmeteredNetworkRequest()Landroid/net/NetworkRequest;
    .registers 3

    .line 15991
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$OemNetworkRequestFactory;->createDefaultPerAppNetCap()Landroid/net/NetworkCapabilities;

    move-result-object v0

    const/16 v1, 0xb

    .line 15992
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->addCapability(I)Landroid/net/NetworkCapabilities;

    move-result-object v0

    const/16 v1, 0x10

    .line 15993
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->addCapability(I)Landroid/net/NetworkCapabilities;

    move-result-object v0

    .line 15994
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$OemNetworkRequestFactory;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    sget-object v1, Landroid/net/NetworkRequest$Type;->LISTEN:Landroid/net/NetworkRequest$Type;

    invoke-static {p0, v1, v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mcreateNetworkRequest(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/NetworkRequest$Type;Landroid/net/NetworkCapabilities;)Landroid/net/NetworkRequest;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method createNrisFromOemNetworkPreferences(Landroid/net/OemNetworkPreferences;)Landroid/util/ArraySet;
    .registers 6

    .line 15894
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 15896
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$OemNetworkRequestFactory;->createUidsFromOemNetworkPreferences(Landroid/net/OemNetworkPreferences;)Landroid/util/SparseArray;

    move-result-object p1

    const/4 v1, 0x0

    .line 15897
    :goto_a
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_2d

    .line 15898
    invoke-virtual {p1, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 15899
    invoke-virtual {p1, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Set;

    .line 15900
    invoke-direct {p0, v2, v3}, Landroid/net/connectivity/com/android/server/ConnectivityService$OemNetworkRequestFactory;->createNriFromOemNetworkPreferences(ILjava/util/Set;)Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;

    move-result-object v2

    .line 15902
    iget-object v3, v2, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mRequests:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-nez v3, :cond_27

    goto :goto_2a

    .line 15905
    :cond_27
    invoke-virtual {v0, v2}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    :goto_2a
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    :cond_2d
    return-object v0
.end method
