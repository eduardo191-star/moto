.class public Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;
.super Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;
.source "ExperimentalCronetEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# direct methods
.method public constructor blacklist <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 103
    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;-><init>(Landroid/content/Context;)V

    .line 104
    return-void
.end method

.method public constructor blacklist <init>(Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;)V
    .registers 2
    .param p1, "builderDelegate"    # Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;

    .line 115
    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;-><init>(Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;)V

    .line 116
    return-void
.end method


# virtual methods
.method public bridge synthetic blacklist addPublicKeyPins(Ljava/lang/String;Ljava/util/Set;ZLjava/util/Date;)Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 93
    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;->addPublicKeyPins(Ljava/lang/String;Ljava/util/Set;ZLjava/util/Date;)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    move-result-object p1

    return-object p1
.end method

.method public blacklist addPublicKeyPins(Ljava/lang/String;Ljava/util/Set;ZLjava/util/Date;)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;
    .registers 5
    .param p1, "hostName"    # Ljava/lang/String;
    .param p3, "includeSubdomains"    # Z
    .param p4, "expirationDate"    # Ljava/util/Date;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "[B>;Z",
            "Ljava/util/Date;",
            ")",
            "Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;"
        }
    .end annotation

    .line 217
    .local p2, "pinsSha256":Ljava/util/Set;, "Ljava/util/Set<[B>;"
    invoke-super {p0, p1, p2, p3, p4}, Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;->addPublicKeyPins(Ljava/lang/String;Ljava/util/Set;ZLjava/util/Date;)Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;

    .line 218
    return-object p0
.end method

.method public bridge synthetic blacklist addQuicHint(Ljava/lang/String;II)Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 93
    invoke-virtual {p0, p1, p2, p3}, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;->addQuicHint(Ljava/lang/String;II)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    move-result-object p1

    return-object p1
.end method

.method public blacklist addQuicHint(Ljava/lang/String;II)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;
    .registers 4
    .param p1, "host"    # Ljava/lang/String;
    .param p2, "port"    # I
    .param p3, "alternatePort"    # I

    .line 207
    invoke-super {p0, p1, p2, p3}, Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;->addQuicHint(Ljava/lang/String;II)Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;

    .line 208
    return-object p0
.end method

.method public bridge synthetic blacklist build()Landroid/net/http/internal/org/chromium/net/CronetEngine;
    .registers 2

    .line 93
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;->build()Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine;

    move-result-object v0

    return-object v0
.end method

.method public blacklist build()Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine;
    .registers 2

    .line 241
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;->buildExperimental()Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist enableHttp2(Z)Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 93
    invoke-virtual {p0, p1}, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;->enableHttp2(Z)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    move-result-object p1

    return-object p1
.end method

.method public blacklist enableHttp2(Z)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;
    .registers 2
    .param p1, "value"    # Z

    .line 169
    invoke-super {p0, p1}, Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;->enableHttp2(Z)Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;

    .line 170
    return-object p0
.end method

.method public bridge synthetic blacklist enableHttpCache(IJ)Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 93
    invoke-virtual {p0, p1, p2, p3}, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;->enableHttpCache(IJ)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    move-result-object p1

    return-object p1
.end method

.method public blacklist enableHttpCache(IJ)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;
    .registers 4
    .param p1, "cacheMode"    # I
    .param p2, "maxSize"    # J

    .line 201
    invoke-super {p0, p1, p2, p3}, Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;->enableHttpCache(IJ)Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;

    .line 202
    return-object p0
.end method

.method public bridge synthetic blacklist enableNetworkQualityEstimator(Z)Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 93
    invoke-virtual {p0, p1}, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;->enableNetworkQualityEstimator(Z)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    move-result-object p1

    return-object p1
.end method

.method public blacklist enableNetworkQualityEstimator(Z)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;
    .registers 2
    .param p1, "value"    # Z

    .line 229
    invoke-super {p0, p1}, Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;->enableNetworkQualityEstimator(Z)Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;

    .line 230
    return-object p0
.end method

.method public bridge synthetic blacklist enablePublicKeyPinningBypassForLocalTrustAnchors(Z)Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 93
    invoke-virtual {p0, p1}, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;->enablePublicKeyPinningBypassForLocalTrustAnchors(Z)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    move-result-object p1

    return-object p1
.end method

.method public blacklist enablePublicKeyPinningBypassForLocalTrustAnchors(Z)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;
    .registers 2
    .param p1, "value"    # Z

    .line 223
    invoke-super {p0, p1}, Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;->enablePublicKeyPinningBypassForLocalTrustAnchors(Z)Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;

    .line 224
    return-object p0
.end method

.method public bridge synthetic blacklist enableQuic(Z)Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 93
    invoke-virtual {p0, p1}, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;->enableQuic(Z)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    move-result-object p1

    return-object p1
.end method

.method public blacklist enableQuic(Z)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;
    .registers 2
    .param p1, "value"    # Z

    .line 163
    invoke-super {p0, p1}, Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;->enableQuic(Z)Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;

    .line 164
    return-object p0
.end method

.method public bridge synthetic blacklist enableSdch(Z)Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 93
    invoke-virtual {p0, p1}, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;->enableSdch(Z)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    move-result-object p1

    return-object p1
.end method

.method public blacklist enableSdch(Z)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;
    .registers 2
    .param p1, "value"    # Z

    .line 196
    return-object p0
.end method

.method public blacklist getBuilderDelegate()Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;
    .registers 2

    .line 137
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;->mBuilderDelegate:Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;

    return-object v0
.end method

.method public bridge synthetic blacklist setConnectionMigrationOptions(Landroid/net/http/internal/org/chromium/net/ConnectionMigrationOptions;)Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 93
    invoke-virtual {p0, p1}, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;->setConnectionMigrationOptions(Landroid/net/http/internal/org/chromium/net/ConnectionMigrationOptions;)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setConnectionMigrationOptions(Landroid/net/http/internal/org/chromium/net/ConnectionMigrationOptions;)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;
    .registers 2
    .param p1, "options"    # Landroid/net/http/internal/org/chromium/net/ConnectionMigrationOptions;

    .line 190
    invoke-super {p0, p1}, Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;->setConnectionMigrationOptions(Landroid/net/http/internal/org/chromium/net/ConnectionMigrationOptions;)Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;

    .line 191
    return-object p0
.end method

.method public bridge synthetic blacklist setDnsOptions(Landroid/net/http/internal/org/chromium/net/DnsOptions;)Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 93
    invoke-virtual {p0, p1}, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;->setDnsOptions(Landroid/net/http/internal/org/chromium/net/DnsOptions;)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setDnsOptions(Landroid/net/http/internal/org/chromium/net/DnsOptions;)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;
    .registers 2
    .param p1, "options"    # Landroid/net/http/internal/org/chromium/net/DnsOptions;

    .line 183
    invoke-super {p0, p1}, Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;->setDnsOptions(Landroid/net/http/internal/org/chromium/net/DnsOptions;)Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;

    .line 184
    return-object p0
.end method

.method public blacklist setExperimentalOptions(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;
    .registers 3
    .param p1, "options"    # Ljava/lang/String;

    .line 125
    nop

    .line 126
    invoke-static {p1}, Landroid/net/http/internal/org/chromium/net/ExperimentalOptionsTranslator;->toJsonExperimentalOptions(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;->mParsedExperimentalOptions:Lorg/json/JSONObject;

    .line 127
    return-object p0
.end method

.method public bridge synthetic blacklist setLibraryLoader(Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder$LibraryLoader;)Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 93
    invoke-virtual {p0, p1}, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;->setLibraryLoader(Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder$LibraryLoader;)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setLibraryLoader(Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder$LibraryLoader;)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;
    .registers 2
    .param p1, "loader"    # Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder$LibraryLoader;

    .line 157
    invoke-super {p0, p1}, Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;->setLibraryLoader(Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder$LibraryLoader;)Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;

    .line 158
    return-object p0
.end method

.method public bridge synthetic blacklist setQuicOptions(Landroid/net/http/internal/org/chromium/net/QuicOptions;)Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 93
    invoke-virtual {p0, p1}, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;->setQuicOptions(Landroid/net/http/internal/org/chromium/net/QuicOptions;)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setQuicOptions(Landroid/net/http/internal/org/chromium/net/QuicOptions;)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;
    .registers 2
    .param p1, "options"    # Landroid/net/http/internal/org/chromium/net/QuicOptions;

    .line 176
    invoke-super {p0, p1}, Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;->setQuicOptions(Landroid/net/http/internal/org/chromium/net/QuicOptions;)Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;

    .line 177
    return-object p0
.end method

.method public bridge synthetic blacklist setStoragePath(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 93
    invoke-virtual {p0, p1}, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;->setStoragePath(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setStoragePath(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;
    .registers 2
    .param p1, "value"    # Ljava/lang/String;

    .line 151
    invoke-super {p0, p1}, Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;->setStoragePath(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;

    .line 152
    return-object p0
.end method

.method public bridge synthetic blacklist setThreadPriority(I)Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 93
    invoke-virtual {p0, p1}, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;->setThreadPriority(I)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setThreadPriority(I)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;
    .registers 2
    .param p1, "priority"    # I

    .line 235
    invoke-super {p0, p1}, Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;->setThreadPriority(I)Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;

    .line 236
    return-object p0
.end method

.method public bridge synthetic blacklist setUserAgent(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 93
    invoke-virtual {p0, p1}, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;->setUserAgent(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    move-result-object p1

    return-object p1
.end method

.method public blacklist setUserAgent(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;
    .registers 2
    .param p1, "userAgent"    # Ljava/lang/String;

    .line 145
    invoke-super {p0, p1}, Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;->setUserAgent(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;

    .line 146
    return-object p0
.end method
