.class public abstract Lcom/android/server/net/ct/DownloadHelper$DownloadStatus;
.super Ljava/lang/Object;
.source "DownloadHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/net/ct/DownloadHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "DownloadStatus"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/net/ct/DownloadHelper$DownloadStatus$Builder;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 124
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static builder()Lcom/android/server/net/ct/DownloadHelper$DownloadStatus$Builder;
    .registers 3

    .line 169
    new-instance v0, Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus$Builder;

    invoke-direct {v0}, Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus$Builder;-><init>()V

    const-wide/16 v1, -0x1

    .line 170
    invoke-virtual {v0, v1, v2}, Lcom/android/server/net/ct/AutoValue_DownloadHelper_DownloadStatus$Builder;->setDownloadId(J)Lcom/android/server/net/ct/DownloadHelper$DownloadStatus$Builder;

    move-result-object v0

    const/4 v1, -0x1

    .line 171
    invoke-virtual {v0, v1}, Lcom/android/server/net/ct/DownloadHelper$DownloadStatus$Builder;->setStatus(I)Lcom/android/server/net/ct/DownloadHelper$DownloadStatus$Builder;

    move-result-object v0

    .line 172
    invoke-virtual {v0, v1}, Lcom/android/server/net/ct/DownloadHelper$DownloadStatus$Builder;->setReason(I)Lcom/android/server/net/ct/DownloadHelper$DownloadStatus$Builder;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method abstract downloadId()J
.end method

.method isHttpError()Z
    .registers 3

    .line 147
    invoke-virtual {p0}, Lcom/android/server/net/ct/DownloadHelper$DownloadStatus;->status()I

    move-result v0

    .line 148
    invoke-virtual {p0}, Lcom/android/server/net/ct/DownloadHelper$DownloadStatus;->reason()I

    move-result p0

    const/16 v1, 0x10

    if-ne v0, v1, :cond_22

    const/16 v0, 0x3ec

    if-eq p0, v0, :cond_20

    const/16 v0, 0x3ed

    if-eq p0, v0, :cond_20

    const/16 v0, 0x3ea

    if-eq p0, v0, :cond_20

    const/16 v0, 0x190

    if-gt v0, p0, :cond_22

    const/16 v0, 0x258

    if-ge p0, v0, :cond_22

    :cond_20
    const/4 p0, 0x1

    return p0

    :cond_22
    const/4 p0, 0x0

    return p0
.end method

.method isSuccessful()Z
    .registers 2

    .line 133
    invoke-virtual {p0}, Lcom/android/server/net/ct/DownloadHelper$DownloadStatus;->status()I

    move-result p0

    const/16 v0, 0x8

    if-ne p0, v0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method abstract reason()I
.end method

.method abstract status()I
.end method
