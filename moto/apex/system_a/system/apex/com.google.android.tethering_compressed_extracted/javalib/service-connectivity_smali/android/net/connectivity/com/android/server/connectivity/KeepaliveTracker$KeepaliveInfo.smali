.class public Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;
.super Ljava/lang/Object;
.source "KeepaliveTracker.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "KeepaliveInfo"
.end annotation


# instance fields
.field public final mCallback:Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

.field public final mFd:Ljava/io/FileDescriptor;

.field private final mInterval:I

.field public final mNai:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

.field private final mPacket:Landroid/net/KeepalivePacketData;

.field private final mPid:I

.field private final mPrivileged:Z

.field public final mResumed:Z

.field private mSlot:I

.field private mStartedState:I

.field private mStopReason:I

.field private final mType:I

.field private final mUid:I

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;


# direct methods
.method static bridge synthetic -$$Nest$fgetmPacket(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;)Landroid/net/KeepalivePacketData;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mPacket:Landroid/net/KeepalivePacketData;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSlot(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mSlot:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmStartedState(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mStartedState:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmStopReason(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mStopReason:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmType(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mType:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmStartedState(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;I)V
    .registers 2

    .line 0
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mStartedState:I

    return-void
.end method

.method constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/KeepalivePacketData;IIIILjava/io/FileDescriptor;IZ)V
    .registers 16

    .line 198
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->this$0:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 176
    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mStartedState:I

    const/16 v1, -0x1b

    .line 177
    iput v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mStopReason:I

    .line 199
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mCallback:Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

    .line 200
    iput p5, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mPid:I

    .line 201
    iput p6, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mUid:I

    .line 202
    invoke-static {}, Landroid/net/connectivity/com/android/net/module/util/SdkUtil;->isAtLeast26Q2()Z

    move-result v1

    const-string v2, "android.permission.PACKET_KEEPALIVE_OFFLOAD"

    const/4 v3, 0x0

    if-eqz v1, :cond_2a

    .line 203
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->-$$Nest$fgetmContext(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;)Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v2, p5, p6}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    move-result p1

    if-nez p1, :cond_26

    goto :goto_27

    :cond_26
    move v0, v3

    :goto_27
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mPrivileged:Z

    goto :goto_44

    .line 206
    :cond_2a
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->-$$Nest$fgetmContext(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v2, p5, p6}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    move-result v1

    if-eqz v1, :cond_42

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->-$$Nest$fgetmContext(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;)Landroid/content/Context;

    move-result-object p1

    const-string v1, "android.permission.SCHEDULE_PRIORITIZED_ALARM"

    .line 207
    invoke-virtual {p1, v1, p5, p6}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    move-result p1

    if-nez p1, :cond_41

    goto :goto_42

    :cond_41
    move v0, v3

    :cond_42
    :goto_42
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mPrivileged:Z

    .line 211
    :goto_44
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mNai:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    .line 212
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mPacket:Landroid/net/KeepalivePacketData;

    .line 213
    iput p7, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mInterval:I

    .line 214
    iput p8, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mType:I

    .line 215
    iput p10, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mSlot:I

    .line 216
    iput-boolean p11, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mResumed:Z

    .line 223
    const-string p1, "KeepaliveTracker"

    if-eqz p9, :cond_5d

    .line 224
    :try_start_54
    invoke-static {p9}, Landroid/system/Os;->dup(Ljava/io/FileDescriptor;)Ljava/io/FileDescriptor;

    move-result-object p3

    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mFd:Ljava/io/FileDescriptor;

    goto :goto_7f

    :catch_5b
    move-exception p0

    goto :goto_9b

    .line 226
    :cond_5d
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, " calls with null fd"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 227
    iget-boolean p3, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mPrivileged:Z

    if-eqz p3, :cond_93

    const/4 p3, 0x2

    if-eq p8, p3, :cond_8b

    const/4 p3, 0x0

    .line 235
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mFd:Ljava/io/FileDescriptor;
    :try_end_7f
    .catch Landroid/system/ErrnoException; {:try_start_54 .. :try_end_7f} :catch_5b

    .line 243
    :goto_7f
    :try_start_7f
    invoke-interface {p2}, Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-interface {p1, p0, v3}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_86
    .catch Landroid/os/RemoteException; {:try_start_7f .. :try_end_86} :catch_87

    return-void

    .line 245
    :catch_87
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->binderDied()V

    return-void

    .line 232
    :cond_8b
    :try_start_8b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p2, "null fd is not allowed for tcp socket keepalives."

    invoke-direct {p0, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 228
    :cond_93
    new-instance p0, Ljava/lang/SecurityException;

    const-string p2, "null fd is not allowed for unprivileged access."

    invoke-direct {p0, p2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_9b
    .catch Landroid/system/ErrnoException; {:try_start_8b .. :try_end_9b} :catch_5b

    .line 238
    :goto_9b
    const-string p2, "Cannot dup fd: "

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 239
    new-instance p1, Landroid/net/SocketKeepalive$InvalidSocketException;

    const/16 p2, -0x19

    invoke-direct {p1, p2, p0}, Landroid/net/SocketKeepalive$InvalidSocketException;-><init>(ILjava/lang/Throwable;)V

    throw p1
.end method

.method constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/KeepalivePacketData;IILjava/io/FileDescriptor;)V
    .registers 20

    .line 185
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v5

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v6

    const/4 v10, -0x1

    const/4 v11, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object/from16 v4, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move-object/from16 v9, p7

    invoke-direct/range {v0 .. v11}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;-><init>(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/KeepalivePacketData;IIIILjava/io/FileDescriptor;IZ)V

    return-void
.end method

.method private checkInterval()I
    .registers 2

    .line 325
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mInterval:I

    const/16 v0, 0xa

    if-lt p0, v0, :cond_d

    const/16 v0, 0xe10

    if-le p0, v0, :cond_b

    goto :goto_d

    :cond_b
    const/4 p0, 0x0

    return p0

    :cond_d
    :goto_d
    const/16 p0, -0x18

    return p0
.end method

.method private checkLimit()I
    .registers 3

    .line 366
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->this$0:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->-$$Nest$fgetmKeepalives(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;)Ljava/util/HashMap;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mNai:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    if-nez v0, :cond_13

    const/16 p0, -0x14

    return p0

    .line 370
    :cond_13
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->this$0:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->-$$Nest$fgetmSupportedKeepalives(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;)[I

    move-result-object v1

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mNai:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-static {v1, p0}, Landroid/net/util/KeepaliveUtils;->getSupportedKeepalivesForNetworkCapabilities([ILandroid/net/NetworkCapabilities;)I

    move-result p0

    if-nez p0, :cond_26

    const/16 p0, -0x1e

    return p0

    .line 373
    :cond_26
    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    if-le v0, p0, :cond_2f

    const/16 p0, -0x20

    return p0

    :cond_2f
    const/4 p0, 0x0

    return p0
.end method

.method private checkNetworkConnected()I
    .registers 1

    .line 304
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mNai:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkInfo:Landroid/net/NetworkInfo;

    invoke-virtual {p0}, Landroid/net/NetworkInfo;->isConnectedOrConnecting()Z

    move-result p0

    if-nez p0, :cond_d

    const/16 p0, -0x14

    return p0

    :cond_d
    const/4 p0, 0x0

    return p0
.end method

.method private checkPermission()I
    .registers 8

    .line 332
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->this$0:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->-$$Nest$fgetmKeepalives(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;)Ljava/util/HashMap;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mNai:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    if-nez v0, :cond_13

    const/16 p0, -0x14

    return p0

    .line 337
    :cond_13
    iget-boolean v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mPrivileged:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_19

    return v2

    .line 339
    :cond_19
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->this$0:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->-$$Nest$fgetmSupportedKeepalives(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;)[I

    move-result-object v1

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mNai:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    iget-object v3, v3, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-static {v1, v3}, Landroid/net/util/KeepaliveUtils;->getSupportedKeepalivesForNetworkCapabilities([ILandroid/net/NetworkCapabilities;)I

    move-result v1

    .line 343
    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v3, v2

    :cond_30
    :goto_30
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_43

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    .line 344
    iget-boolean v4, v4, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mPrivileged:Z

    if-nez v4, :cond_30

    add-int/lit8 v3, v3, 0x1

    goto :goto_30

    .line 346
    :cond_43
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->this$0:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->-$$Nest$fgetmReservedPrivilegedSlots(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;)I

    move-result v0

    sub-int/2addr v1, v0

    const/16 v0, -0x20

    if-le v3, v1, :cond_4f

    return v0

    .line 352
    :cond_4f
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->this$0:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->-$$Nest$fgetmKeepalives(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;)Ljava/util/HashMap;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v3, v2

    :cond_5e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_87

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/HashMap;

    .line 353
    invoke-virtual {v4}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_72
    :goto_72
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5e

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    .line 354
    iget v5, v5, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mUid:I

    iget v6, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mUid:I

    if-ne v5, v6, :cond_72

    add-int/lit8 v3, v3, 0x1

    goto :goto_72

    .line 359
    :cond_87
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->this$0:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->-$$Nest$fgetmAllowedUnprivilegedSlotsForUid(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;)I

    move-result p0

    if-le v3, p0, :cond_90

    return v0

    :cond_90
    return v2
.end method

.method private checkSourceAddress()I
    .registers 5

    .line 312
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mNai:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    iget-object v0, v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->linkProperties:Landroid/net/LinkProperties;

    invoke-virtual {v0}, Landroid/net/LinkProperties;->getAllAddresses()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_26

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/net/InetAddress;

    .line 313
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mPacket:Landroid/net/KeepalivePacketData;

    invoke-virtual {v3}, Landroid/net/KeepalivePacketData;->getSrcAddress()Ljava/net/InetAddress;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    return v2

    .line 318
    :cond_26
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mPacket:Landroid/net/KeepalivePacketData;

    invoke-virtual {v0}, Landroid/net/KeepalivePacketData;->getSrcAddress()Ljava/net/InetAddress;

    move-result-object v0

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mNai:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->getClatv6SrcAddress()Ljava/net/Inet6Address;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_39

    return v2

    :cond_39
    const/16 p0, -0x15

    return p0
.end method

.method private startedStateString(I)Ljava/lang/String;
    .registers 2

    const/4 p0, 0x1

    if-eq p1, p0, :cond_1c

    const/4 p0, 0x2

    if-eq p1, p0, :cond_19

    const/4 p0, 0x3

    if-eq p1, p0, :cond_16

    const/4 p0, 0x4

    if-ne p1, p0, :cond_f

    .line 258
    const-string p0, "STOPPING"

    return-object p0

    .line 260
    :cond_f
    const-string p0, "Unknown state"

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 257
    :cond_16
    const-string p0, "STARTED"

    return-object p0

    .line 256
    :cond_19
    const-string p0, "STARTING"

    return-object p0

    .line 255
    :cond_1c
    const-string p0, "NOT_STARTED"

    return-object p0
.end method


# virtual methods
.method public binderDied()V
    .registers 2

    const/16 v0, -0xa

    .line 282
    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->stop(I)V

    return-void
.end method

.method getKeepaliveIntervalSec()I
    .registers 1

    .line 296
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mInterval:I

    return p0
.end method

.method public getNai()Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;
    .registers 1

    .line 250
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mNai:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    return-object p0
.end method

.method public getSlot()I
    .registers 1

    .line 292
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mSlot:I

    return p0
.end method

.method public getUid()I
    .registers 1

    .line 300
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mUid:I

    return p0
.end method

.method public isValid()I
    .registers 3

    .line 383
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mNai:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    monitor-enter v0

    .line 384
    :try_start_3
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->checkInterval()I

    move-result v1

    if-nez v1, :cond_10

    .line 385
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->checkLimit()I

    move-result v1

    goto :goto_10

    :catchall_e
    move-exception p0

    goto :goto_24

    :cond_10
    :goto_10
    if-nez v1, :cond_16

    .line 386
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->checkPermission()I

    move-result v1

    :cond_16
    if-nez v1, :cond_1c

    .line 387
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->checkNetworkConnected()I

    move-result v1

    :cond_1c
    if-nez v1, :cond_22

    .line 388
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->checkSourceAddress()I

    move-result v1

    .line 389
    :cond_22
    monitor-exit v0

    return v1

    .line 390
    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_3 .. :try_end_25} :catchall_e

    throw p0
.end method

.method start(I)I
    .registers 7

    .line 403
    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mStartedState:I

    const/16 v1, -0xa

    if-ne v1, v0, :cond_7

    return v1

    .line 404
    :cond_7
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mSlot:I

    .line 405
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->isValid()I

    move-result v0

    if-nez v0, :cond_99

    .line 407
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Starting keepalive "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mSlot:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " on "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mNai:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->toShortString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "KeepaliveTracker"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 408
    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mType:I

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-eq v0, v2, :cond_85

    if-eq v0, v3, :cond_59

    .line 427
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Starting keepalive with unknown type: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mType:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 428
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->this$0:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mNai:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mSlot:I

    const/16 v1, -0x1e

    invoke-virtual {p1, v0, p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->handleStopKeepalive(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;II)V

    return v1

    .line 416
    :cond_59
    :try_start_59
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->this$0:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->-$$Nest$fgetmTcpController(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;)Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mFd:Ljava/io/FileDescriptor;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mCallback:Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

    iget v4, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mSlot:I

    invoke-virtual {v0, v1, v2, v4}, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->startSocketMonitor(Ljava/io/FileDescriptor;Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;I)V
    :try_end_68
    .catch Landroid/net/SocketKeepalive$InvalidSocketException; {:try_start_59 .. :try_end_68} :catch_79

    .line 421
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mPacket:Landroid/net/KeepalivePacketData;

    check-cast v0, Landroid/net/TcpKeepalivePacketData;

    .line 422
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mNai:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-virtual {v1, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->onAddTcpKeepalivePacketFilter(ILandroid/net/TcpKeepalivePacketData;)V

    .line 424
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mNai:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    iget v2, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mInterval:I

    invoke-virtual {v1, p1, v2, v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->onStartTcpSocketKeepalive(IILandroid/net/TcpKeepalivePacketData;)V

    goto :goto_95

    .line 418
    :catch_79
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->this$0:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mNai:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mSlot:I

    const/16 v1, -0x19

    invoke-virtual {p1, v0, p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->handleStopKeepalive(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;II)V

    return v1

    .line 410
    :cond_85
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mPacket:Landroid/net/KeepalivePacketData;

    check-cast v0, Landroid/net/NattKeepalivePacketData;

    .line 411
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mNai:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-virtual {v1, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->onAddNattKeepalivePacketFilter(ILandroid/net/NattKeepalivePacketData;)V

    .line 412
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mNai:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    iget v2, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mInterval:I

    invoke-virtual {v1, p1, v2, v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->onStartNattSocketKeepalive(IILandroid/net/NattKeepalivePacketData;)V

    .line 431
    :goto_95
    iput v3, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mStartedState:I

    const/4 p0, 0x0

    return p0

    .line 434
    :cond_99
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->this$0:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mNai:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mSlot:I

    invoke-virtual {p1, v1, p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->handleStopKeepalive(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;II)V

    return v0
.end method

.method stop(I)V
    .registers 8

    .line 440
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 452
    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mStartedState:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_c3

    const/16 v2, -0xa

    if-ne v0, v2, :cond_e

    goto/16 :goto_c3

    .line 455
    :cond_e
    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mStopReason:I

    const/16 v3, -0x1b

    if-ne v0, v3, :cond_ad

    .line 458
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mStopReason:I

    .line 459
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Stopping keepalive "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mSlot:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " on "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mNai:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-virtual {v3}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->toShortString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ": "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v4, "KeepaliveTracker"

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 461
    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mStartedState:I

    const/4 v5, 0x1

    if-eq v0, v5, :cond_7d

    .line 469
    iput v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mStartedState:I

    .line 470
    iget p1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mType:I

    if-eq p1, v5, :cond_6e

    const/4 v0, 0x2

    if-eq p1, v0, :cond_63

    .line 479
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Stopping keepalive with unknown type: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mType:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_8a

    .line 472
    :cond_63
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->this$0:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->-$$Nest$fgetmTcpController(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;)Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;

    move-result-object p1

    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mSlot:I

    invoke-virtual {p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->stopSocketMonitor(I)V

    .line 475
    :cond_6e
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mNai:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mSlot:I

    invoke-virtual {p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->onStopSocketKeepalive(I)V

    .line 476
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mNai:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mSlot:I

    invoke-virtual {p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->onRemoveKeepalivePacketFilter(I)V

    goto :goto_8a

    .line 465
    :cond_7d
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->this$0:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mNai:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    iget v5, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mSlot:I

    invoke-static {v0, v1, v5}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->-$$Nest$mcleanupStoppedKeepalive(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;I)V

    if-ne v2, p1, :cond_8a

    .line 466
    iput v2, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mStartedState:I

    .line 485
    :cond_8a
    :goto_8a
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mFd:Ljava/io/FileDescriptor;

    if-eqz p1, :cond_c3

    .line 487
    :try_start_8e
    invoke-static {p1}, Landroid/system/Os;->close(Ljava/io/FileDescriptor;)V
    :try_end_91
    .catch Landroid/system/ErrnoException; {:try_start_8e .. :try_end_91} :catch_92

    return-void

    :catch_92
    move-exception p1

    .line 491
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error closing fd for keepalive "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mSlot:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 456
    :cond_ad
    new-instance p1, Ljava/lang/IllegalStateException;

    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mStopReason:I

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unexpected stop reason: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_c3
    :goto_c3
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 264
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "KeepaliveInfo [ type="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " network="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mNai:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    iget-object v1, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " startedState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mStartedState:I

    .line 267
    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->startedStateString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mPacket:Landroid/net/KeepalivePacketData;

    .line 269
    invoke-virtual {v1}, Landroid/net/KeepalivePacketData;->getSrcAddress()Ljava/net/InetAddress;

    move-result-object v1

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mPacket:Landroid/net/KeepalivePacketData;

    invoke-virtual {v2}, Landroid/net/KeepalivePacketData;->getSrcPort()I

    move-result v2

    invoke-static {v1, v2}, Landroid/net/connectivity/com/android/net/module/util/IpUtils;->addressAndPortToString(Ljava/net/InetAddress;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "->"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mPacket:Landroid/net/KeepalivePacketData;

    .line 271
    invoke-virtual {v1}, Landroid/net/KeepalivePacketData;->getDstAddress()Ljava/net/InetAddress;

    move-result-object v1

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mPacket:Landroid/net/KeepalivePacketData;

    invoke-virtual {v2}, Landroid/net/KeepalivePacketData;->getDstPort()I

    move-result v2

    invoke-static {v1, v2}, Landroid/net/connectivity/com/android/net/module/util/IpUtils;->addressAndPortToString(Ljava/net/InetAddress;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " interval="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mInterval:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " uid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mUid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " pid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mPid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " privileged="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mPrivileged:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " packetData="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mPacket:Landroid/net/KeepalivePacketData;

    .line 274
    invoke-virtual {p0}, Landroid/net/KeepalivePacketData;->getPacket()[B

    move-result-object p0

    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/HexDump;->toHexString([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " ]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method unlinkDeathRecipient()V
    .registers 3

    .line 286
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mCallback:Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

    if-eqz v0, :cond_c

    .line 287
    invoke-interface {v0}, Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, p0, v1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    :cond_c
    return-void
.end method

.method public withFd(Ljava/io/FileDescriptor;)Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;
    .registers 14

    .line 500
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->this$0:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mCallback:Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mNai:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mPacket:Landroid/net/KeepalivePacketData;

    iget v5, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mPid:I

    iget v6, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mUid:I

    iget v7, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mInterval:I

    iget v8, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mType:I

    iget v10, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mSlot:I

    const/4 v11, 0x1

    move-object v9, p1

    invoke-direct/range {v0 .. v11}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;-><init>(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/KeepalivePacketData;IIIILjava/io/FileDescriptor;IZ)V

    return-object v0
.end method

.method public withPacketData(Landroid/net/KeepalivePacketData;)Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;
    .registers 14

    .line 509
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->this$0:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mCallback:Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mNai:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    iget v5, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mPid:I

    iget v6, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mUid:I

    iget v7, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mInterval:I

    iget v8, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mType:I

    iget-object v9, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mFd:Ljava/io/FileDescriptor;

    iget v10, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mSlot:I

    iget-boolean v11, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mResumed:Z

    move-object v4, p1

    invoke-direct/range {v0 .. v11}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;-><init>(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/KeepalivePacketData;IIIILjava/io/FileDescriptor;IZ)V

    return-object v0
.end method
