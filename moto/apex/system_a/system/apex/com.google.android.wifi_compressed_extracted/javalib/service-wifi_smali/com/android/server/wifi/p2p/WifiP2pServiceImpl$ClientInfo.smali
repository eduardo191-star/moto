.class Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;
.super Ljava/lang/Object;
.source "WifiP2pServiceImpl.java"


# instance fields
.field private mFeatureId:Ljava/lang/String;

.field private final mMessenger:Landroid/os/Messenger;

.field private mPackageName:Ljava/lang/String;

.field private final mReqList:Landroid/util/SparseArray;

.field private final mServList:Ljava/util/List;

.field private final mUsdServiceAdvertiseList:Ljava/util/List;

.field private final mUsdServiceDiscoverList:Ljava/util/List;


# direct methods
.method static bridge synthetic -$$Nest$fgetmFeatureId(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->mFeatureId:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMessenger(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Landroid/os/Messenger;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->mMessenger:Landroid/os/Messenger;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPackageName(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->mPackageName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmReqList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Landroid/util/SparseArray;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->mReqList:Landroid/util/SparseArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmServList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Ljava/util/List;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->mServList:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUsdServiceAdvertiseList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Ljava/util/List;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->mUsdServiceAdvertiseList:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUsdServiceDiscoverList(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;)Ljava/util/List;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->mUsdServiceDiscoverList:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmFeatureId(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;Ljava/lang/String;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->mFeatureId:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmPackageName(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;Ljava/lang/String;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->mPackageName:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Landroid/os/Messenger;)V
    .registers 3

    .line 9024
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9013
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->mReqList:Landroid/util/SparseArray;

    .line 9016
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->mServList:Ljava/util/List;

    .line 9019
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->mUsdServiceDiscoverList:Ljava/util/List;

    .line 9022
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->mUsdServiceAdvertiseList:Ljava/util/List;

    .line 9025
    iput-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->mMessenger:Landroid/os/Messenger;

    const/4 p1, 0x0

    .line 9026
    iput-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->mPackageName:Ljava/lang/String;

    .line 9027
    iput-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;->mFeatureId:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Messenger;Lcom/android/server/wifi/p2p/WifiP2pServiceImpl-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientInfo;-><init>(Landroid/os/Messenger;)V

    return-void
.end method
