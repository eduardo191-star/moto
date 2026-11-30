.class Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;
.super Ljava/lang/Object;
.source "Linker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/base/library_loader/Linker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "LibInfo"
.end annotation


# instance fields
.field public blacklist mLibFilePath:Ljava/lang/String;

.field public blacklist mLoadAddress:J

.field public blacklist mLoadSize:J

.field public blacklist mRelroFd:I

.field public blacklist mRelroSize:J

.field public blacklist mRelroStart:J


# direct methods
.method constructor blacklist <init>()V
    .registers 2

    .line 648
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 711
    const/4 v0, -0x1

    iput v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;->mRelroFd:I

    .line 648
    return-void
.end method

.method constructor blacklist <init>(Landroid/net/http/internal/org/chromium/base/library_loader/IRelroLibInfo;)V
    .registers 5
    .param p1, "info"    # Landroid/net/http/internal/org/chromium/base/library_loader/IRelroLibInfo;

    .line 651
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 711
    const/4 v0, -0x1

    iput v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;->mRelroFd:I

    .line 653
    iget-object v1, p1, Landroid/net/http/internal/org/chromium/base/library_loader/IRelroLibInfo;->libFilePath:Ljava/lang/String;

    iput-object v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;->mLibFilePath:Ljava/lang/String;

    .line 654
    iget-wide v1, p1, Landroid/net/http/internal/org/chromium/base/library_loader/IRelroLibInfo;->loadAddress:J

    iput-wide v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;->mLoadAddress:J

    .line 655
    iget-wide v1, p1, Landroid/net/http/internal/org/chromium/base/library_loader/IRelroLibInfo;->loadSize:J

    iput-wide v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;->mLoadSize:J

    .line 656
    iget-wide v1, p1, Landroid/net/http/internal/org/chromium/base/library_loader/IRelroLibInfo;->relroStart:J

    iput-wide v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;->mRelroStart:J

    .line 657
    iget-wide v1, p1, Landroid/net/http/internal/org/chromium/base/library_loader/IRelroLibInfo;->relroSize:J

    iput-wide v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;->mRelroSize:J

    .line 658
    iget-object v1, p1, Landroid/net/http/internal/org/chromium/base/library_loader/IRelroLibInfo;->fd:Landroid/os/ParcelFileDescriptor;

    if-eqz v1, :cond_36

    .line 660
    :try_start_1e
    iget-object v0, p1, Landroid/net/http/internal/org/chromium/base/library_loader/IRelroLibInfo;->fd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->dup()Landroid/os/ParcelFileDescriptor;

    move-result-object v0

    .line 663
    .local v0, "fd":Landroid/os/ParcelFileDescriptor;
    if-eqz v0, :cond_35

    .line 664
    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->detachFd()I

    move-result v1

    iput v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;->mRelroFd:I
    :try_end_2c
    .catch Ljava/io/IOException; {:try_start_1e .. :try_end_2c} :catch_2d

    goto :goto_35

    .line 666
    .end local v0    # "fd":Landroid/os/ParcelFileDescriptor;
    :catch_2d
    move-exception v0

    .line 667
    .local v0, "e":Ljava/io/IOException;
    const-string v1, "Linker"

    const-string v2, "Failed to create LibInfo from aidl."

    invoke-static {v1, v2, v0}, Landroid/net/http/internal/org/chromium/base/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 668
    .end local v0    # "e":Ljava/io/IOException;
    :cond_35
    :goto_35
    goto :goto_38

    .line 670
    :cond_36
    iput v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;->mRelroFd:I

    .line 672
    :goto_38
    return-void
.end method

.method public static blacklist fromAidl(Landroid/net/http/internal/org/chromium/base/library_loader/IRelroLibInfo;)Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;
    .registers 2
    .param p0, "aidlInfo"    # Landroid/net/http/internal/org/chromium/base/library_loader/IRelroLibInfo;

    .line 682
    new-instance v0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;

    invoke-direct {v0, p0}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;-><init>(Landroid/net/http/internal/org/chromium/base/library_loader/IRelroLibInfo;)V

    return-object v0
.end method


# virtual methods
.method public blacklist close()V
    .registers 2

    .line 675
    iget v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;->mRelroFd:I

    if-ltz v0, :cond_10

    .line 676
    iget v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;->mRelroFd:I

    invoke-static {v0}, Landroid/os/ParcelFileDescriptor;->adoptFd(I)Landroid/os/ParcelFileDescriptor;

    move-result-object v0

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/StreamUtil;->closeQuietly(Ljava/io/Closeable;)V

    .line 677
    const/4 v0, -0x1

    iput v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;->mRelroFd:I

    .line 679
    :cond_10
    return-void
.end method

.method public blacklist toAidl()Landroid/net/http/internal/org/chromium/base/library_loader/IRelroLibInfo;
    .registers 5

    .line 686
    new-instance v0, Landroid/net/http/internal/org/chromium/base/library_loader/IRelroLibInfo;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/library_loader/IRelroLibInfo;-><init>()V

    .line 687
    .local v0, "info":Landroid/net/http/internal/org/chromium/base/library_loader/IRelroLibInfo;
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;->mLibFilePath:Ljava/lang/String;

    iput-object v1, v0, Landroid/net/http/internal/org/chromium/base/library_loader/IRelroLibInfo;->libFilePath:Ljava/lang/String;

    .line 688
    iget-wide v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;->mLoadAddress:J

    iput-wide v1, v0, Landroid/net/http/internal/org/chromium/base/library_loader/IRelroLibInfo;->loadAddress:J

    .line 689
    iget-wide v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;->mLoadSize:J

    iput-wide v1, v0, Landroid/net/http/internal/org/chromium/base/library_loader/IRelroLibInfo;->loadSize:J

    .line 690
    iget-wide v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;->mRelroStart:J

    iput-wide v1, v0, Landroid/net/http/internal/org/chromium/base/library_loader/IRelroLibInfo;->relroStart:J

    .line 691
    iget-wide v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;->mRelroSize:J

    iput-wide v1, v0, Landroid/net/http/internal/org/chromium/base/library_loader/IRelroLibInfo;->relroSize:J

    .line 692
    iget v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;->mRelroFd:I

    if-ltz v1, :cond_2e

    .line 694
    :try_start_1d
    iget v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/Linker$LibInfo;->mRelroFd:I

    invoke-static {v1}, Landroid/os/ParcelFileDescriptor;->fromFd(I)Landroid/os/ParcelFileDescriptor;

    move-result-object v1

    iput-object v1, v0, Landroid/net/http/internal/org/chromium/base/library_loader/IRelroLibInfo;->fd:Landroid/os/ParcelFileDescriptor;
    :try_end_25
    .catch Ljava/io/IOException; {:try_start_1d .. :try_end_25} :catch_26

    .line 697
    goto :goto_2e

    .line 695
    :catch_26
    move-exception v1

    .line 696
    .local v1, "e":Ljava/io/IOException;
    const-string v2, "Linker"

    const-string v3, "Can\'t write LibInfo file descriptor to aidl parcelable"

    invoke-static {v2, v3, v1}, Landroid/net/http/internal/org/chromium/base/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 700
    .end local v1    # "e":Ljava/io/IOException;
    :cond_2e
    :goto_2e
    return-object v0
.end method
