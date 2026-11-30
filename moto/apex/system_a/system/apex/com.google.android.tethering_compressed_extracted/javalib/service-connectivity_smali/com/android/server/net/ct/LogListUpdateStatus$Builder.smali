.class abstract Lcom/android/server/net/ct/LogListUpdateStatus$Builder;
.super Ljava/lang/Object;
.source "LogListUpdateStatus.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/net/ct/LogListUpdateStatus;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x408
    name = "Builder"
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method abstract build()Lcom/android/server/net/ct/LogListUpdateStatus;
.end method

.method abstract setDownloadStatus(Ljava/util/Optional;)Lcom/android/server/net/ct/LogListUpdateStatus$Builder;
.end method

.method abstract setHttpErrorStatusCode(I)Lcom/android/server/net/ct/LogListUpdateStatus$Builder;
.end method

.method abstract setLogListTimestamp(J)Lcom/android/server/net/ct/LogListUpdateStatus$Builder;
.end method

.method abstract setSignature(Ljava/lang/String;)Lcom/android/server/net/ct/LogListUpdateStatus$Builder;
.end method

.method abstract setState(Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;)Lcom/android/server/net/ct/LogListUpdateStatus$Builder;
.end method
