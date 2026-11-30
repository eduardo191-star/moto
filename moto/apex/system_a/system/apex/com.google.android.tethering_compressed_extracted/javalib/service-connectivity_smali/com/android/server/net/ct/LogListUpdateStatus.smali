.class public abstract Lcom/android/server/net/ct/LogListUpdateStatus;
.super Ljava/lang/Object;
.source "LogListUpdateStatus.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/net/ct/LogListUpdateStatus$Builder;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static builder()Lcom/android/server/net/ct/LogListUpdateStatus$Builder;
    .registers 3

    .line 98
    new-instance v0, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus$Builder;

    invoke-direct {v0}, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus$Builder;-><init>()V

    sget-object v1, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->UNKNOWN_STATE:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    .line 99
    invoke-virtual {v0, v1}, Lcom/android/server/net/ct/AutoValue_LogListUpdateStatus$Builder;->setState(Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;)Lcom/android/server/net/ct/LogListUpdateStatus$Builder;

    move-result-object v0

    const-string v1, ""

    .line 100
    invoke-virtual {v0, v1}, Lcom/android/server/net/ct/LogListUpdateStatus$Builder;->setSignature(Ljava/lang/String;)Lcom/android/server/net/ct/LogListUpdateStatus$Builder;

    move-result-object v0

    const-wide/16 v1, 0x0

    .line 101
    invoke-virtual {v0, v1, v2}, Lcom/android/server/net/ct/LogListUpdateStatus$Builder;->setLogListTimestamp(J)Lcom/android/server/net/ct/LogListUpdateStatus$Builder;

    move-result-object v0

    const/4 v1, 0x0

    .line 102
    invoke-virtual {v0, v1}, Lcom/android/server/net/ct/LogListUpdateStatus$Builder;->setHttpErrorStatusCode(I)Lcom/android/server/net/ct/LogListUpdateStatus$Builder;

    move-result-object v0

    .line 103
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/net/ct/LogListUpdateStatus$Builder;->setDownloadStatus(Ljava/util/Optional;)Lcom/android/server/net/ct/LogListUpdateStatus$Builder;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method abstract downloadStatus()Ljava/util/Optional;
.end method

.method hasSignature()Z
    .registers 2

    .line 65
    invoke-virtual {p0}, Lcom/android/server/net/ct/LogListUpdateStatus;->signature()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_12

    invoke-virtual {p0}, Lcom/android/server/net/ct/LogListUpdateStatus;->signature()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    const/4 p0, 0x0

    return p0
.end method

.method abstract httpErrorStatusCode()I
.end method

.method isLogListAvailable()Z
    .registers 3

    .line 73
    invoke-virtual {p0}, Lcom/android/server/net/ct/LogListUpdateStatus;->state()Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    move-result-object v0

    sget-object v1, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->SUCCESS:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    if-eq v0, v1, :cond_13

    invoke-virtual {p0}, Lcom/android/server/net/ct/LogListUpdateStatus;->state()Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    move-result-object p0

    sget-object v0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->VERSION_ALREADY_EXISTS:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    if-ne p0, v0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    return p0

    :cond_13
    :goto_13
    const/4 p0, 0x1

    return p0
.end method

.method isPublicKeySet()Z
    .registers 3

    .line 50
    invoke-virtual {p0}, Lcom/android/server/net/ct/LogListUpdateStatus;->state()Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    move-result-object v0

    sget-object v1, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->PUBLIC_KEY_INVALID:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    if-eq v0, v1, :cond_1a

    .line 51
    invoke-virtual {p0}, Lcom/android/server/net/ct/LogListUpdateStatus;->state()Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    move-result-object v0

    sget-object v1, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->PUBLIC_KEY_NOT_ALLOWED:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    if-eq v0, v1, :cond_1a

    .line 52
    invoke-virtual {p0}, Lcom/android/server/net/ct/LogListUpdateStatus;->state()Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    move-result-object p0

    sget-object v0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->UNABLE_TO_READ_FILE:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    if-eq p0, v0, :cond_1a

    const/4 p0, 0x1

    return p0

    :cond_1a
    const/4 p0, 0x0

    return p0
.end method

.method isSignatureVerified()Z
    .registers 3

    .line 57
    invoke-virtual {p0}, Lcom/android/server/net/ct/LogListUpdateStatus;->state()Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    move-result-object v0

    sget-object v1, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->PUBLIC_KEY_NOT_FOUND:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    if-eq v0, v1, :cond_2a

    .line 58
    invoke-virtual {p0}, Lcom/android/server/net/ct/LogListUpdateStatus;->state()Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    move-result-object v0

    sget-object v1, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->SIGNATURE_INVALID:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    if-eq v0, v1, :cond_2a

    .line 59
    invoke-virtual {p0}, Lcom/android/server/net/ct/LogListUpdateStatus;->state()Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    move-result-object v0

    sget-object v1, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->SIGNATURE_NOT_FOUND:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    if-eq v0, v1, :cond_2a

    .line 60
    invoke-virtual {p0}, Lcom/android/server/net/ct/LogListUpdateStatus;->state()Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    move-result-object v0

    sget-object v1, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->SIGNATURE_VERIFICATION_FAILED:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    if-eq v0, v1, :cond_2a

    .line 61
    invoke-virtual {p0}, Lcom/android/server/net/ct/LogListUpdateStatus;->state()Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    move-result-object p0

    sget-object v0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->UNABLE_TO_READ_FILE:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    if-eq p0, v0, :cond_2a

    const/4 p0, 0x1

    return p0

    :cond_2a
    const/4 p0, 0x0

    return p0
.end method

.method isSuccessful()Z
    .registers 2

    .line 69
    invoke-virtual {p0}, Lcom/android/server/net/ct/LogListUpdateStatus;->state()Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    move-result-object p0

    sget-object v0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->SUCCESS:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    if-ne p0, v0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method abstract logListTimestamp()J
.end method

.method abstract signature()Ljava/lang/String;
.end method

.method abstract state()Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;
.end method

.method abstract toBuilder()Lcom/android/server/net/ct/LogListUpdateStatus$Builder;
.end method
