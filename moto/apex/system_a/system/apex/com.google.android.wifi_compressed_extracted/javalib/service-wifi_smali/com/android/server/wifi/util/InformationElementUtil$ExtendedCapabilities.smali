.class public Lcom/android/server/wifi/util/InformationElementUtil$ExtendedCapabilities;
.super Ljava/lang/Object;
.source "InformationElementUtil.java"


# instance fields
.field public capabilitiesBitSet:Ljava/util/BitSet;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 1871
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1872
    new-instance v0, Ljava/util/BitSet;

    invoke-direct {v0}, Ljava/util/BitSet;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$ExtendedCapabilities;->capabilitiesBitSet:Ljava/util/BitSet;

    return-void
.end method

.method public constructor <init>(Lcom/android/server/wifi/util/InformationElementUtil$ExtendedCapabilities;)V
    .registers 2

    .line 1875
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1876
    iget-object p1, p1, Lcom/android/server/wifi/util/InformationElementUtil$ExtendedCapabilities;->capabilitiesBitSet:Ljava/util/BitSet;

    iput-object p1, p0, Lcom/android/server/wifi/util/InformationElementUtil$ExtendedCapabilities;->capabilitiesBitSet:Ljava/util/BitSet;

    return-void
.end method


# virtual methods
.method public from(Landroid/net/wifi/ScanResult$InformationElement;)V
    .registers 2

    .line 1885
    iget-object p1, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    invoke-static {p1}, Ljava/util/BitSet;->valueOf([B)Ljava/util/BitSet;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/util/InformationElementUtil$ExtendedCapabilities;->capabilitiesBitSet:Ljava/util/BitSet;

    return-void
.end method

.method public is80211McRTTResponder()Z
    .registers 2

    .line 1868
    iget-object p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$ExtendedCapabilities;->capabilitiesBitSet:Ljava/util/BitSet;

    const/16 v0, 0x46

    invoke-virtual {p0, v0}, Ljava/util/BitSet;->get(I)Z

    move-result p0

    return p0
.end method

.method public is80211azNtbResponder()Z
    .registers 2

    .line 1834
    iget-object p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$ExtendedCapabilities;->capabilitiesBitSet:Ljava/util/BitSet;

    const/16 v0, 0x5a

    invoke-virtual {p0, v0}, Ljava/util/BitSet;->get(I)Z

    move-result p0

    return p0
.end method

.method public is80211azTbResponder()Z
    .registers 2

    .line 1826
    iget-object p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$ExtendedCapabilities;->capabilitiesBitSet:Ljava/util/BitSet;

    const/16 v0, 0x5b

    invoke-virtual {p0, v0}, Ljava/util/BitSet;->get(I)Z

    move-result p0

    return p0
.end method

.method public isFilsCapable()Z
    .registers 2

    .line 1854
    iget-object p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$ExtendedCapabilities;->capabilitiesBitSet:Ljava/util/BitSet;

    const/16 v0, 0x48

    invoke-virtual {p0, v0}, Ljava/util/BitSet;->get(I)Z

    move-result p0

    return p0
.end method

.method public isStrictUtf8()Z
    .registers 2

    .line 1861
    iget-object p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$ExtendedCapabilities;->capabilitiesBitSet:Ljava/util/BitSet;

    const/16 v0, 0x30

    invoke-virtual {p0, v0}, Ljava/util/BitSet;->get(I)Z

    move-result p0

    return p0
.end method
