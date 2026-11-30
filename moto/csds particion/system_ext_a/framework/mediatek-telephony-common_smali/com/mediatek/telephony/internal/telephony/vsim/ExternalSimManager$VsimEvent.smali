.class public Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;
.super Ljava/lang/Object;
.source "ExternalSimManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "VsimEvent"
.end annotation


# static fields
.field public static final blacklist DEFAULT_MAX_DATA_LENGTH:I = 0x200


# instance fields
.field private blacklist mData:[B

.field private blacklist mDataLen:I

.field private blacklist mEventMaxDataLen:I

.field private blacklist mMessageId:I

.field private blacklist mReadOffset:I

.field private blacklist mSlotId:I

.field private blacklist mTransactionId:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmTransactionId(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mTransactionId:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmMessageId(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mMessageId:I

    return-void
.end method

.method public constructor blacklist <init>(II)V
    .registers 4
    .param p1, "transactionId"    # I
    .param p2, "messageId"    # I

    .line 642
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;-><init>(III)V

    .line 643
    return-void
.end method

.method public constructor blacklist <init>(III)V
    .registers 5
    .param p1, "transactionId"    # I
    .param p2, "messageId"    # I
    .param p3, "slotId"    # I

    .line 653
    const/16 v0, 0x200

    invoke-direct {p0, p1, p2, v0, p3}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;-><init>(IIII)V

    .line 654
    return-void
.end method

.method public constructor blacklist <init>(IIII)V
    .registers 6
    .param p1, "transactionId"    # I
    .param p2, "messageId"    # I
    .param p3, "length"    # I
    .param p4, "slotId"    # I

    .line 664
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 633
    const/16 v0, 0x200

    iput v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mEventMaxDataLen:I

    .line 665
    iput p1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mTransactionId:I

    .line 666
    iput p2, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mMessageId:I

    .line 667
    iput p4, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mSlotId:I

    .line 668
    iput p3, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mEventMaxDataLen:I

    .line 669
    iget v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mEventMaxDataLen:I

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mData:[B

    .line 670
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mDataLen:I

    .line 671
    iput v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mReadOffset:I

    .line 672
    return-void
.end method


# virtual methods
.method public blacklist getByte()I
    .registers 4

    .line 842
    const/4 v0, 0x0

    .line 843
    .local v0, "ret":I
    monitor-enter p0

    .line 844
    :try_start_2
    iget-object v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mData:[B

    iget v2, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mReadOffset:I

    aget-byte v1, v1, v2

    and-int/lit16 v0, v1, 0xff

    .line 845
    iget v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mReadOffset:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mReadOffset:I

    .line 846
    monitor-exit p0

    .line 847
    return v0

    .line 846
    :catchall_12
    move-exception v1

    monitor-exit p0
    :try_end_14
    .catchall {:try_start_2 .. :try_end_14} :catchall_12

    throw v1
.end method

.method public blacklist getBytes(I)[B
    .registers 6
    .param p1, "length"    # I

    .line 851
    monitor-enter p0

    .line 852
    :try_start_1
    iget v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mDataLen:I

    iget v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mReadOffset:I

    sub-int/2addr v0, v1

    if-le p1, v0, :cond_b

    .line 853
    monitor-exit p0

    const/4 v0, 0x0

    return-object v0

    .line 856
    :cond_b
    new-array v0, p1, [B

    .line 858
    .local v0, "ret":[B
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_e
    if-ge v1, p1, :cond_21

    .line 859
    iget-object v2, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mData:[B

    iget v3, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mReadOffset:I

    aget-byte v2, v2, v3

    aput-byte v2, v0, v1

    .line 860
    iget v2, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mReadOffset:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mReadOffset:I

    .line 858
    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    .line 862
    .end local v1    # "i":I
    :cond_21
    monitor-exit p0

    return-object v0

    .line 863
    .end local v0    # "ret":[B
    :catchall_23
    move-exception v0

    monitor-exit p0
    :try_end_25
    .catchall {:try_start_1 .. :try_end_25} :catchall_23

    throw v0
.end method

.method public blacklist getData()[B
    .registers 5

    .line 758
    monitor-enter p0

    .line 759
    :try_start_1
    iget v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mDataLen:I

    new-array v0, v0, [B

    .line 760
    .local v0, "tempData":[B
    iget-object v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mData:[B

    iget v2, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mDataLen:I

    const/4 v3, 0x0

    invoke-static {v1, v3, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 761
    monitor-exit p0

    return-object v0

    .line 762
    .end local v0    # "tempData":[B
    :catchall_f
    move-exception v0

    monitor-exit p0
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_f

    throw v0
.end method

.method public blacklist getDataByReadOffest()[B
    .registers 6

    .line 772
    monitor-enter p0

    .line 773
    :try_start_1
    iget v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mDataLen:I

    iget v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mReadOffset:I

    sub-int/2addr v0, v1

    new-array v0, v0, [B

    .line 774
    .local v0, "tempData":[B
    iget-object v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mData:[B

    iget v2, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mReadOffset:I

    iget v3, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mDataLen:I

    iget v4, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mReadOffset:I

    sub-int/2addr v3, v4

    const/4 v4, 0x0

    invoke-static {v1, v2, v0, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 775
    monitor-exit p0

    return-object v0

    .line 776
    .end local v0    # "tempData":[B
    :catchall_17
    move-exception v0

    monitor-exit p0
    :try_end_19
    .catchall {:try_start_1 .. :try_end_19} :catchall_17

    throw v0
.end method

.method public blacklist getDataLen()I
    .registers 2

    .line 766
    monitor-enter p0

    .line 767
    :try_start_1
    iget v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mDataLen:I

    monitor-exit p0

    return v0

    .line 768
    :catchall_5
    move-exception v0

    monitor-exit p0
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_5

    throw v0
.end method

.method public blacklist getFirstSlotId()I
    .registers 9

    .line 797
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSimCount()I

    move-result v0

    .line 799
    .local v0, "simCount":I
    invoke-virtual {p0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getSlotBitMask()I

    move-result v1

    add-int/lit8 v2, v0, -0x1

    const/4 v3, 0x1

    shl-int v2, v3, v2

    const/4 v4, 0x0

    const-string v5, "getFirstSlotId, invalid slot id: "

    const-string v6, "ExternalSimMgr"

    if-le v1, v2, :cond_31

    .line 800
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getSlotBitMask()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v1}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 801
    return v4

    .line 804
    :cond_31
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_32
    if-ge v1, v0, :cond_41

    .line 805
    invoke-virtual {p0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getSlotBitMask()I

    move-result v2

    shl-int v7, v3, v1

    and-int/2addr v2, v7

    if-eqz v2, :cond_3e

    .line 806
    return v1

    .line 804
    :cond_3e
    add-int/lit8 v1, v1, 0x1

    goto :goto_32

    .line 809
    .end local v1    # "i":I
    :cond_41
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getSlotBitMask()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v1}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 810
    return v4
.end method

.method public blacklist getInt()I
    .registers 6

    .line 818
    const/4 v0, 0x0

    .line 819
    .local v0, "ret":I
    monitor-enter p0

    .line 820
    :try_start_2
    iget-object v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mData:[B

    array-length v1, v1

    const/4 v2, 0x4

    if-lt v1, v2, :cond_3d

    .line 821
    iget-object v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mData:[B

    iget v3, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mReadOffset:I

    add-int/lit8 v3, v3, 0x3

    aget-byte v1, v1, v3

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x18

    iget-object v3, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mData:[B

    iget v4, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mReadOffset:I

    add-int/lit8 v4, v4, 0x2

    aget-byte v3, v3, v4

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x10

    or-int/2addr v1, v3

    iget-object v3, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mData:[B

    iget v4, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mReadOffset:I

    add-int/lit8 v4, v4, 0x1

    aget-byte v3, v3, v4

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v1, v3

    iget-object v3, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mData:[B

    iget v4, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mReadOffset:I

    aget-byte v3, v3, v4

    and-int/lit16 v3, v3, 0xff

    or-int v0, v1, v3

    .line 825
    iget v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mReadOffset:I

    add-int/2addr v1, v2

    iput v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mReadOffset:I

    .line 827
    :cond_3d
    monitor-exit p0

    .line 828
    return v0

    .line 827
    :catchall_3f
    move-exception v1

    monitor-exit p0
    :try_end_41
    .catchall {:try_start_2 .. :try_end_41} :catchall_3f

    throw v1
.end method

.method public blacklist getMessageId()I
    .registers 2

    .line 780
    iget v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mMessageId:I

    return v0
.end method

.method public blacklist getShort()I
    .registers 5

    .line 832
    const/4 v0, 0x0

    .line 833
    .local v0, "ret":I
    monitor-enter p0

    .line 834
    :try_start_2
    iget-object v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mData:[B

    iget v2, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mReadOffset:I

    add-int/lit8 v2, v2, 0x1

    aget-byte v1, v1, v2

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    iget-object v2, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mData:[B

    iget v3, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mReadOffset:I

    aget-byte v2, v2, v3

    and-int/lit16 v2, v2, 0xff

    or-int v0, v1, v2

    .line 835
    iget v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mReadOffset:I

    add-int/lit8 v1, v1, 0x2

    iput v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mReadOffset:I

    .line 836
    monitor-exit p0

    .line 837
    return v0

    .line 836
    :catchall_20
    move-exception v1

    monitor-exit p0
    :try_end_22
    .catchall {:try_start_2 .. :try_end_22} :catchall_20

    throw v1
.end method

.method public blacklist getSlotBitMask()I
    .registers 2

    .line 790
    iget v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mSlotId:I

    return v0
.end method

.method public blacklist getString(I)Ljava/lang/String;
    .registers 6
    .param p1, "len"    # I

    .line 867
    new-array v0, p1, [B

    .line 869
    .local v0, "buf":[B
    monitor-enter p0

    .line 870
    :try_start_3
    iget-object v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mData:[B

    iget v2, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mReadOffset:I

    const/4 v3, 0x0

    invoke-static {v1, v2, v0, v3, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 871
    iget v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mReadOffset:I

    add-int/2addr v1, p1

    iput v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mReadOffset:I

    .line 872
    monitor-exit p0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_1b

    .line 874
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 872
    :catchall_1b
    move-exception v1

    :try_start_1c
    monitor-exit p0
    :try_end_1d
    .catchall {:try_start_1c .. :try_end_1d} :catchall_1b

    throw v1
.end method

.method public blacklist getTransactionId()I
    .registers 2

    .line 814
    iget v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mTransactionId:I

    return v0
.end method

.method public blacklist putByte(I)I
    .registers 5
    .param p1, "value"    # I

    .line 709
    monitor-enter p0

    .line 710
    :try_start_1
    iget v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mDataLen:I

    iget v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mEventMaxDataLen:I

    add-int/lit8 v1, v1, -0x1

    if-le v0, v1, :cond_c

    .line 711
    monitor-exit p0

    const/4 v0, -0x1

    return v0

    .line 714
    :cond_c
    iget-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mData:[B

    iget v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mDataLen:I

    and-int/lit16 v2, p1, 0xff

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    .line 715
    iget v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mDataLen:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mDataLen:I

    .line 716
    monitor-exit p0

    .line 717
    const/4 v0, 0x0

    return v0

    .line 716
    :catchall_1e
    move-exception v0

    monitor-exit p0
    :try_end_20
    .catchall {:try_start_1 .. :try_end_20} :catchall_1e

    throw v0
.end method

.method public blacklist putBytes([B)I
    .registers 6
    .param p1, "value"    # [B

    .line 744
    monitor-enter p0

    .line 745
    :try_start_1
    array-length v0, p1

    .line 747
    .local v0, "len":I
    iget v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mEventMaxDataLen:I

    if-le v0, v1, :cond_9

    .line 748
    monitor-exit p0

    const/4 v1, -0x1

    return v1

    .line 751
    :cond_9
    iget-object v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mData:[B

    iget v2, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mDataLen:I

    const/4 v3, 0x0

    invoke-static {p1, v3, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 752
    iget v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mDataLen:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mDataLen:I

    .line 753
    .end local v0    # "len":I
    monitor-exit p0

    .line 754
    return v3

    .line 753
    :catchall_18
    move-exception v0

    monitor-exit p0
    :try_end_1a
    .catchall {:try_start_1 .. :try_end_1a} :catchall_18

    throw v0
.end method

.method public blacklist putInt(I)I
    .registers 7
    .param p1, "value"    # I

    .line 681
    monitor-enter p0

    .line 682
    :try_start_1
    iget v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mDataLen:I

    iget v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mEventMaxDataLen:I

    const/4 v2, 0x4

    sub-int/2addr v1, v2

    if-le v0, v1, :cond_c

    .line 683
    monitor-exit p0

    const/4 v0, -0x1

    return v0

    .line 686
    :cond_c
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_d
    if-ge v0, v2, :cond_25

    .line 687
    iget-object v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mData:[B

    iget v3, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mDataLen:I

    mul-int/lit8 v4, v0, 0x8

    shr-int v4, p1, v4

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    aput-byte v4, v1, v3

    .line 688
    iget v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mDataLen:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mDataLen:I

    .line 686
    add-int/lit8 v0, v0, 0x1

    goto :goto_d

    .line 690
    .end local v0    # "i":I
    :cond_25
    monitor-exit p0

    .line 691
    const/4 v0, 0x0

    return v0

    .line 690
    :catchall_28
    move-exception v0

    monitor-exit p0
    :try_end_2a
    .catchall {:try_start_1 .. :try_end_2a} :catchall_28

    throw v0
.end method

.method public blacklist putShort(I)I
    .registers 7
    .param p1, "value"    # I

    .line 695
    monitor-enter p0

    .line 696
    :try_start_1
    iget v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mDataLen:I

    iget v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mEventMaxDataLen:I

    const/4 v2, 0x2

    sub-int/2addr v1, v2

    if-le v0, v1, :cond_c

    .line 697
    monitor-exit p0

    const/4 v0, -0x1

    return v0

    .line 700
    :cond_c
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_d
    if-ge v0, v2, :cond_25

    .line 701
    iget-object v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mData:[B

    iget v3, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mDataLen:I

    mul-int/lit8 v4, v0, 0x8

    shr-int v4, p1, v4

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    aput-byte v4, v1, v3

    .line 702
    iget v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mDataLen:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mDataLen:I

    .line 700
    add-int/lit8 v0, v0, 0x1

    goto :goto_d

    .line 704
    .end local v0    # "i":I
    :cond_25
    monitor-exit p0

    .line 705
    const/4 v0, 0x0

    return v0

    .line 704
    :catchall_28
    move-exception v0

    monitor-exit p0
    :try_end_2a
    .catchall {:try_start_1 .. :try_end_2a} :catchall_28

    throw v0
.end method

.method public blacklist putString(Ljava/lang/String;I)I
    .registers 9
    .param p1, "str"    # Ljava/lang/String;
    .param p2, "len"    # I

    .line 721
    monitor-enter p0

    .line 722
    :try_start_1
    iget v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mDataLen:I

    iget v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mEventMaxDataLen:I

    sub-int/2addr v1, p2

    if-le v0, v1, :cond_b

    .line 723
    monitor-exit p0

    const/4 v0, -0x1

    return v0

    .line 726
    :cond_b
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    .line 727
    .local v0, "s":[B
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    if-ge p2, v1, :cond_23

    .line 728
    iget-object v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mData:[B

    iget v3, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mDataLen:I

    invoke-static {v0, v2, v1, v3, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 729
    iget v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mDataLen:I

    add-int/2addr v1, p2

    iput v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mDataLen:I

    goto :goto_4f

    .line 731
    :cond_23
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int v1, p2, v1

    .line 732
    .local v1, "remain":I
    iget-object v3, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mData:[B

    iget v4, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mDataLen:I

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v5

    invoke-static {v0, v2, v3, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 733
    iget v3, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mDataLen:I

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v3, v4

    iput v3, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mDataLen:I

    .line 734
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_3e
    if-ge v3, v1, :cond_4f

    .line 735
    iget-object v4, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mData:[B

    iget v5, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mDataLen:I

    aput-byte v2, v4, v5

    .line 736
    iget v4, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mDataLen:I

    add-int/lit8 v4, v4, 0x1

    iput v4, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mDataLen:I

    .line 734
    add-int/lit8 v3, v3, 0x1

    goto :goto_3e

    .line 739
    .end local v0    # "s":[B
    .end local v1    # "remain":I
    .end local v3    # "i":I
    :cond_4f
    :goto_4f
    monitor-exit p0

    .line 740
    return v2

    .line 739
    :catchall_51
    move-exception v0

    monitor-exit p0
    :try_end_53
    .catchall {:try_start_1 .. :try_end_53} :catchall_51

    throw v0
.end method

.method public blacklist resetOffset()V
    .registers 2

    .line 675
    monitor-enter p0

    .line 676
    const/4 v0, 0x0

    :try_start_2
    iput v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->mReadOffset:I

    .line 677
    monitor-exit p0

    .line 678
    return-void

    .line 677
    :catchall_6
    move-exception v0

    monitor-exit p0
    :try_end_8
    .catchall {:try_start_2 .. :try_end_8} :catchall_6

    throw v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 4

    .line 878
    new-instance v0, Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "dumpEvent: transaction_id: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getTransactionId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", message_id:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 879
    invoke-virtual {p0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getMessageId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", slot_id:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 880
    invoke-virtual {p0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getSlotBitMask()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", data_len:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 881
    invoke-virtual {p0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getDataLen()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", event:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 882
    invoke-virtual {p0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getData()[B

    move-result-object v2

    invoke-static {v2}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$smtruncateString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    .line 878
    return-object v0
.end method
