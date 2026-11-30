.class final Lcom/android/server/am/UidObserverController$UidObserverRegistration;
.super Ljava/lang/Object;
.source "UidObserverController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/am/UidObserverController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "UidObserverRegistration"
.end annotation


# static fields
.field private static final ORIG_ENUMS:[I

.field private static final PROTO_ENUMS:[I


# instance fields
.field private final mCanInteractAcrossUsers:Z

.field private final mCutpoint:I

.field final mLastProcStates:Landroid/util/SparseIntArray;

.field mMaxDispatchTime:I

.field private final mPkg:Ljava/lang/String;

.field mSlowDispatchCount:I

.field private final mToken:Landroid/os/IBinder;

.field private final mUid:I

.field private mUids:[I

.field private final mWhich:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmCanInteractAcrossUsers(Lcom/android/server/am/UidObserverController$UidObserverRegistration;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mCanInteractAcrossUsers:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmCutpoint(Lcom/android/server/am/UidObserverController$UidObserverRegistration;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mCutpoint:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmPkg(Lcom/android/server/am/UidObserverController$UidObserverRegistration;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mPkg:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUid(Lcom/android/server/am/UidObserverController$UidObserverRegistration;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mUid:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWhich(Lcom/android/server/am/UidObserverController$UidObserverRegistration;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mWhich:I

    return p0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 542
    const/4 v0, 0x6

    new-array v1, v0, [I

    fill-array-data v1, :array_10

    sput-object v1, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->ORIG_ENUMS:[I

    .line 550
    new-array v0, v0, [I

    fill-array-data v0, :array_20

    sput-object v0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->PROTO_ENUMS:[I

    return-void

    :array_10
    .array-data 4
        0x4
        0x8
        0x2
        0x1
        0x20
        0x40
    .end array-data

    :array_20
    .array-data 4
        0x3
        0x4
        0x2
        0x1
        0x6
        0x7
    .end array-data
.end method

.method constructor <init>(ILjava/lang/String;IIZ[ILandroid/os/IBinder;)V
    .registers 10
    .param p1, "uid"    # I
    .param p2, "pkg"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "which"    # I
    .param p4, "cutpoint"    # I
    .param p5, "canInteractAcrossUsers"    # Z
    .param p6, "uids"    # [I
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p7, "token"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 560
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 561
    iput p1, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mUid:I

    .line 562
    iput-object p2, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mPkg:Ljava/lang/String;

    .line 563
    iput p3, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mWhich:I

    .line 564
    iput p4, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mCutpoint:I

    .line 565
    iput-boolean p5, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mCanInteractAcrossUsers:Z

    .line 567
    const/4 v0, 0x0

    if-eqz p6, :cond_1e

    .line 568
    invoke-virtual {p6}, [I->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    iput-object v1, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mUids:[I

    .line 569
    iget-object v1, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mUids:[I

    invoke-static {v1}, Ljava/util/Arrays;->sort([I)V

    goto :goto_20

    .line 571
    :cond_1e
    iput-object v0, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mUids:[I

    .line 574
    :goto_20
    iput-object p7, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mToken:Landroid/os/IBinder;

    .line 576
    if-ltz p4, :cond_2a

    .line 577
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    goto :goto_2b

    :cond_2a
    nop

    :goto_2b
    iput-object v0, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mLastProcStates:Landroid/util/SparseIntArray;

    .line 578
    return-void
.end method


# virtual methods
.method addUid(I)V
    .registers 8
    .param p1, "uid"    # I

    .line 589
    iget-object v0, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mUids:[I

    if-nez v0, :cond_5

    .line 590
    return-void

    .line 593
    :cond_5
    iget-object v0, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mUids:[I

    .line 594
    .local v0, "temp":[I
    array-length v1, v0

    add-int/lit8 v1, v1, 0x1

    new-array v1, v1, [I

    iput-object v1, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mUids:[I

    .line 595
    const/4 v1, 0x0

    .line 596
    .local v1, "inserted":Z
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_10
    array-length v3, v0

    if-ge v2, v3, :cond_40

    .line 597
    if-nez v1, :cond_35

    .line 598
    aget v3, v0, v2

    if-ge v3, p1, :cond_20

    .line 599
    iget-object v3, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mUids:[I

    aget v4, v0, v2

    aput v4, v3, v2

    goto :goto_3d

    .line 600
    :cond_20
    aget v3, v0, v2

    if-ne v3, p1, :cond_27

    .line 602
    iput-object v0, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mUids:[I

    .line 603
    return-void

    .line 605
    :cond_27
    iget-object v3, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mUids:[I

    aput p1, v3, v2

    .line 606
    iget-object v3, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mUids:[I

    add-int/lit8 v4, v2, 0x1

    aget v5, v0, v2

    aput v5, v3, v4

    .line 607
    const/4 v1, 0x1

    goto :goto_3d

    .line 610
    :cond_35
    iget-object v3, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mUids:[I

    add-int/lit8 v4, v2, 0x1

    aget v5, v0, v2

    aput v5, v3, v4

    .line 596
    :goto_3d
    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    :cond_40
    nop

    .line 614
    .end local v2    # "i":I
    if-nez v1, :cond_48

    .line 615
    iget-object v2, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mUids:[I

    array-length v3, v0

    aput p1, v2, v3

    .line 617
    :cond_48
    return-void
.end method

.method dump(Ljava/io/PrintWriter;Landroid/app/IUidObserver;)V
    .registers 6
    .param p1, "pw"    # Ljava/io/PrintWriter;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "observer"    # Landroid/app/IUidObserver;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 649
    const-string v0, "    "

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 650
    iget v0, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mUid:I

    invoke-static {p1, v0}, Landroid/os/UserHandle;->formatUid(Ljava/io/PrintWriter;I)V

    .line 651
    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 652
    iget-object v1, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mPkg:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 653
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 654
    invoke-interface {p2}, Landroid/app/IUidObserver;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getTypeName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 655
    const-string v0, ":"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 656
    iget v0, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mWhich:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_32

    .line 657
    const-string v0, " IDLE"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 659
    :cond_32
    iget v0, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mWhich:I

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_3d

    .line 660
    const-string v0, " ACT"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 662
    :cond_3d
    iget v0, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mWhich:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_48

    .line 663
    const-string v0, " GONE"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 665
    :cond_48
    iget v0, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mWhich:I

    and-int/lit8 v0, v0, 0x20

    if-eqz v0, :cond_53

    .line 666
    const-string v0, " CAP"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 668
    :cond_53
    iget v0, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mWhich:I

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_6d

    .line 669
    const-string v0, " STATE"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 670
    const-string v0, " (cut="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 671
    iget v0, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mCutpoint:I

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(I)V

    .line 672
    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 674
    :cond_6d
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 675
    iget-object v0, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mLastProcStates:Landroid/util/SparseIntArray;

    if-eqz v0, :cond_9c

    .line 676
    iget-object v0, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mLastProcStates:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    .line 677
    .local v0, "size":I
    const/4 v1, 0x0

    .local v1, "j":I
    :goto_7b
    if-ge v1, v0, :cond_9c

    .line 678
    const-string v2, "      Last "

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 679
    iget-object v2, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mLastProcStates:Landroid/util/SparseIntArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    invoke-static {p1, v2}, Landroid/os/UserHandle;->formatUid(Ljava/io/PrintWriter;I)V

    .line 680
    const-string v2, ": "

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 681
    iget-object v2, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mLastProcStates:Landroid/util/SparseIntArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v2

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(I)V

    .line 677
    add-int/lit8 v1, v1, 0x1

    goto :goto_7b

    .line 684
    .end local v0    # "size":I
    .end local v1    # "j":I
    :cond_9c
    return-void
.end method

.method dumpDebug(Landroid/util/proto/ProtoOutputStream;J)V
    .registers 16
    .param p1, "proto"    # Landroid/util/proto/ProtoOutputStream;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "fieldId"    # J

    .line 687
    invoke-virtual {p1, p2, p3}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v0

    .line 688
    .local v0, "token":J
    iget v2, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mUid:I

    const-wide v3, 0x10500000001L

    invoke-virtual {p1, v3, v4, v2}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 689
    const-wide v5, 0x10900000002L

    iget-object v2, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mPkg:Ljava/lang/String;

    invoke-virtual {p1, v5, v6, v2}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 690
    iget v2, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mWhich:I

    int-to-long v8, v2

    sget-object v10, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->ORIG_ENUMS:[I

    sget-object v11, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->PROTO_ENUMS:[I

    const-wide v6, 0x20e00000003L

    move-object v5, p1

    invoke-static/range {v5 .. v11}, Landroid/util/proto/ProtoUtils;->writeBitWiseFlagsToProtoEnum(Landroid/util/proto/ProtoOutputStream;JJ[I[I)V

    .line 692
    const-wide v5, 0x10500000004L

    iget v2, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mCutpoint:I

    invoke-virtual {p1, v5, v6, v2}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 693
    iget-object v2, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mLastProcStates:Landroid/util/SparseIntArray;

    if-eqz v2, :cond_65

    .line 694
    iget-object v2, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mLastProcStates:Landroid/util/SparseIntArray;

    invoke-virtual {v2}, Landroid/util/SparseIntArray;->size()I

    move-result v2

    .line 695
    .local v2, "size":I
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_3d
    if-ge v5, v2, :cond_65

    .line 696
    const-wide v6, 0x20b00000005L

    invoke-virtual {p1, v6, v7}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v6

    .line 697
    .local v6, "pToken":J
    iget-object v8, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mLastProcStates:Landroid/util/SparseIntArray;

    .line 698
    invoke-virtual {v8, v5}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v8

    .line 697
    invoke-virtual {p1, v3, v4, v8}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 699
    iget-object v8, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mLastProcStates:Landroid/util/SparseIntArray;

    .line 700
    invoke-virtual {v8, v5}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v8

    .line 699
    const-wide v9, 0x10500000002L

    invoke-virtual {p1, v9, v10, v8}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 701
    invoke-virtual {p1, v6, v7}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    .line 695
    .end local v6    # "pToken":J
    add-int/lit8 v5, v5, 0x1

    goto :goto_3d

    .line 704
    .end local v2    # "size":I
    .end local v5    # "i":I
    :cond_65
    invoke-virtual {p1, v0, v1}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    .line 705
    return-void
.end method

.method getToken()Landroid/os/IBinder;
    .registers 2

    .line 645
    iget-object v0, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mToken:Landroid/os/IBinder;

    return-object v0
.end method

.method isWatchingUid(I)Z
    .registers 4
    .param p1, "uid"    # I

    .line 581
    iget-object v0, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mUids:[I

    const/4 v1, 0x1

    if-nez v0, :cond_6

    .line 582
    return v1

    .line 585
    :cond_6
    iget-object v0, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mUids:[I

    invoke-static {v0, p1}, Ljava/util/Arrays;->binarySearch([II)I

    move-result v0

    if-ltz v0, :cond_f

    goto :goto_10

    :cond_f
    const/4 v1, 0x0

    :goto_10
    return v1
.end method

.method removeUid(I)V
    .registers 8
    .param p1, "uid"    # I

    .line 620
    iget-object v0, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mUids:[I

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mUids:[I

    array-length v0, v0

    if-nez v0, :cond_a

    :cond_9
    goto :goto_3c

    .line 624
    :cond_a
    iget-object v0, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mUids:[I

    .line 625
    .local v0, "temp":[I
    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    new-array v1, v1, [I

    iput-object v1, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mUids:[I

    .line 626
    const/4 v1, 0x0

    .line 627
    .local v1, "removed":Z
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_15
    array-length v3, v0

    if-ge v2, v3, :cond_3a

    .line 628
    if-nez v1, :cond_2f

    .line 629
    aget v3, v0, v2

    if-ne v3, p1, :cond_20

    .line 630
    const/4 v1, 0x1

    goto :goto_37

    .line 631
    :cond_20
    array-length v3, v0

    add-int/lit8 v3, v3, -0x1

    if-ne v2, v3, :cond_28

    .line 633
    iput-object v0, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mUids:[I

    .line 634
    return-void

    .line 636
    :cond_28
    iget-object v3, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mUids:[I

    aget v4, v0, v2

    aput v4, v3, v2

    goto :goto_37

    .line 639
    :cond_2f
    iget-object v3, p0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mUids:[I

    add-int/lit8 v4, v2, -0x1

    aget v5, v0, v2

    aput v5, v3, v4

    .line 627
    :goto_37
    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    :cond_3a
    nop

    .line 642
    .end local v2    # "i":I
    return-void

    .line 621
    .end local v0    # "temp":[I
    .end local v1    # "removed":Z
    :goto_3c
    return-void
.end method
