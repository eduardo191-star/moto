.class public Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;
.super Ljava/lang/Object;
.source "KeepaliveTracker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$Dependencies;,
        Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;
    }
.end annotation


# instance fields
.field private final mAllowedUnprivilegedSlotsForUid:I

.field private final mContext:Landroid/content/Context;

.field private final mDependencies:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$Dependencies;

.field private final mKeepalives:Ljava/util/HashMap;

.field private final mReservedPrivilegedSlots:I

.field private final mSupportedKeepalives:[I

.field private final mTcpController:Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;


# direct methods
.method static bridge synthetic -$$Nest$fgetmAllowedUnprivilegedSlotsForUid(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->mAllowedUnprivilegedSlotsForUid:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmKeepalives(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;)Ljava/util/HashMap;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->mKeepalives:Ljava/util/HashMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmReservedPrivilegedSlots(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->mReservedPrivilegedSlots:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSupportedKeepalives(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;)[I
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->mSupportedKeepalives:[I

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTcpController(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;)Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->mTcpController:Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcleanupStoppedKeepalive(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->cleanupStoppedKeepalive(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;)V
    .registers 5

    .line 119
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;

    invoke-direct {v0, p2}, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;-><init>(Landroid/os/Handler;)V

    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$Dependencies;

    invoke-direct {v1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$Dependencies;-><init>()V

    invoke-direct {p0, p1, p2, v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;-><init>(Landroid/content/Context;Landroid/os/Handler;Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$Dependencies;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$Dependencies;)V
    .registers 5

    .line 124
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 97
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->mKeepalives:Ljava/util/HashMap;

    .line 125
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->mTcpController:Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;

    .line 126
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->mContext:Landroid/content/Context;

    .line 127
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$Dependencies;

    .line 129
    invoke-virtual {p4, p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$Dependencies;->getSupportedKeepalives(Landroid/content/Context;)[I

    move-result-object p2

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->mSupportedKeepalives:[I

    .line 131
    invoke-virtual {p4, p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$Dependencies;->createConnectivityResources(Landroid/content/Context;)Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

    move-result-object p1

    .line 132
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;->get()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f0a000c

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p2

    iput p2, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->mReservedPrivilegedSlots:I

    .line 134
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;->get()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f0a0004

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->mAllowedUnprivilegedSlotsForUid:I

    return-void
.end method

.method private cleanupStoppedKeepalive(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;I)V
    .registers 12

    .line 629
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->toShortString(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Ljava/lang/String;

    move-result-object v0

    .line 630
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->mKeepalives:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/HashMap;

    .line 631
    const-string v2, "KeepaliveTracker"

    if-nez v1, :cond_22

    .line 632
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Attempt to remove keepalive on nonexistent network "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 635
    :cond_22
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    .line 636
    const-string v4, " on "

    if-nez v3, :cond_48

    .line 637
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Attempt to remove nonexistent keepalive "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 644
    :cond_48
    invoke-static {v3}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->-$$Nest$fgetmStopReason(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;)I

    move-result v5

    const/4 v6, 0x1

    if-eq v5, v6, :cond_7f

    .line 646
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 647
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Remove keepalive "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 648
    invoke-virtual {v1}, Ljava/util/HashMap;->size()I

    move-result v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " remains."

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 647
    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_9b

    .line 650
    :cond_7f
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Pause keepalive "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", keep slot reserved"

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 652
    :goto_9b
    invoke-virtual {v1}, Ljava/util/HashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a6

    .line 653
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->mKeepalives:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_a6
    if-nez v5, :cond_c1

    .line 659
    :try_start_a8
    iget-object p0, v3, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mCallback:Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

    invoke-interface {p0}, Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;->onStopped()V
    :try_end_ad
    .catch Landroid/os/RemoteException; {:try_start_a8 .. :try_end_ad} :catch_af

    goto/16 :goto_122

    .line 661
    :catch_af
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Discarded onStop callback: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_122

    :cond_c1
    if-ne v5, v6, :cond_db

    .line 665
    :try_start_c3
    iget-object p0, v3, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mCallback:Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

    invoke-interface {p0}, Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;->onPaused()V
    :try_end_c8
    .catch Landroid/os/RemoteException; {:try_start_c3 .. :try_end_c8} :catch_c9

    goto :goto_122

    .line 667
    :catch_c9
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Discarded onPaused callback: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_122

    :cond_db
    const/4 p1, -0x2

    if-ne v5, p1, :cond_f6

    .line 671
    :try_start_de
    iget-object p0, v3, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mCallback:Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

    invoke-interface {p0}, Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;->onDataReceived()V
    :try_end_e3
    .catch Landroid/os/RemoteException; {:try_start_de .. :try_end_e3} :catch_e4

    goto :goto_122

    .line 673
    :catch_e4
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Discarded onDataReceived callback: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_122

    :cond_f6
    const/16 p1, -0x1b

    if-eq v5, p1, :cond_126

    const/16 p1, -0x21

    if-ne v5, p1, :cond_11d

    .line 690
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Keepalive on slot "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " can\'t be stopped : "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 691
    iget-object p1, v3, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mCallback:Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

    invoke-virtual {p0, p1, v5}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->notifyErrorCallback(Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;I)V

    goto :goto_122

    .line 693
    :cond_11d
    iget-object p1, v3, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mCallback:Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

    invoke-virtual {p0, p1, v5}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->notifyErrorCallback(Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;I)V

    .line 696
    :goto_122
    invoke-virtual {v3}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->unlinkDeathRecipient()V

    return-void

    .line 676
    :cond_126
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Unexpected stop reason: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private findFirstFreeSlot(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)I
    .registers 3

    .line 524
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->mKeepalives:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    if-nez v0, :cond_14

    .line 526
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 527
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->mKeepalives:Ljava/util/HashMap;

    invoke-virtual {p0, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_14
    const/4 p0, 0x1

    .line 533
    :goto_15
    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result p1

    if-gt p0, p1, :cond_29

    .line 534
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_26

    goto :goto_29

    :cond_26
    add-int/lit8 p0, p0, 0x1

    goto :goto_15

    :cond_29
    :goto_29
    return p0
.end method

.method private handleUpdateKeepaliveForClat(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;)Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;
    .registers 5

    .line 570
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$Dependencies;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$Dependencies;->isAddressTranslationEnabled(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_b

    goto :goto_12

    .line 573
    :cond_b
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->-$$Nest$fgetmType(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;)I

    move-result p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_13

    :goto_12
    return-object p1

    .line 575
    :cond_13
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->-$$Nest$fgetmPacket(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;)Landroid/net/KeepalivePacketData;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/KeepalivePacketData;->getSrcAddress()Ljava/net/InetAddress;

    move-result-object p0

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->getNai()Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->getClatv4SrcAddress()Ljava/net/Inet4Address;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2a

    goto :goto_43

    .line 577
    :cond_2a
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->-$$Nest$fgetmPacket(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;)Landroid/net/KeepalivePacketData;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/KeepalivePacketData;->getDstAddress()Ljava/net/InetAddress;

    move-result-object p0

    .line 579
    instance-of v0, p0, Ljava/net/Inet4Address;

    if-nez v0, :cond_37

    goto :goto_43

    .line 581
    :cond_37
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->getNai()Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    move-result-object v0

    check-cast p0, Ljava/net/Inet4Address;

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->translateV4toClatV6(Ljava/net/Inet4Address;)Ljava/net/Inet6Address;

    move-result-object p0

    if-nez p0, :cond_44

    :goto_43
    return-object p1

    .line 585
    :cond_44
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->-$$Nest$fgetmPacket(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;)Landroid/net/KeepalivePacketData;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/KeepalivePacketData;->getSrcPort()I

    move-result v0

    .line 587
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->getNai()Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->getClatv6SrcAddress()Ljava/net/Inet6Address;

    move-result-object v1

    const/16 v2, 0x1194

    .line 586
    invoke-static {v1, v0, p0, v2}, Landroid/net/NattKeepalivePacketData;->nattKeepalivePacket(Ljava/net/InetAddress;ILjava/net/InetAddress;I)Landroid/net/NattKeepalivePacketData;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->withPacketData(Landroid/net/KeepalivePacketData;)Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    move-result-object p0

    .line 588
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Src is clat v4 address. Convert from "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " to "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "KeepaliveTracker"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object p0
.end method

.method public static isNattKeepaliveSocketValid(Ljava/io/FileDescriptor;I)Z
    .registers 2

    .line 0
    if-nez p0, :cond_4

    const/4 p0, 0x0

    return p0

    :cond_4
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public dump(Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;)V
    .registers 8

    .line 950
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Supported Socket keepalives: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->mSupportedKeepalives:[I

    invoke-static {v1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 951
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Reserved Privileged keepalives: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->mReservedPrivilegedSlots:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 952
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Allowed Unprivileged keepalives per uid: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->mAllowedUnprivilegedSlotsForUid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 953
    const-string v0, "Socket keepalives:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 954
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 955
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->mKeepalives:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    .line 956
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->toShortString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 957
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 958
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->mKeepalives:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_75
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_af

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 959
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->mKeepalives:Ljava/util/HashMap;

    invoke-virtual {v5, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/HashMap;

    invoke-virtual {v5, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    .line 960
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ": "

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_75

    .line 962
    :cond_af
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    goto :goto_4f

    .line 964
    :cond_b3
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    return-void
.end method

.method public finalizePausedKeepalive(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;I)V
    .registers 5

    const/4 v0, 0x1

    .line 709
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->-$$Nest$fgetmStopReason(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;)I

    move-result v1

    if-ne v0, v1, :cond_48

    .line 712
    const-string v0, "KeepaliveTracker"

    if-nez p2, :cond_17

    .line 714
    :try_start_b
    iget-object p2, p1, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mCallback:Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

    invoke-interface {p2}, Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;->onStopped()V
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_10} :catch_11

    goto :goto_1c

    .line 716
    :catch_11
    const-string p2, "Discarded onStopped callback while finalizing paused keepalive"

    invoke-static {v0, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1c

    .line 719
    :cond_17
    iget-object v1, p1, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mCallback:Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

    invoke-virtual {p0, v1, p2}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->notifyErrorCallback(Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;I)V

    .line 722
    :goto_1c
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->mKeepalives:Ljava/util/HashMap;

    iget-object p2, p1, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mNai:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-virtual {p0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/HashMap;

    if-nez p0, :cond_3c

    .line 724
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Attempt to finalize keepalive on nonexistent network "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mNai:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 727
    :cond_3c
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->-$$Nest$fgetmSlot(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 710
    :cond_48
    const-string p0, "Keepalive is not paused"

    invoke-static {p0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public handleEventSocketKeepalive(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;II)Z
    .registers 12

    .line 739
    :try_start_0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->mKeepalives:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;
    :try_end_12
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_12} :catch_13

    goto :goto_14

    :catch_13
    const/4 v0, 0x0

    .line 741
    :goto_14
    const-string v1, ","

    const-string v2, "Event 213,"

    const-string v3, " on "

    const/4 v4, 0x1

    const-string v5, "KeepaliveTracker"

    if-nez v0, :cond_47

    .line 742
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " for unknown keepalive "

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 743
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->toShortString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 742
    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v4

    :cond_47
    const/4 v6, 0x2

    .line 762
    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->-$$Nest$fgetmStartedState(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;)I

    move-result v7

    if-ne v6, v7, :cond_c8

    if-nez p3, :cond_a0

    .line 765
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p3, "Started keepalive "

    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->toShortString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x3

    .line 766
    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->-$$Nest$fputmStartedState(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;I)V

    .line 768
    :try_start_6f
    iget-boolean p0, v0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mResumed:Z
    :try_end_71
    .catch Landroid/os/RemoteException; {:try_start_6f .. :try_end_71} :catch_7d

    .line 771
    iget-object p1, v0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mCallback:Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

    if-eqz p0, :cond_79

    .line 769
    :try_start_75
    invoke-interface {p1}, Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;->onResumed()V

    goto :goto_9f

    .line 771
    :cond_79
    invoke-interface {p1}, Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;->onStarted()V
    :try_end_7c
    .catch Landroid/os/RemoteException; {:try_start_75 .. :try_end_7c} :catch_7d

    goto :goto_9f

    .line 774
    :catch_7d
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Discarded "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p1, v0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mResumed:Z

    if-eqz p1, :cond_8b

    const-string p1, "onResumed"

    goto :goto_8d

    :cond_8b
    const-string p1, "onStarted"

    :goto_8d
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " callback for slot "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_9f
    return v4

    .line 779
    :cond_a0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to start keepalive "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->toShortString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 782
    invoke-virtual {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->handleStopKeepalive(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;II)V

    const/4 p0, 0x0

    return p0

    :cond_c8
    const/4 v6, 0x4

    .line 785
    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->-$$Nest$fgetmStartedState(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;)I

    move-result v7

    if-ne v6, v7, :cond_f9

    .line 787
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Stopped keepalive "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->toShortString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " stopped: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v5, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 789
    invoke-static {v0, v4}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->-$$Nest$fputmStartedState(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;I)V

    .line 790
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->cleanupStoppedKeepalive(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;I)V

    return v4

    .line 793
    :cond_f9
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " for keepalive in wrong state: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 794
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 793
    invoke-static {v5, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return v4
.end method

.method public handleStartKeepalive(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;)Landroid/util/Pair;
    .registers 5

    .line 551
    :try_start_0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->handleUpdateKeepaliveForClat(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;)Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    move-result-object p1
    :try_end_4
    .catch Landroid/net/SocketKeepalive$InvalidSocketException; {:try_start_0 .. :try_end_4} :catch_35
    .catch Landroid/net/InvalidPacketException; {:try_start_0 .. :try_end_4} :catch_35

    .line 559
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->getNai()Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    move-result-object v0

    const/4 v1, -0x1

    .line 562
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->-$$Nest$fgetmSlot(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;)I

    move-result v2

    if-eq v1, v2, :cond_14

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->-$$Nest$fgetmSlot(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;)I

    move-result v1

    goto :goto_18

    :cond_14
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->findFirstFreeSlot(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)I

    move-result v1

    .line 563
    :goto_18
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->mKeepalives:Ljava/util/HashMap;

    invoke-virtual {p0, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/HashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 565
    new-instance p0, Landroid/util/Pair;

    invoke-virtual {p1, v1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->start(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    .line 553
    :catch_35
    const-string v0, "KeepaliveTracker"

    const-string v1, "Fail to construct keepalive packet"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 554
    iget-object v0, p1, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mCallback:Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

    const/16 v1, -0x15

    invoke-virtual {p0, v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->notifyErrorCallback(Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;I)V

    .line 556
    new-instance p0, Landroid/util/Pair;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0
.end method

.method public handleStopAllKeepalives(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;I)V
    .registers 9

    .line 593
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->mKeepalives:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    if-eqz v0, :cond_35

    .line 595
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 596
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x0

    :goto_18
    if-ge v2, v0, :cond_35

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    .line 601
    invoke-static {v3}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->-$$Nest$fgetmStopReason(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;)I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_2a

    goto :goto_18

    .line 603
    :cond_2a
    invoke-virtual {v3, p2}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->stop(I)V

    .line 606
    invoke-static {v3}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->-$$Nest$fgetmSlot(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;)I

    move-result v3

    invoke-direct {p0, p1, v3}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->cleanupStoppedKeepalive(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;I)V

    goto :goto_18

    :cond_35
    return-void
.end method

.method public handleStopKeepalive(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;II)V
    .registers 6

    .line 612
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->toShortString(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Ljava/lang/String;

    move-result-object v0

    .line 613
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->mKeepalives:Ljava/util/HashMap;

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/HashMap;

    .line 614
    const-string p1, "KeepaliveTracker"

    if-nez p0, :cond_22

    .line 615
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Attempt to stop keepalive on nonexistent network "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 618
    :cond_22
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    if-nez p0, :cond_48

    .line 620
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p3, "Attempt to stop nonexistent keepalive "

    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " on "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 623
    :cond_48
    invoke-virtual {p0, p3}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->stop(I)V

    return-void
.end method

.method public makeNattKeepaliveInfo(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Ljava/io/FileDescriptor;IILandroid/net/connectivity/android/net/ISocketKeepaliveCallback;Ljava/lang/String;Ljava/lang/String;I)Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;
    .registers 18

    .line 911
    invoke-static/range {p2 .. p3}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->isNattKeepaliveSocketValid(Ljava/io/FileDescriptor;I)Z

    move-result v1

    const/4 v2, 0x0

    const/16 v3, -0x19

    if-nez v1, :cond_d

    .line 912
    invoke-virtual {p0, p5, v3}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->notifyErrorCallback(Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;I)V

    return-object v2

    .line 919
    :cond_d
    :try_start_d
    invoke-static {p2}, Landroid/system/Os;->getsockname(Ljava/io/FileDescriptor;)Ljava/net/SocketAddress;

    move-result-object v1

    .line 920
    check-cast v1, Ljava/net/InetSocketAddress;

    invoke-virtual {v1}, Ljava/net/InetSocketAddress;->getPort()I

    move-result v6
    :try_end_17
    .catch Landroid/system/ErrnoException; {:try_start_d .. :try_end_17} :catch_26

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p4

    move-object v4, p5

    move-object v5, p6

    move-object/from16 v7, p7

    move/from16 v8, p8

    .line 927
    invoke-virtual/range {v0 .. v8}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->makeNattKeepaliveInfo(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Ljava/io/FileDescriptor;ILandroid/net/connectivity/android/net/ISocketKeepaliveCallback;Ljava/lang/String;ILjava/lang/String;I)Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    move-result-object v0

    return-object v0

    .line 922
    :catch_26
    invoke-virtual {p0, p5, v3}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->notifyErrorCallback(Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;I)V

    return-object v2
.end method

.method public makeNattKeepaliveInfo(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Ljava/io/FileDescriptor;ILandroid/net/connectivity/android/net/ISocketKeepaliveCallback;Ljava/lang/String;ILjava/lang/String;I)Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;
    .registers 19

    .line 813
    const-string v8, "KeepaliveTracker"

    const/4 v9, 0x0

    if-nez p1, :cond_b

    const/16 v0, -0x14

    .line 814
    invoke-virtual {p0, p4, v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->notifyErrorCallback(Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;I)V

    return-object v9

    .line 820
    :cond_b
    :try_start_b
    invoke-static {p5}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    .line 821
    invoke-static/range {p7 .. p7}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v3
    :try_end_13
    .catch Ljava/lang/IllegalArgumentException; {:try_start_b .. :try_end_13} :catch_52

    const/16 v4, 0x1194

    move/from16 v5, p6

    .line 830
    :try_start_17
    invoke-static {v0, v5, v3, v4}, Landroid/net/NattKeepalivePacketData;->nattKeepalivePacket(Ljava/net/InetAddress;ILjava/net/InetAddress;I)Landroid/net/NattKeepalivePacketData;

    move-result-object v4
    :try_end_1b
    .catch Landroid/net/InvalidPacketException; {:try_start_17 .. :try_end_1b} :catch_44

    .line 839
    :try_start_1b
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    const/4 v6, 0x1

    move-object v1, p0

    move-object v3, p1

    move-object v7, p2

    move v5, p3

    move-object v2, p4

    invoke-direct/range {v0 .. v7}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;-><init>(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/KeepalivePacketData;IILjava/io/FileDescriptor;)V
    :try_end_26
    .catch Landroid/net/SocketKeepalive$InvalidSocketException; {:try_start_1b .. :try_end_26} :catch_38
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1b .. :try_end_26} :catch_38
    .catch Ljava/lang/SecurityException; {:try_start_1b .. :try_end_26} :catch_38

    .line 846
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Created keepalive: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v8, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    :catch_38
    move-exception v0

    .line 842
    const-string v3, "Fail to construct keepalive"

    invoke-static {v8, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/16 v0, -0x19

    .line 843
    invoke-virtual {p0, p4, v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->notifyErrorCallback(Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;I)V

    return-object v9

    :catch_44
    move-exception v0

    .line 833
    const-string v3, "Fail to construct keepalive packet"

    invoke-static {v8, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 834
    invoke-virtual {v0}, Landroid/net/InvalidPacketException;->getError()I

    move-result v0

    invoke-virtual {p0, p4, v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->notifyErrorCallback(Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;I)V

    return-object v9

    :catch_52
    move-exception v0

    .line 823
    const-string v3, "Fail to construct address"

    invoke-static {v8, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/16 v0, -0x15

    .line 824
    invoke-virtual {p0, p4, v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->notifyErrorCallback(Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;I)V

    return-object v9
.end method

.method public makeTcpKeepaliveInfo(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Ljava/io/FileDescriptor;ILandroid/net/connectivity/android/net/ISocketKeepaliveCallback;)Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;
    .registers 16

    .line 865
    const-string v1, "KeepaliveTracker"

    const/4 v2, 0x0

    if-nez p1, :cond_b

    const/16 p1, -0x14

    .line 866
    invoke-virtual {p0, p4, p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->notifyErrorCallback(Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;I)V

    return-object v2

    .line 872
    :cond_b
    :try_start_b
    invoke-static {p2}, Landroid/net/connectivity/com/android/server/connectivity/TcpKeepaliveController;->getTcpKeepalivePacket(Ljava/io/FileDescriptor;)Landroid/net/TcpKeepalivePacketData;

    move-result-object v7
    :try_end_f
    .catch Landroid/net/SocketKeepalive$InvalidSocketException; {:try_start_b .. :try_end_f} :catch_5a
    .catch Landroid/net/InvalidPacketException; {:try_start_b .. :try_end_f} :catch_4e

    .line 882
    :try_start_f
    new-instance v3, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;
    :try_end_11
    .catch Landroid/net/SocketKeepalive$InvalidSocketException; {:try_start_f .. :try_end_11} :catch_33
    .catch Ljava/lang/IllegalArgumentException; {:try_start_f .. :try_end_11} :catch_33
    .catch Ljava/lang/SecurityException; {:try_start_f .. :try_end_11} :catch_33

    const/4 v9, 0x2

    move-object v4, p0

    move-object v6, p1

    move-object v10, p2

    move v8, p3

    move-object v5, p4

    :try_start_17
    invoke-direct/range {v3 .. v10}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;-><init>(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/KeepalivePacketData;IILjava/io/FileDescriptor;)V
    :try_end_1a
    .catch Landroid/net/SocketKeepalive$InvalidSocketException; {:try_start_17 .. :try_end_1a} :catch_30
    .catch Ljava/lang/IllegalArgumentException; {:try_start_17 .. :try_end_1a} :catch_30
    .catch Ljava/lang/SecurityException; {:try_start_17 .. :try_end_1a} :catch_30

    .line 889
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Created keepalive: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    :catch_30
    move-exception v0

    :goto_31
    move-object p0, v0

    goto :goto_37

    :catch_33
    move-exception v0

    move-object v4, p0

    move-object v5, p4

    goto :goto_31

    .line 885
    :goto_37
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Fail to construct keepalive e="

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p0, -0x19

    .line 886
    invoke-virtual {v4, v5, p0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->notifyErrorCallback(Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;I)V

    return-object v2

    :catch_4e
    move-exception v0

    move-object v4, p0

    move-object v5, p4

    move-object p0, v0

    .line 877
    invoke-virtual {p0}, Landroid/net/InvalidPacketException;->getError()I

    move-result p0

    invoke-virtual {v4, v5, p0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->notifyErrorCallback(Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;I)V

    return-object v2

    :catch_5a
    move-exception v0

    move-object v4, p0

    move-object v5, p4

    move-object p0, v0

    .line 874
    iget p0, p0, Landroid/net/SocketKeepalive$InvalidSocketException;->error:I

    invoke-virtual {v4, v5, p0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;->notifyErrorCallback(Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;I)V

    return-object v2
.end method

.method notifyErrorCallback(Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;I)V
    .registers 3

    .line 517
    :try_start_0
    invoke-interface {p1, p2}, Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;->onError(I)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    .line 519
    :catch_4
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Discarded onError("

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ") callback"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "KeepaliveTracker"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
