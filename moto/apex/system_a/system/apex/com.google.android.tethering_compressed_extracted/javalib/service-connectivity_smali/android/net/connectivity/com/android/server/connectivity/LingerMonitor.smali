.class public Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;
.super Ljava/lang/Object;
.source "LingerMonitor.java"


# static fields
.field public static final CELLULAR_SETTINGS:Landroid/content/Intent;

.field public static final NOTIFY_TYPE_NONE:I = 0x0

.field public static final NOTIFY_TYPE_NOTIFICATION:I = 0x1

.field public static final NOTIFY_TYPE_TOAST:I = 0x2

.field private static final TAG:Ljava/lang/String; = "LingerMonitor"

.field private static final TRANSPORT_NAMES:Ljava/util/HashMap;

.field private static sNotifyTypeNames:Landroid/util/SparseArray;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mDailyLimit:I

.field private final mEverNotified:Landroid/util/SparseBooleanArray;

.field private mFirstNotificationMillis:J

.field private mLastNotificationMillis:J

.field private mNotificationCounter:I

.field private final mNotifications:Landroid/util/SparseIntArray;

.field private final mNotifier:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;

.field private final mRateLimitMillis:J

.field final mResources:Landroid/content/res/Resources;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 62
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->makeTransportToNameMap()Ljava/util/HashMap;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->TRANSPORT_NAMES:Ljava/util/HashMap;

    .line 64
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.android.settings"

    const-string v3, "com.android.settings.Settings$DataUsageSummaryActivity"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->CELLULAR_SETTINGS:Landroid/content/Intent;

    const/4 v0, 0x1

    .line 72
    new-array v0, v0, [Ljava/lang/Class;

    const/4 v1, 0x0

    const-class v2, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;

    aput-object v2, v0, v1

    const-string v1, "NOTIFY_TYPE_"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/internal/util/MessageUtils;->findMessageNames([Ljava/lang/Class;[Ljava/lang/String;)Landroid/util/SparseArray;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->sNotifyTypeNames:Landroid/util/SparseArray;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;IJ)V
    .registers 7

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 86
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->mNotifications:Landroid/util/SparseIntArray;

    .line 89
    new-instance v0, Landroid/util/SparseBooleanArray;

    invoke-direct {v0}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->mEverNotified:Landroid/util/SparseBooleanArray;

    .line 93
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->mContext:Landroid/content/Context;

    .line 94
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

    invoke-direct {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;->get()Landroid/content/res/Resources;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->mResources:Landroid/content/res/Resources;

    .line 95
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->mNotifier:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;

    .line 96
    iput p3, p0, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->mDailyLimit:I

    .line 97
    iput-wide p4, p0, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->mRateLimitMillis:J

    neg-long p1, p4

    .line 99
    iput-wide p1, p0, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->mLastNotificationMillis:J

    return-void
.end method

.method private everNotified(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Z
    .registers 3

    .line 128
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->mEverNotified:Landroid/util/SparseBooleanArray;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    invoke-virtual {p1}, Landroid/net/Network;->getNetId()I

    move-result p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/util/SparseBooleanArray;->get(IZ)Z

    move-result p0

    return p0
.end method

.method private getNotificationSource(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)I
    .registers 6

    const/4 v0, 0x0

    move v1, v0

    .line 119
    :goto_2
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->mNotifications:Landroid/util/SparseIntArray;

    invoke-virtual {v2}, Landroid/util/SparseIntArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_22

    .line 120
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->mNotifications:Landroid/util/SparseIntArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v2

    iget-object v3, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    invoke-virtual {v3}, Landroid/net/Network;->getNetId()I

    move-result v3

    if-ne v2, v3, :cond_1f

    .line 121
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->mNotifications:Landroid/util/SparseIntArray;

    invoke-virtual {p0, v1}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result p0

    return p0

    :cond_1f
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_22
    return v0
.end method

.method private static hasTransport(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;I)Z
    .registers 2

    .line 115
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {p0, p1}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result p0

    return p0
.end method

.method private isAboveDailyLimit(J)Z
    .registers 7

    .line 315
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->mFirstNotificationMillis:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_a

    .line 316
    iput-wide p1, p0, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->mFirstNotificationMillis:J

    .line 318
    :cond_a
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->mFirstNotificationMillis:J

    sub-long/2addr p1, v0

    const-wide/32 v0, 0x5265c00

    cmp-long p1, p1, v0

    const/4 p2, 0x0

    if-lez p1, :cond_19

    .line 320
    iput p2, p0, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->mNotificationCounter:I

    .line 321
    iput-wide v2, p0, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->mFirstNotificationMillis:J

    .line 323
    :cond_19
    iget p1, p0, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->mNotificationCounter:I

    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->mDailyLimit:I

    const/4 v1, 0x1

    if-lt p1, v0, :cond_21

    return v1

    :cond_21
    add-int/2addr p1, v1

    .line 326
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->mNotificationCounter:I

    return p2
.end method

.method private isRateLimited(J)Z
    .registers 7

    .line 306
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->mLastNotificationMillis:J

    sub-long v0, p1, v0

    .line 307
    iget-wide v2, p0, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->mRateLimitMillis:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_c

    const/4 p0, 0x1

    return p0

    .line 310
    :cond_c
    iput-wide p1, p0, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->mLastNotificationMillis:J

    const/4 p0, 0x0

    return p0
.end method

.method private static makeTransportToNameMap()Ljava/util/HashMap;
    .registers 5

    const/4 v0, 0x1

    .line 103
    new-array v0, v0, [Ljava/lang/Class;

    const-class v1, Landroid/net/NetworkCapabilities;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "TRANSPORT_"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/internal/util/MessageUtils;->findMessageNames([Ljava/lang/Class;[Ljava/lang/String;)Landroid/util/SparseArray;

    move-result-object v0

    .line 105
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 106
    :goto_17
    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_31

    .line 109
    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_17

    :cond_31
    return-object v1
.end method

.method private maybeStopNotifying(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V
    .registers 3

    .line 173
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->getNotificationSource(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)I

    move-result p1

    if-eqz p1, :cond_10

    .line 175
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->mNotifications:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseIntArray;->delete(I)V

    .line 176
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->mNotifier:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->clearNotification(I)V

    :cond_10
    return-void
.end method

.method private notify(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Z)V
    .registers 10

    .line 183
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->mResources:Landroid/content/res/Resources;

    const v1, 0x7f0a0008

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-ne v0, v2, :cond_10

    if-eqz p3, :cond_10

    move v0, v1

    :cond_10
    if-eqz v0, :cond_95

    if-eq v0, v2, :cond_30

    if-eq v0, v1, :cond_2a

    .line 202
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->TAG:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Unknown notify type "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 199
    :cond_2a
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->mNotifier:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;

    invoke-virtual {p3, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->showToast(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    goto :goto_33

    .line 196
    :cond_30
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->showNotification(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    .line 207
    :goto_33
    sget-object p3, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Notifying switch from="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->toShortString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " to="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 208
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->toShortString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " type="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->sNotifyTypeNames:Landroid/util/SparseArray;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "unknown("

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 209
    invoke-virtual {v3, v0, v4}, Landroid/util/SparseArray;->get(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 207
    invoke-static {p3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->mNotifications:Landroid/util/SparseIntArray;

    iget-object v0, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    invoke-virtual {v0}, Landroid/net/Network;->getNetId()I

    move-result v0

    iget-object p2, p2, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    invoke-virtual {p2}, Landroid/net/Network;->getNetId()I

    move-result p2

    invoke-virtual {p3, v0, p2}, Landroid/util/SparseIntArray;->put(II)V

    .line 213
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->mEverNotified:Landroid/util/SparseBooleanArray;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    invoke-virtual {p1}, Landroid/net/Network;->getNetId()I

    move-result p1

    invoke-virtual {p0, p1, v2}, Landroid/util/SparseBooleanArray;->put(IZ)V

    :cond_95
    return-void
.end method

.method private showNotification(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V
    .registers 10

    .line 158
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->mNotifier:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;

    iget-object v1, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    invoke-virtual {v1}, Landroid/net/Network;->getNetId()I

    move-result v1

    sget-object v2, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->NETWORK_SWITCH:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    .line 159
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->createNotificationIntent()Landroid/app/PendingIntent;

    move-result-object v5

    const/4 v6, 0x1

    move-object v3, p1

    move-object v4, p2

    .line 158
    invoke-virtual/range {v0 .. v6}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->showNotification(ILandroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/app/PendingIntent;Z)V

    return-void
.end method


# virtual methods
.method protected createNotificationIntent()Landroid/app/PendingIntent;
    .registers 4

    .line 164
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->mContext:Landroid/content/Context;

    sget-object v0, Landroid/os/UserHandle;->CURRENT:Landroid/os/UserHandle;

    const/4 v1, 0x0

    .line 165
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p0

    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->CELLULAR_SETTINGS:Landroid/content/Intent;

    const/high16 v2, 0x14000000

    .line 164
    invoke-static {p0, v1, v0, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method

.method public isNotificationEnabled(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Z
    .registers 11

    .line 134
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->mResources:Landroid/content/res/Resources;

    const v0, 0x7f030002

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p0

    .line 140
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_c
    if-ge v2, v0, :cond_72

    aget-object v3, p0, v2

    .line 141
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_17

    goto :goto_6f

    .line 142
    :cond_17
    const-string v4, "-"

    const/4 v5, 0x2

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v4

    .line 143
    array-length v6, v4

    if-eq v6, v5, :cond_2d

    .line 144
    sget-object v4, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->TAG:Ljava/lang/String;

    const-string v5, "Invalid network switch notification configuration: "

    invoke-virtual {v5, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_6f

    .line 147
    :cond_2d
    sget-object v3, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->TRANSPORT_NAMES:Ljava/util/HashMap;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "TRANSPORT_"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v7, v4, v1

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 148
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v6, 0x1

    aget-object v4, v4, v6

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 149
    invoke-static {p1, v5}, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->hasTransport(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;I)Z

    move-result v4

    if-eqz v4, :cond_6f

    invoke-static {p2, v3}, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->hasTransport(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;I)Z

    move-result v3

    if-eqz v3, :cond_6f

    return v6

    :cond_6f
    :goto_6f
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    :cond_72
    return v1
.end method

.method public noteDisconnect(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V
    .registers 4

    .line 299
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->mNotifications:Landroid/util/SparseIntArray;

    iget-object v1, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    invoke-virtual {v1}, Landroid/net/Network;->getNetId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/util/SparseIntArray;->delete(I)V

    .line 300
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->mEverNotified:Landroid/util/SparseBooleanArray;

    iget-object v1, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    invoke-virtual {v1}, Landroid/net/Network;->getNetId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/util/SparseBooleanArray;->delete(I)V

    .line 301
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->maybeStopNotifying(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    return-void
.end method

.method public noteLingerDefaultNetwork(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V
    .registers 7

    .line 240
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->maybeStopNotifying(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    if-nez p2, :cond_6

    goto :goto_3e

    .line 255
    :cond_6
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->everValidated()Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_3e

    .line 271
    :cond_d
    iget-object v0, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v0

    .line 276
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->everNotified(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Z

    move-result v1

    if-eqz v1, :cond_1c

    goto :goto_3e

    .line 288
    :cond_1c
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->isValidated()Z

    move-result v1

    if-eqz v1, :cond_23

    goto :goto_3e

    .line 290
    :cond_23
    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->isNotificationEnabled(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Z

    move-result v1

    if-nez v1, :cond_2a

    goto :goto_3e

    .line 292
    :cond_2a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 293
    invoke-direct {p0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->isRateLimited(J)Z

    move-result v3

    if-nez v3, :cond_3e

    invoke-direct {p0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->isAboveDailyLimit(J)Z

    move-result v1

    if-eqz v1, :cond_3b

    goto :goto_3e

    .line 295
    :cond_3b
    invoke-direct {p0, p1, p2, v0}, Landroid/net/connectivity/com/android/server/connectivity/LingerMonitor;->notify(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Z)V

    :cond_3e
    :goto_3e
    return-void
.end method
