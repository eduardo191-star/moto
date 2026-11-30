.class Lcom/android/server/power/WakeLockLog$EntryByteTranslator;
.super Ljava/lang/Object;
.source "WakeLockLog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/power/WakeLockLog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "EntryByteTranslator"
.end annotation


# static fields
.field static final ERROR_TIME_IS_NEGATIVE:I = -0x1

.field static final ERROR_TIME_TOO_LARGE:I = -0x2


# instance fields
.field private final mTagDatabase:Lcom/android/server/power/WakeLockLog$TagDatabase;


# direct methods
.method constructor <init>(Lcom/android/server/power/WakeLockLog$TagDatabase;)V
    .registers 2
    .param p1, "tagDatabase"    # Lcom/android/server/power/WakeLockLog$TagDatabase;

    .line 559
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 560
    iput-object p1, p0, Lcom/android/server/power/WakeLockLog$EntryByteTranslator;->mTagDatabase:Lcom/android/server/power/WakeLockLog$TagDatabase;

    .line 561
    return-void
.end method

.method private getRelativeTime(JJ)I
    .registers 9
    .param p1, "timeReference"    # J
    .param p3, "time"    # J

    .line 739
    cmp-long v0, p3, p1

    if-gez v0, :cond_6

    .line 743
    const/4 v0, -0x1

    return v0

    .line 745
    :cond_6
    sub-long v0, p3, p1

    .line 746
    .local v0, "relativeTime":J
    const-wide/16 v2, 0xff

    cmp-long v2, v0, v2

    if-lez v2, :cond_10

    .line 750
    const/4 v2, -0x2

    return v2

    .line 752
    :cond_10
    long-to-int v2, v0

    return v2
.end method


# virtual methods
.method fromBytes([BJLcom/android/server/power/WakeLockLog$LogEntry;)Lcom/android/server/power/WakeLockLog$LogEntry;
    .registers 20
    .param p1, "bytes"    # [B
    .param p2, "timeReference"    # J
    .param p4, "entryToReuse"    # Lcom/android/server/power/WakeLockLog$LogEntry;

    .line 576
    move-object v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    if-eqz v1, :cond_9

    array-length v3, v1

    if-nez v3, :cond_b

    :cond_9
    goto/16 :goto_dd

    .line 581
    :cond_b
    if-eqz p4, :cond_10

    move-object/from16 v3, p4

    goto :goto_15

    :cond_10
    new-instance v3, Lcom/android/server/power/WakeLockLog$LogEntry;

    invoke-direct {v3}, Lcom/android/server/power/WakeLockLog$LogEntry;-><init>()V

    .line 583
    .local v3, "entry":Lcom/android/server/power/WakeLockLog$LogEntry;
    :goto_15
    const/4 v4, 0x0

    aget-byte v5, v1, v4

    const/4 v6, 0x6

    shr-int/2addr v5, v6

    const/4 v7, 0x3

    and-int/2addr v5, v7

    .line 584
    .local v5, "type":I
    and-int/lit8 v8, v5, 0x2

    const/4 v9, 0x2

    if-ne v8, v9, :cond_24

    .line 586
    const/4 v5, 0x2

    move v10, v5

    goto :goto_25

    .line 584
    :cond_24
    move v10, v5

    .line 588
    .end local v5    # "type":I
    .local v10, "type":I
    :goto_25
    const/4 v5, 0x1

    packed-switch v10, :pswitch_data_de

    .line 630
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Type not recognized ["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "]"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/Exception;

    invoke-direct {v5}, Ljava/lang/Exception;-><init>()V

    const-string v6, "PowerManagerService.WLLog"

    invoke-static {v6, v4, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_91

    .line 602
    :pswitch_4a
    array-length v6, v1

    if-ge v6, v9, :cond_4e

    .line 603
    goto :goto_91

    .line 606
    :cond_4e
    const/4 v2, 0x0

    .line 607
    .local v2, "flags":I
    aget-byte v4, v1, v4

    and-int/lit8 v11, v4, 0x7f

    .line 608
    .local v11, "tagIndex":I
    iget-object v4, v0, Lcom/android/server/power/WakeLockLog$EntryByteTranslator;->mTagDatabase:Lcom/android/server/power/WakeLockLog$TagDatabase;

    invoke-virtual {v4, v11}, Lcom/android/server/power/WakeLockLog$TagDatabase;->getTag(I)Lcom/android/server/power/WakeLockLog$TagData;

    move-result-object v12

    .line 609
    .local v12, "tag":Lcom/android/server/power/WakeLockLog$TagData;
    aget-byte v4, v1, v5

    and-int/lit16 v4, v4, 0xff

    int-to-long v4, v4

    add-long v13, v4, p2

    .line 610
    .local v13, "time":J
    const/4 v7, 0x2

    move-object v4, v3

    move-wide v5, v13

    move-object v8, v12

    move v9, v2

    invoke-virtual/range {v4 .. v9}, Lcom/android/server/power/WakeLockLog$LogEntry;->set(JILcom/android/server/power/WakeLockLog$TagData;I)V

    .line 611
    return-object v3

    .line 590
    .end local v2    # "flags":I
    .end local v11    # "tagIndex":I
    .end local v12    # "tag":Lcom/android/server/power/WakeLockLog$TagData;
    .end local v13    # "time":J
    :pswitch_69
    array-length v6, v1

    if-ge v6, v7, :cond_6d

    .line 591
    goto :goto_91

    .line 594
    :cond_6d
    aget-byte v2, v1, v4

    and-int/lit8 v2, v2, 0x3f

    .line 595
    .restart local v2    # "flags":I
    aget-byte v4, v1, v5

    and-int/lit8 v11, v4, 0x7f

    .line 596
    .restart local v11    # "tagIndex":I
    iget-object v4, v0, Lcom/android/server/power/WakeLockLog$EntryByteTranslator;->mTagDatabase:Lcom/android/server/power/WakeLockLog$TagDatabase;

    invoke-virtual {v4, v11}, Lcom/android/server/power/WakeLockLog$TagDatabase;->getTag(I)Lcom/android/server/power/WakeLockLog$TagData;

    move-result-object v12

    .line 597
    .restart local v12    # "tag":Lcom/android/server/power/WakeLockLog$TagData;
    aget-byte v4, v1, v9

    and-int/lit16 v4, v4, 0xff

    int-to-long v4, v4

    add-long v13, v4, p2

    .line 598
    .restart local v13    # "time":J
    const/4 v7, 0x1

    move-object v4, v3

    move-wide v5, v13

    move-object v8, v12

    move v9, v2

    invoke-virtual/range {v4 .. v9}, Lcom/android/server/power/WakeLockLog$LogEntry;->set(JILcom/android/server/power/WakeLockLog$TagData;I)V

    .line 599
    return-object v3

    .line 614
    .end local v2    # "flags":I
    .end local v11    # "tagIndex":I
    .end local v12    # "tag":Lcom/android/server/power/WakeLockLog$TagData;
    .end local v13    # "time":J
    :pswitch_8b
    array-length v4, v1

    const/16 v8, 0x9

    if-ge v4, v8, :cond_92

    .line 615
    nop

    .line 633
    :goto_91
    return-object v2

    .line 618
    :cond_92
    aget-byte v2, v1, v5

    int-to-long v4, v2

    const-wide/16 v11, 0xff

    and-long/2addr v4, v11

    const/16 v2, 0x38

    shl-long/2addr v4, v2

    aget-byte v2, v1, v9

    int-to-long v8, v2

    and-long/2addr v8, v11

    const/16 v2, 0x30

    shl-long/2addr v8, v2

    or-long/2addr v4, v8

    aget-byte v2, v1, v7

    int-to-long v7, v2

    and-long/2addr v7, v11

    const/16 v2, 0x28

    shl-long/2addr v7, v2

    or-long/2addr v4, v7

    const/4 v2, 0x4

    aget-byte v2, v1, v2

    int-to-long v7, v2

    and-long/2addr v7, v11

    const/16 v2, 0x20

    shl-long/2addr v7, v2

    or-long/2addr v4, v7

    const/4 v2, 0x5

    aget-byte v2, v1, v2

    int-to-long v7, v2

    and-long/2addr v7, v11

    const/16 v2, 0x18

    shl-long/2addr v7, v2

    or-long/2addr v4, v7

    aget-byte v2, v1, v6

    int-to-long v6, v2

    and-long/2addr v6, v11

    const/16 v2, 0x10

    shl-long/2addr v6, v2

    or-long/2addr v4, v6

    const/4 v2, 0x7

    aget-byte v2, v1, v2

    int-to-long v6, v2

    and-long/2addr v6, v11

    const/16 v2, 0x8

    shl-long/2addr v6, v2

    or-long/2addr v4, v6

    aget-byte v2, v1, v2

    int-to-long v6, v2

    and-long/2addr v6, v11

    or-long v11, v4, v6

    .line 626
    .local v11, "time":J
    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v7, 0x0

    move-object v4, v3

    move-wide v5, v11

    invoke-virtual/range {v4 .. v9}, Lcom/android/server/power/WakeLockLog$LogEntry;->set(JILcom/android/server/power/WakeLockLog$TagData;I)V

    .line 627
    return-object v3

    .line 577
    .end local v3    # "entry":Lcom/android/server/power/WakeLockLog$LogEntry;
    .end local v10    # "type":I
    .end local v11    # "time":J
    :goto_dd
    return-object v2

    :pswitch_data_de
    .packed-switch 0x0
        :pswitch_8b
        :pswitch_69
        :pswitch_4a
    .end packed-switch
.end method

.method toBytes(Lcom/android/server/power/WakeLockLog$LogEntry;[BJ)I
    .registers 15
    .param p1, "entry"    # Lcom/android/server/power/WakeLockLog$LogEntry;
    .param p2, "bytes"    # [B
    .param p3, "timeReference"    # J

    .line 671
    iget v0, p1, Lcom/android/server/power/WakeLockLog$LogEntry;->type:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    packed-switch v0, :pswitch_data_c4

    .line 723
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown type "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 691
    :pswitch_1f
    const/4 v0, 0x2

    .line 692
    .local v0, "sizeNeeded":I
    if-eqz p2, :cond_c2

    array-length v1, p2

    if-lt v1, v0, :cond_c2

    .line 693
    iget-wide v4, p1, Lcom/android/server/power/WakeLockLog$LogEntry;->time:J

    invoke-direct {p0, p3, p4, v4, v5}, Lcom/android/server/power/WakeLockLog$EntryByteTranslator;->getRelativeTime(JJ)I

    move-result v1

    .line 694
    .local v1, "relativeTime":I
    if-gez v1, :cond_2e

    .line 696
    return v1

    .line 698
    :cond_2e
    iget-object v4, p0, Lcom/android/server/power/WakeLockLog$EntryByteTranslator;->mTagDatabase:Lcom/android/server/power/WakeLockLog$TagDatabase;

    iget-object v5, p1, Lcom/android/server/power/WakeLockLog$LogEntry;->tag:Lcom/android/server/power/WakeLockLog$TagData;

    invoke-virtual {v4, v5}, Lcom/android/server/power/WakeLockLog$TagDatabase;->getTagIndex(Lcom/android/server/power/WakeLockLog$TagData;)I

    move-result v4

    or-int/lit16 v4, v4, 0x80

    int-to-byte v4, v4

    aput-byte v4, p2, v3

    .line 699
    and-int/lit16 v3, v1, 0xff

    int-to-byte v3, v3

    aput-byte v3, p2, v2

    .line 703
    .end local v1    # "relativeTime":I
    goto/16 :goto_c2

    .line 673
    .end local v0    # "sizeNeeded":I
    :pswitch_42
    const/4 v0, 0x3

    .line 674
    .restart local v0    # "sizeNeeded":I
    if-eqz p2, :cond_c2

    array-length v4, p2

    if-lt v4, v0, :cond_c2

    .line 675
    iget-wide v4, p1, Lcom/android/server/power/WakeLockLog$LogEntry;->time:J

    invoke-direct {p0, p3, p4, v4, v5}, Lcom/android/server/power/WakeLockLog$EntryByteTranslator;->getRelativeTime(JJ)I

    move-result v4

    .line 676
    .local v4, "relativeTime":I
    if-gez v4, :cond_51

    .line 678
    return v4

    .line 680
    :cond_51
    iget v5, p1, Lcom/android/server/power/WakeLockLog$LogEntry;->flags:I

    and-int/lit8 v5, v5, 0x3f

    or-int/lit8 v5, v5, 0x40

    int-to-byte v5, v5

    aput-byte v5, p2, v3

    .line 682
    iget-object v3, p0, Lcom/android/server/power/WakeLockLog$EntryByteTranslator;->mTagDatabase:Lcom/android/server/power/WakeLockLog$TagDatabase;

    iget-object v5, p1, Lcom/android/server/power/WakeLockLog$LogEntry;->tag:Lcom/android/server/power/WakeLockLog$TagData;

    invoke-virtual {v3, v5}, Lcom/android/server/power/WakeLockLog$TagDatabase;->getTagIndex(Lcom/android/server/power/WakeLockLog$TagData;)I

    move-result v3

    int-to-byte v3, v3

    aput-byte v3, p2, v2

    .line 683
    and-int/lit16 v2, v4, 0xff

    int-to-byte v2, v2

    aput-byte v2, p2, v1

    .line 687
    .end local v4    # "relativeTime":I
    goto :goto_c2

    .line 707
    .end local v0    # "sizeNeeded":I
    :pswitch_6b
    const/16 v0, 0x9

    .line 708
    .restart local v0    # "sizeNeeded":I
    iget-wide v4, p1, Lcom/android/server/power/WakeLockLog$LogEntry;->time:J

    .line 709
    .local v4, "time":J
    if-eqz p2, :cond_c2

    array-length v6, p2

    if-lt v6, v0, :cond_c2

    .line 710
    aput-byte v3, p2, v3

    .line 711
    const/16 v3, 0x38

    shr-long v6, v4, v3

    const-wide/16 v8, 0xff

    and-long/2addr v6, v8

    long-to-int v3, v6

    int-to-byte v3, v3

    aput-byte v3, p2, v2

    .line 712
    const/16 v2, 0x30

    shr-long v2, v4, v2

    and-long/2addr v2, v8

    long-to-int v2, v2

    int-to-byte v2, v2

    aput-byte v2, p2, v1

    .line 713
    const/16 v1, 0x28

    shr-long v1, v4, v1

    and-long/2addr v1, v8

    long-to-int v1, v1

    int-to-byte v1, v1

    const/4 v2, 0x3

    aput-byte v1, p2, v2

    .line 714
    const/16 v1, 0x20

    shr-long v1, v4, v1

    and-long/2addr v1, v8

    long-to-int v1, v1

    int-to-byte v1, v1

    const/4 v2, 0x4

    aput-byte v1, p2, v2

    .line 715
    const/16 v1, 0x18

    shr-long v1, v4, v1

    and-long/2addr v1, v8

    long-to-int v1, v1

    int-to-byte v1, v1

    const/4 v2, 0x5

    aput-byte v1, p2, v2

    .line 716
    const/16 v1, 0x10

    shr-long v1, v4, v1

    and-long/2addr v1, v8

    long-to-int v1, v1

    int-to-byte v1, v1

    const/4 v2, 0x6

    aput-byte v1, p2, v2

    .line 717
    const/16 v1, 0x8

    shr-long v2, v4, v1

    and-long/2addr v2, v8

    long-to-int v2, v2

    int-to-byte v2, v2

    const/4 v3, 0x7

    aput-byte v2, p2, v3

    .line 718
    and-long v2, v4, v8

    long-to-int v2, v2

    int-to-byte v2, v2

    aput-byte v2, p2, v1

    .line 726
    .end local v4    # "time":J
    :cond_c2
    :goto_c2
    return v0

    nop

    :pswitch_data_c4
    .packed-switch 0x0
        :pswitch_6b
        :pswitch_42
        :pswitch_1f
    .end packed-switch
.end method
