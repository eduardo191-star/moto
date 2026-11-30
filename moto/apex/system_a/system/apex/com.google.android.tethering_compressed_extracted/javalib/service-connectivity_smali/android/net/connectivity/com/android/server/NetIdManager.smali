.class public Landroid/net/connectivity/com/android/server/NetIdManager;
.super Ljava/lang/Object;
.source "NetIdManager.java"


# static fields
.field public static final MAX_NET_ID:I


# instance fields
.field private mLastNetId:I

.field private final mMaxNetId:I

.field private final mNetIdInUse:Landroid/util/SparseBooleanArray;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 45
    invoke-static {}, Landroid/net/ConnectivityManager;->getIpSecNetIdRange()Landroid/util/Range;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    sput v0, Landroid/net/connectivity/com/android/server/NetIdManager;->MAX_NET_ID:I

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 56
    sget v0, Landroid/net/connectivity/com/android/server/NetIdManager;->MAX_NET_ID:I

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/NetIdManager;-><init>(I)V

    return-void
.end method

.method constructor <init>(I)V
    .registers 3

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    new-instance v0, Landroid/util/SparseBooleanArray;

    invoke-direct {v0}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/NetIdManager;->mNetIdInUse:Landroid/util/SparseBooleanArray;

    const/16 v0, 0x63

    .line 50
    iput v0, p0, Landroid/net/connectivity/com/android/server/NetIdManager;->mLastNetId:I

    .line 61
    iput p1, p0, Landroid/net/connectivity/com/android/server/NetIdManager;->mMaxNetId:I

    return-void
.end method

.method private getNextAvailableNetIdLocked(ILandroid/util/SparseBooleanArray;)I
    .registers 6

    const/16 v0, 0x64

    move v1, v0

    .line 70
    :goto_3
    iget v2, p0, Landroid/net/connectivity/com/android/server/NetIdManager;->mMaxNetId:I

    if-gt v1, v2, :cond_17

    if-ge p1, v2, :cond_c

    add-int/lit8 p1, p1, 0x1

    goto :goto_d

    :cond_c
    move p1, v0

    .line 72
    :goto_d
    invoke-virtual {p2, p1}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v2

    if-nez v2, :cond_14

    return p1

    :cond_14
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 76
    :cond_17
    const-string p0, "No free netIds"

    invoke-static {p0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public releaseNetId(I)V
    .registers 3

    .line 95
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NetIdManager;->mNetIdInUse:Landroid/util/SparseBooleanArray;

    monitor-enter v0

    .line 96
    :try_start_3
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NetIdManager;->mNetIdInUse:Landroid/util/SparseBooleanArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseBooleanArray;->delete(I)V

    .line 97
    monitor-exit v0

    return-void

    :catchall_a
    move-exception p0

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw p0
.end method

.method public reserveNetId()I
    .registers 5

    .line 83
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NetIdManager;->mNetIdInUse:Landroid/util/SparseBooleanArray;

    monitor-enter v0

    .line 84
    :try_start_3
    iget v1, p0, Landroid/net/connectivity/com/android/server/NetIdManager;->mLastNetId:I

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/NetIdManager;->mNetIdInUse:Landroid/util/SparseBooleanArray;

    invoke-direct {p0, v1, v2}, Landroid/net/connectivity/com/android/server/NetIdManager;->getNextAvailableNetIdLocked(ILandroid/util/SparseBooleanArray;)I

    move-result v1

    iput v1, p0, Landroid/net/connectivity/com/android/server/NetIdManager;->mLastNetId:I

    .line 86
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/NetIdManager;->mNetIdInUse:Landroid/util/SparseBooleanArray;

    const/4 v3, 0x1

    invoke-virtual {v2, v1, v3}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 87
    iget p0, p0, Landroid/net/connectivity/com/android/server/NetIdManager;->mLastNetId:I

    monitor-exit v0

    return p0

    :catchall_17
    move-exception p0

    .line 88
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_17

    throw p0
.end method
