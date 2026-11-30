.class abstract Lcom/android/server/net/ct/DownloadHelper$DownloadStatus$Builder;
.super Ljava/lang/Object;
.source "DownloadHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/net/ct/DownloadHelper$DownloadStatus;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x408
    name = "Builder"
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 158
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method abstract build()Lcom/android/server/net/ct/DownloadHelper$DownloadStatus;
.end method

.method abstract setDownloadId(J)Lcom/android/server/net/ct/DownloadHelper$DownloadStatus$Builder;
.end method

.method abstract setReason(I)Lcom/android/server/net/ct/DownloadHelper$DownloadStatus$Builder;
.end method

.method abstract setStatus(I)Lcom/android/server/net/ct/DownloadHelper$DownloadStatus$Builder;
.end method
