.class public final synthetic Lcom/android/server/net/ct/CertificateTransparencyDownloader$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/android/server/net/ct/CertificateTransparencyDownloader;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/net/ct/CertificateTransparencyDownloader;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/net/ct/CertificateTransparencyDownloader$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/net/ct/CertificateTransparencyDownloader;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/net/ct/CertificateTransparencyDownloader$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/net/ct/CertificateTransparencyDownloader;

    check-cast p1, Lcom/android/server/net/ct/CompatibilityVersion;

    invoke-virtual {p0, p1}, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->getMetadataDownloadId(Lcom/android/server/net/ct/CompatibilityVersion;)J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method
