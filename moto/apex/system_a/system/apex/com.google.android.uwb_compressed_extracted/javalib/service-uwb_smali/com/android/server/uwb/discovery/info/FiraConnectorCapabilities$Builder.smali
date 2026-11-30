.class public final Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities$Builder;
.super Ljava/lang/Object;
.source "FiraConnectorCapabilities.java"


# instance fields
.field private mMaxConcurrentFragmentedMessageSessionSupported:I

.field private mMaxMessageBufferSize:I

.field private mOptimizedDataPacketSize:I

.field private mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

.field private mSecureComponentInfos:Ljava/util/List;


# direct methods
.method public constructor <init>()V
    .registers 4

    .line 183
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 185
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {v0, v2, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;-><init>(II)V

    iput-object v0, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities$Builder;->mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    const/16 v0, 0x14

    .line 189
    iput v0, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities$Builder;->mOptimizedDataPacketSize:I

    const/16 v0, 0x107

    .line 192
    iput v0, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities$Builder;->mMaxMessageBufferSize:I

    .line 195
    iput v2, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities$Builder;->mMaxConcurrentFragmentedMessageSessionSupported:I

    .line 197
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities$Builder;->mSecureComponentInfos:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public addSecureComponentInfo(Lcom/android/server/uwb/discovery/info/SecureComponentInfo;)Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities$Builder;
    .registers 3

    if-eqz p1, :cond_8

    .line 277
    iget-object v0, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities$Builder;->mSecureComponentInfos:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0

    .line 275
    :cond_8
    const-string p0, "secureComponentInfo is null"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public build()Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities;
    .registers 8

    .line 283
    new-instance v0, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities;

    iget-object v1, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities$Builder;->mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    iget v2, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities$Builder;->mOptimizedDataPacketSize:I

    iget v3, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities$Builder;->mMaxMessageBufferSize:I

    iget v4, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities$Builder;->mMaxConcurrentFragmentedMessageSessionSupported:I

    iget-object v5, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities$Builder;->mSecureComponentInfos:Ljava/util/List;

    const/4 v6, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities;-><init>(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;IIILjava/util/List;Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities-IA;)V

    return-object v0
.end method

.method public setMaxConcurrentFragmentedMessageSessionSupported(I)Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities$Builder;
    .registers 3

    const/4 v0, 0x1

    if-lt p1, v0, :cond_6

    .line 262
    iput p1, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities$Builder;->mMaxConcurrentFragmentedMessageSessionSupported:I

    return-object p0

    .line 258
    :cond_6
    const-string p0, "maxConcurrentFragmentedMessageSessionSupported is below minimum value 1: "

    invoke-static {p0, p1}, Lcom/android/x/uwb/com/google/common/base/Preconditions$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setMaxMessageBufferSize(I)Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities$Builder;
    .registers 3

    const/16 v0, 0x107

    if-lt p1, v0, :cond_7

    .line 242
    iput p1, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities$Builder;->mMaxMessageBufferSize:I

    return-object p0

    .line 239
    :cond_7
    const-string p0, "maxMessageBufferSize is below minimum value 263: "

    invoke-static {p0, p1}, Lcom/android/x/uwb/com/google/common/base/Preconditions$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setOptimizedDataPacketSize(I)Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities$Builder;
    .registers 3

    const/4 v0, 0x1

    if-lt p1, v0, :cond_6

    .line 227
    iput p1, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities$Builder;->mOptimizedDataPacketSize:I

    return-object p0

    .line 223
    :cond_6
    const-string p0, "optimizedDataPacketSize is below minimum value 1: "

    invoke-static {p0, p1}, Lcom/android/x/uwb/com/google/common/base/Preconditions$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setProtocolVersion(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities$Builder;
    .registers 4

    .line 208
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMajor()I

    move-result v0

    const/4 v1, 0x1

    if-lt v0, v1, :cond_a

    .line 211
    iput-object p1, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorCapabilities$Builder;->mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    return-object p0

    .line 209
    :cond_a
    const-string p0, "protocolVersion is below minimum value 1.0"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method
