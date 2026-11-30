.class public Lcom/android/server/wifi/util/InformationElementUtil$EhtCapabilities;
.super Ljava/lang/Object;
.source "InformationElementUtil.java"


# instance fields
.field private mEhtMacCapabilitiesInformation:Lcom/android/server/wifi/util/InformationElementUtil$EhtCapabilities$EhtMacCapabilitiesInformation;

.field private mPresent:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 1180
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 1201
    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$EhtCapabilities;->mPresent:Z

    .line 1203
    new-instance v0, Lcom/android/server/wifi/util/InformationElementUtil$EhtCapabilities$EhtMacCapabilitiesInformation;

    invoke-direct {v0}, Lcom/android/server/wifi/util/InformationElementUtil$EhtCapabilities$EhtMacCapabilitiesInformation;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$EhtCapabilities;->mEhtMacCapabilitiesInformation:Lcom/android/server/wifi/util/InformationElementUtil$EhtCapabilities$EhtMacCapabilitiesInformation;

    return-void
.end method


# virtual methods
.method public from(Landroid/net/wifi/ScanResult$InformationElement;)V
    .registers 4

    .line 1231
    iget v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    const/16 v1, 0xff

    if-ne v0, v1, :cond_1f

    iget v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->idExt:I

    const/16 v1, 0x6c

    if-ne v0, v1, :cond_1f

    const/4 v0, 0x1

    .line 1235
    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$EhtCapabilities;->mPresent:Z

    .line 1236
    iget-object p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$EhtCapabilities;->mEhtMacCapabilitiesInformation:Lcom/android/server/wifi/util/InformationElementUtil$EhtCapabilities$EhtMacCapabilitiesInformation;

    iget-object p1, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    sget v0, Lcom/android/server/wifi/util/InformationElementUtil$EhtCapabilities$EhtMacCapabilitiesInformation;->startOffset:I

    sget v1, Lcom/android/server/wifi/util/InformationElementUtil$EhtCapabilities$EhtMacCapabilitiesInformation;->endOffset:I

    invoke-static {p1, v0, v1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/util/InformationElementUtil$EhtCapabilities$EhtMacCapabilitiesInformation;->from([B)V

    return-void

    .line 1233
    :cond_1f
    const-string p0, "Element id is not EHT_CAPABILITIES: "

    iget p1, p1, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    invoke-static {p0, p1}, Lcom/android/server/wifi/util/NativeUtil$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    return-void
.end method

.method public isEpcsPriorityAccessSupported()Z
    .registers 1

    .line 1226
    iget-object p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$EhtCapabilities;->mEhtMacCapabilitiesInformation:Lcom/android/server/wifi/util/InformationElementUtil$EhtCapabilities$EhtMacCapabilitiesInformation;

    iget-boolean p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$EhtCapabilities$EhtMacCapabilitiesInformation;->isEpcsPriorityAccessSupported:Z

    return p0
.end method

.method public isRestrictedTwtSupported()Z
    .registers 1

    .line 1216
    iget-object p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$EhtCapabilities;->mEhtMacCapabilitiesInformation:Lcom/android/server/wifi/util/InformationElementUtil$EhtCapabilities$EhtMacCapabilitiesInformation;

    iget-boolean p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$EhtCapabilities$EhtMacCapabilitiesInformation;->isRestrictedTwtSupported:Z

    return p0
.end method
