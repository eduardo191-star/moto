.class Landroid/net/http/internal/org/chromium/base/library_loader/Linker;
.super Ljava/lang/Object;
.source "Linker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/base/library_loader/Linker$State;,
        Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;,
        Landroid/net/http/internal/org/chromium/base/library_loader/Linker$PreferAddress;,
        Landroid/net/http/internal/org/chromium/base/library_loader/Linker$Natives;,
        Landroid/net/http/internal/org/chromium/base/library_loader/Linker$RelroSharingMode;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field private static final blacklist BASE_LOAD_ADDRESS:Ljava/lang/String; = "org.chromium.base.android.linker.base_load_address"

.field private static final blacklist DEBUG:Z = false

.field private static final blacklist LINKER_JNI_LIBRARY:Ljava/lang/String; = "chromium_android_linker"

.field private static final blacklist TAG:Ljava/lang/String; = "Linker"

.field private static blacklist sLinkerForAssert:Landroid/net/http/internal/org/chromium/base/library_loader/Linker;

.field private static blacklist sNativesInstance:Landroid/net/http/internal/org/chromium/base/library_loader/Linker$Natives;


# instance fields
.field protected blacklist mLocalLibInfo:Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;

.field private final blacklist mLock:Ljava/lang/Object;

.field blacklist mRelroProducer:Z

.field private blacklist mRemoteLibInfo:Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;

.field private blacklist mState:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 0

    .line 74
    return-void
.end method

.method constructor blacklist <init>()V
    .registers 2

    .line 158
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 87
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mLock:Ljava/lang/Object;

    .line 107
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mRelroProducer:Z

    .line 146
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mState:I

    .line 161
    nop

    .line 162
    sput-object p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->sLinkerForAssert:Landroid/net/http/internal/org/chromium/base/library_loader/Linker;

    .line 163
    return-void
.end method

.method private blacklist atomicReplaceRelroLocked(Z)V
    .registers 6
    .param p1, "relroAvailableImmediately"    # Z

    .line 577
    nop

    .line 578
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mRemoteLibInfo:Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/build/NullUtil;->assumeNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;

    .line 579
    .local v0, "remoteLibInfo":Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;
    iget v1, v0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;->mRelroFd:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_f

    return-void

    .line 587
    :cond_f
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mLocalLibInfo:Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;

    if-nez v1, :cond_14

    return-void

    .line 588
    :cond_14
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->getLinkerJni()Landroid/net/http/internal/org/chromium/base/library_loader/Linker$Natives;

    move-result-object v1

    iget-object v2, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mLocalLibInfo:Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;

    iget-wide v2, v2, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;->mLoadAddress:J

    invoke-interface {v1, v2, v3, v0}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$Natives;->useRelros(JLandroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;)Z

    .line 592
    const-string v1, "ChromiumAndroidLinker.RelroAvailableImmediately"

    invoke-static {v1, p1}, Landroid/net/http/internal/org/chromium/base/metrics/RecordHistogram;->recordBooleanHistogram(Ljava/lang/String;Z)V

    .line 594
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->getLinkerJni()Landroid/net/http/internal/org/chromium/base/library_loader/Linker$Natives;

    move-result-object v1

    invoke-interface {v1}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$Natives;->getRelroSharingResult()I

    move-result v1

    .line 595
    .local v1, "status":I
    nop

    .line 596
    const-string v2, "ChromiumAndroidLinker.RelroSharingStatus2"

    const/16 v3, 0x9

    invoke-static {v2, v1, v3}, Landroid/net/http/internal/org/chromium/base/metrics/RecordHistogram;->recordEnumeratedHistogram(Ljava/lang/String;II)V

    .line 598
    return-void
.end method

.method private blacklist attemptLoadLibraryLocked(Ljava/lang/String;I)V
    .registers 4
    .param p1, "library"    # Ljava/lang/String;
    .param p2, "relroMode"    # I

    .line 353
    nop

    .line 354
    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->loadLibraryImplLocked(Ljava/lang/String;I)V

    .line 362
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->shouldAtomicallyReplaceRelroAfterLoad()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 363
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->atomicReplaceRelroLocked(Z)V

    .line 365
    :cond_e
    return-void
.end method

.method private blacklist chooseAndReserveMemoryRange(ZIJ)V
    .registers 10
    .param p1, "asRelroProducer"    # Z
    .param p2, "preference"    # I
    .param p3, "addressHint"    # J

    .line 262
    new-instance v0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;-><init>()V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mLocalLibInfo:Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;

    .line 263
    iput-boolean p1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mRelroProducer:Z

    .line 264
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->loadLinkerJniLibraryLocked()V

    .line 265
    const-wide/16 v0, 0x0

    packed-switch p2, :pswitch_data_50

    goto :goto_4f

    .line 268
    :pswitch_12
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->getLinkerJni()Landroid/net/http/internal/org/chromium/base/library_loader/Linker$Natives;

    move-result-object v2

    iget-object v3, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mLocalLibInfo:Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;

    invoke-interface {v2, v3}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$Natives;->findRegionReservedByWebViewZygote(Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;)Z

    move-result v2

    .line 269
    .local v2, "reservationFound":Z
    if-eqz v2, :cond_2c

    .line 270
    nop

    .line 271
    cmp-long v3, p3, v0

    if-eqz v3, :cond_2b

    iget-object v3, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mLocalLibInfo:Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;

    iget-wide v3, v3, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;->mLoadAddress:J

    cmp-long v3, p3, v3

    if-nez v3, :cond_2c

    .line 281
    :cond_2b
    return-void

    .line 286
    .end local v2    # "reservationFound":Z
    :cond_2c
    :pswitch_2c
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mLocalLibInfo:Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;

    iput-wide p3, v2, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;->mLoadAddress:J

    .line 287
    cmp-long v2, p3, v0

    if-eqz v2, :cond_46

    .line 288
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->getLinkerJni()Landroid/net/http/internal/org/chromium/base/library_loader/Linker$Natives;

    move-result-object v2

    iget-object v3, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mLocalLibInfo:Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;

    invoke-interface {v2, v3}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$Natives;->reserveMemoryForLibrary(Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;)V

    .line 289
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mLocalLibInfo:Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;

    iget-wide v2, v2, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;->mLoadAddress:J

    cmp-long v0, v2, v0

    if-eqz v0, :cond_46

    return-void

    .line 293
    :cond_46
    :pswitch_46
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->getLinkerJni()Landroid/net/http/internal/org/chromium/base/library_loader/Linker$Natives;

    move-result-object v0

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mLocalLibInfo:Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;

    invoke-interface {v0, v1}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$Natives;->findMemoryRegionAtRandomAddress(Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;)V

    .line 295
    :goto_4f
    return-void

    :pswitch_data_50
    .packed-switch 0x0
        :pswitch_12
        :pswitch_2c
        :pswitch_46
    .end packed-switch
.end method

.method private blacklist ensureInitializedImplicitlyAsLastResort()V
    .registers 5

    .line 624
    const/4 v0, 0x2

    const-wide/16 v1, 0x0

    const/4 v3, 0x1

    invoke-virtual {p0, v3, v0, v1, v2}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->ensureInitialized(ZIJ)V

    .line 626
    return-void
.end method

.method static blacklist extractLoadAddressFromBundle(Landroid/os/Bundle;)J
    .registers 4
    .param p0, "bundle"    # Landroid/os/Bundle;

    .line 302
    const-string v0, "org.chromium.base.android.linker.base_load_address"

    const-wide/16 v1, 0x0

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method static blacklist getLinkerJni()Landroid/net/http/internal/org/chromium/base/library_loader/Linker$Natives;
    .registers 1

    .line 787
    sget-object v0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->sNativesInstance:Landroid/net/http/internal/org/chromium/base/library_loader/Linker$Natives;

    if-eqz v0, :cond_7

    sget-object v0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->sNativesInstance:Landroid/net/http/internal/org/chromium/base/library_loader/Linker$Natives;

    return-object v0

    .line 788
    :cond_7
    new-instance v0, Landroid/net/http/internal/org/chromium/base/library_loader/LinkerJni;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/library_loader/LinkerJni;-><init>()V

    return-object v0
.end method

.method private blacklist loadAndProduceSharedRelro(Ljava/lang/String;)V
    .registers 7
    .param p1, "libFilePath"    # Ljava/lang/String;

    .line 494
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mLocalLibInfo:Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/build/NullUtil;->assumeNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;

    .line 495
    .local v0, "localLibInfo":Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;
    iput-object p1, v0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;->mLibFilePath:Ljava/lang/String;

    .line 496
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->getLinkerJni()Landroid/net/http/internal/org/chromium/base/library_loader/Linker$Natives;

    move-result-object v1

    const/4 v2, 0x1

    invoke-interface {v1, p1, v0, v2}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$Natives;->loadLibrary(Ljava/lang/String;Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;Z)Z

    move-result v1

    const/4 v3, -0x1

    if-eqz v1, :cond_17

    goto :goto_20

    .line 505
    :cond_17
    const-string v1, "Linker"

    const-string v4, "Unable to load with Linker, using the system linker instead"

    invoke-static {v1, v4}, Landroid/net/http/internal/org/chromium/base/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 507
    iput v3, v0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;->mRelroFd:I

    .line 509
    :goto_20
    iget v1, v0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;->mRelroFd:I

    if-eq v1, v3, :cond_25

    goto :goto_26

    :cond_25
    const/4 v2, 0x0

    :goto_26
    const-string v1, "ChromiumAndroidLinker.RelroProvidedSuccessfully"

    invoke-static {v1, v2}, Landroid/net/http/internal/org/chromium/base/metrics/RecordHistogram;->recordBooleanHistogram(Ljava/lang/String;Z)V

    .line 511
    return-void
.end method

.method private blacklist loadLibraryImplLocked(Ljava/lang/String;I)V
    .registers 6
    .param p1, "library"    # Ljava/lang/String;
    .param p2, "relroMode"    # I

    .line 530
    const-string v0, "monochrome"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_14

    .line 531
    :cond_9
    const-string v0, "loadLibraryImplLocked: %s, relroMode=%d"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "Linker"

    invoke-static {v2, v0, p1, v1}, Landroid/net/http/internal/org/chromium/base/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 533
    :goto_14
    nop

    .line 536
    invoke-static {p1}, Ljava/lang/System;->mapLibraryName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 537
    .local v0, "libFilePath":Ljava/lang/String;
    const/4 v1, 0x3

    if-nez p2, :cond_1f

    .line 539
    iput v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mState:I

    goto :goto_2f

    .line 540
    :cond_1f
    const/4 v2, 0x1

    if-ne p2, v2, :cond_29

    .line 541
    invoke-direct {p0, v0}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->loadAndProduceSharedRelro(Ljava/lang/String;)V

    .line 544
    const/4 v1, 0x2

    iput v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mState:I

    goto :goto_2f

    .line 546
    :cond_29
    nop

    .line 547
    invoke-direct {p0, v0}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->loadWithoutProducingRelro(Ljava/lang/String;)V

    .line 549
    iput v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mState:I

    .line 560
    :goto_2f
    :try_start_2f
    invoke-static {p1}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_32
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_2f .. :try_end_32} :catch_33

    .line 563
    goto :goto_39

    .line 561
    :catch_33
    move-exception v1

    .line 562
    .local v1, "e":Ljava/lang/UnsatisfiedLinkError;
    const-string v2, "Failed at System.loadLibrary()"

    invoke-direct {p0, v2, v1}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->resetAndThrow(Ljava/lang/String;Ljava/lang/UnsatisfiedLinkError;)V

    .line 564
    .end local v1    # "e":Ljava/lang/UnsatisfiedLinkError;
    :goto_39
    return-void
.end method

.method private blacklist loadWithoutProducingRelro(Ljava/lang/String;)V
    .registers 5
    .param p1, "libFilePath"    # Ljava/lang/String;

    .line 481
    nop

    .line 482
    nop

    .line 483
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->getLinkerJni()Landroid/net/http/internal/org/chromium/base/library_loader/Linker$Natives;

    move-result-object v0

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mLocalLibInfo:Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;

    .line 484
    const/4 v2, 0x0

    invoke-interface {v0, p1, v1, v2}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$Natives;->loadLibrary(Ljava/lang/String;Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;Z)Z

    move-result v0

    if-nez v0, :cond_1d

    .line 485
    const-string v0, "Unable to load library: %s"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->resetAndThrow(Ljava/lang/String;Ljava/lang/UnsatisfiedLinkError;)V

    .line 487
    :cond_1d
    nop

    .line 488
    return-void
.end method

.method private blacklist preferAddressToString(I)Ljava/lang/String;
    .registers 3
    .param p1, "a"    # I

    .line 174
    packed-switch p1, :pswitch_data_12

    .line 182
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 180
    :pswitch_8
    const-string v0, "RESERVE_RANDOM"

    return-object v0

    .line 178
    :pswitch_b
    const-string v0, "RESERVE_HINT"

    return-object v0

    .line 176
    :pswitch_e
    const-string v0, "FIND_RESERVED"

    return-object v0

    nop

    :pswitch_data_12
    .packed-switch 0x0
        :pswitch_e
        :pswitch_b
        :pswitch_8
    .end packed-switch
.end method

.method private blacklist resetAndThrow(Ljava/lang/String;Ljava/lang/UnsatisfiedLinkError;)V
    .registers 4
    .param p1, "message"    # Ljava/lang/String;
    .param p2, "cause"    # Ljava/lang/UnsatisfiedLinkError;

    .line 630
    const/4 v0, 0x1

    iput v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mState:I

    .line 631
    const-string v0, "Linker"

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/base/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 632
    new-instance v0, Ljava/lang/UnsatisfiedLinkError;

    invoke-direct {v0, p1}, Ljava/lang/UnsatisfiedLinkError;-><init>(Ljava/lang/String;)V

    .line 633
    .local v0, "e":Ljava/lang/UnsatisfiedLinkError;
    if-eqz p2, :cond_12

    .line 634
    invoke-virtual {v0, p2}, Ljava/lang/UnsatisfiedLinkError;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 636
    :cond_12
    throw v0
.end method

.method static blacklist setLinkerNativesForTesting(Landroid/net/http/internal/org/chromium/base/library_loader/Linker$Natives;)V
    .registers 2
    .param p0, "instance"    # Landroid/net/http/internal/org/chromium/base/library_loader/Linker$Natives;

    .line 781
    sput-object p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->sNativesInstance:Landroid/net/http/internal/org/chromium/base/library_loader/Linker$Natives;

    .line 782
    const/4 v0, 0x0

    sput-object v0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->sLinkerForAssert:Landroid/net/http/internal/org/chromium/base/library_loader/Linker;

    .line 783
    return-void
.end method

.method private blacklist shouldAtomicallyReplaceRelroAfterLoad()Z
    .registers 7

    .line 327
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mRemoteLibInfo:Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;

    const/4 v1, 0x0

    if-eqz v0, :cond_1c

    iget v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mState:I

    const/4 v2, 0x3

    if-ne v0, v2, :cond_1c

    .line 339
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mLocalLibInfo:Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/build/NullUtil;->assumeNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;

    iget-wide v2, v0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;->mLoadAddress:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-eqz v0, :cond_1b

    const/4 v1, 0x1

    :cond_1b
    return v1

    .line 341
    :cond_1c
    return v1
.end method


# virtual methods
.method final blacklist ensureInitialized(ZIJ)V
    .registers 7
    .param p1, "asRelroProducer"    # Z
    .param p2, "preference"    # I
    .param p3, "addressHint"    # J

    .line 243
    nop

    .line 245
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 246
    :try_start_4
    iget v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mState:I

    if-eqz v1, :cond_a

    monitor-exit v0

    return-void

    .line 247
    :cond_a
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->chooseAndReserveMemoryRange(ZIJ)V

    .line 254
    const/4 v1, 0x1

    iput v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mState:I

    .line 255
    monitor-exit v0

    .line 256
    return-void

    .line 255
    :catchall_12
    move-exception v1

    monitor-exit v0
    :try_end_14
    .catchall {:try_start_4 .. :try_end_14} :catchall_12

    throw v1
.end method

.method blacklist getSharedRelrosAidl()Landroid/net/http/internal/org/chromium/base/library_loader/IRelroLibInfo;
    .registers 5

    .line 408
    const/4 v0, 0x0

    .line 409
    .local v0, "relros":Landroid/net/http/internal/org/chromium/base/library_loader/IRelroLibInfo;
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 411
    :try_start_4
    iget v2, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mState:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_17

    .line 412
    nop

    .line 413
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mLocalLibInfo:Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;

    invoke-static {v2}, Landroid/net/http/internal/org/chromium/build/NullUtil;->assumeNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;

    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;->toAidl()Landroid/net/http/internal/org/chromium/base/library_loader/IRelroLibInfo;

    move-result-object v2

    move-object v0, v2

    .line 425
    :cond_17
    monitor-exit v1

    .line 426
    return-object v0

    .line 425
    :catchall_19
    move-exception v2

    monitor-exit v1
    :try_end_1b
    .catchall {:try_start_4 .. :try_end_1b} :catchall_19

    throw v2
.end method

.method blacklist isNonZeroLoadAddress(Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;)Z
    .registers 6
    .param p1, "libInfo"    # Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;

    .line 189
    if-eqz p1, :cond_c

    iget-wide v0, p1, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;->mLoadAddress:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method final blacklist loadLibrary(Ljava/lang/String;)V
    .registers 7
    .param p1, "library"    # Ljava/lang/String;

    .line 375
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 381
    :try_start_3
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->ensureInitializedImplicitlyAsLastResort()V

    .line 385
    nop

    .line 387
    iget-boolean v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mRelroProducer:Z

    if-eqz v1, :cond_d

    const/4 v1, 0x1

    goto :goto_e

    :cond_d
    const/4 v1, 0x2

    .line 385
    :goto_e
    invoke-direct {p0, p1, v1}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->attemptLoadLibraryLocked(Ljava/lang/String;I)V
    :try_end_11
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_3 .. :try_end_11} :catch_14
    .catchall {:try_start_3 .. :try_end_11} :catchall_12

    .line 398
    goto :goto_2d

    .line 399
    :catchall_12
    move-exception v1

    goto :goto_39

    .line 388
    :catch_14
    move-exception v1

    .line 389
    .local v1, "e":Ljava/lang/UnsatisfiedLinkError;
    :try_start_15
    const-string v2, "Linker"

    const-string v3, "Failed to load native library with shared RELRO, retrying without"

    invoke-static {v2, v3}, Landroid/net/http/internal/org/chromium/base/Log;->w(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1c
    .catchall {:try_start_15 .. :try_end_1c} :catchall_12

    .line 392
    :try_start_1c
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mLocalLibInfo:Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;

    invoke-static {v2}, Landroid/net/http/internal/org/chromium/build/NullUtil;->assumeNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;

    const-wide/16 v3, 0x0

    iput-wide v3, v2, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;->mLoadAddress:J

    .line 393
    const/4 v2, 0x0

    invoke-direct {p0, p1, v2}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->attemptLoadLibraryLocked(Ljava/lang/String;I)V
    :try_end_2c
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_1c .. :try_end_2c} :catch_2f
    .catchall {:try_start_1c .. :try_end_2c} :catchall_12

    .line 397
    nop

    .line 399
    .end local v1    # "e":Ljava/lang/UnsatisfiedLinkError;
    :goto_2d
    :try_start_2d
    monitor-exit v0

    .line 400
    return-void

    .line 394
    .restart local v1    # "e":Ljava/lang/UnsatisfiedLinkError;
    :catch_2f
    move-exception v2

    .line 395
    .local v2, "e2":Ljava/lang/UnsatisfiedLinkError;
    const-string v3, "Linker"

    const-string v4, "Failed to load native library without RELRO sharing"

    invoke-static {v3, v4}, Landroid/net/http/internal/org/chromium/base/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 396
    nop

    .end local p0    # "this":Landroid/net/http/internal/org/chromium/base/library_loader/Linker;
    .end local p1    # "library":Ljava/lang/String;
    throw v2

    .line 399
    .end local v1    # "e":Ljava/lang/UnsatisfiedLinkError;
    .end local v2    # "e2":Ljava/lang/UnsatisfiedLinkError;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/base/library_loader/Linker;
    .restart local p1    # "library":Ljava/lang/String;
    :goto_39
    monitor-exit v0
    :try_end_3a
    .catchall {:try_start_2d .. :try_end_3a} :catchall_12

    throw v1
.end method

.method blacklist loadLinkerJniLibraryLocked()V
    .registers 2

    .line 605
    nop

    .line 607
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->setEnvForNative()V

    .line 613
    const-string v0, "chromium_android_linker"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 614
    return-void
.end method

.method blacklist pretendLibraryIsLoadedForTesting()V
    .registers 3

    .line 151
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 152
    const/4 v1, 0x3

    :try_start_4
    iput v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mState:I

    .line 153
    monitor-exit v0

    .line 154
    return-void

    .line 153
    :catchall_8
    move-exception v1

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_8

    throw v1
.end method

.method blacklist putLoadAddressToBundle(Landroid/os/Bundle;)V
    .registers 7
    .param p1, "bundle"    # Landroid/os/Bundle;

    .line 312
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 313
    nop

    .line 314
    :try_start_4
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mLocalLibInfo:Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;

    if-eqz v1, :cond_1b

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mLocalLibInfo:Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;

    iget-wide v1, v1, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;->mLoadAddress:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_1b

    .line 315
    const-string v1, "org.chromium.base.android.linker.base_load_address"

    iget-object v2, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mLocalLibInfo:Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;

    iget-wide v2, v2, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;->mLoadAddress:J

    invoke-virtual {p1, v1, v2, v3}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 317
    :cond_1b
    monitor-exit v0

    .line 318
    return-void

    .line 317
    :goto_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_4 .. :try_end_1e} :catchall_1f

    throw v1

    :catchall_1f
    move-exception v1

    goto :goto_1d
.end method

.method blacklist takeSharedRelrosFromAidl(Landroid/net/http/internal/org/chromium/base/library_loader/IRelroLibInfo;)V
    .registers 6
    .param p1, "relros"    # Landroid/net/http/internal/org/chromium/base/library_loader/IRelroLibInfo;

    .line 438
    if-nez p1, :cond_3

    return-void

    .line 439
    :cond_3
    invoke-static {p1}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;->fromAidl(Landroid/net/http/internal/org/chromium/base/library_loader/IRelroLibInfo;)Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;

    move-result-object v0

    .line 440
    .local v0, "newRemote":Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;
    if-nez v0, :cond_a

    return-void

    .line 441
    :cond_a
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 442
    :try_start_d
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mRemoteLibInfo:Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;

    if-eqz v2, :cond_1a

    iget-object v2, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mRemoteLibInfo:Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;

    iget v2, v2, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;->mRelroFd:I

    const/4 v3, -0x1

    if-eq v2, v3, :cond_1a

    .line 451
    monitor-exit v1

    return-void

    .line 453
    :cond_1a
    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mRemoteLibInfo:Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;

    .line 454
    iget v2, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->mState:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_25

    .line 455
    const/4 v2, 0x0

    invoke-direct {p0, v2}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->atomicReplaceRelroLocked(Z)V

    .line 457
    :cond_25
    monitor-exit v1

    .line 458
    return-void

    .line 457
    :catchall_27
    move-exception v2

    monitor-exit v1
    :try_end_29
    .catchall {:try_start_d .. :try_end_29} :catchall_27

    throw v2
.end method
