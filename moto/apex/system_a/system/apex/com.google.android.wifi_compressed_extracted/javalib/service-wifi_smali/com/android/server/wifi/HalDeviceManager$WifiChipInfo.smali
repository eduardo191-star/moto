.class Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;
.super Ljava/lang/Object;
.source "HalDeviceManager.java"


# instance fields
.field public availableModes:Ljava/util/ArrayList;

.field public bandCombinations:Ljava/util/Set;

.field public chip:Lcom/android/server/wifi/hal/WifiChip;

.field public chipCapabilities:Ljava/util/BitSet;

.field public chipId:I

.field public currentModeId:I

.field public currentModeIdValid:Z

.field public ifaces:[[Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;

.field public radioCombinations:Ljava/util/List;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/HalDeviceManager;)V
    .registers 3

    .line 1079
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, -0x1

    .line 1081
    iput p1, p0, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->chipId:I

    const/4 v0, 0x0

    .line 1083
    iput-boolean v0, p0, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->currentModeIdValid:Z

    .line 1084
    iput p1, p0, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->currentModeId:I

    .line 1087
    invoke-static {}, Lcom/android/server/wifi/HalDeviceManager;->-$$Nest$sfgetCREATE_TYPES_BY_PRIORITY()[I

    move-result-object p1

    array-length p1, p1

    new-array p1, p1, [[Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;

    iput-object p1, p0, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->ifaces:[[Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;

    .line 1088
    new-instance p1, Ljava/util/BitSet;

    invoke-direct {p1}, Ljava/util/BitSet;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->chipCapabilities:Ljava/util/BitSet;

    const/4 p1, 0x0

    .line 1089
    iput-object p1, p0, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->radioCombinations:Ljava/util/List;

    .line 1091
    iput-object p1, p0, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->bandCombinations:Ljava/util/Set;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/HalDeviceManager;Lcom/android/server/wifi/HalDeviceManager-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;-><init>(Lcom/android/server/wifi/HalDeviceManager;)V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 8

    .line 1095
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{chipId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1096
    iget v1, p0, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->chipId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", availableModes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->availableModes:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", currentModeIdValid="

    .line 1097
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->currentModeIdValid:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", currentModeId="

    .line 1098
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->currentModeId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", chipCapabilities="

    .line 1099
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->chipCapabilities:Ljava/util/BitSet;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", radioCombinations="

    .line 1100
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->radioCombinations:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", bandCombinations="

    .line 1101
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->bandCombinations:Ljava/util/Set;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1102
    invoke-static {}, Lcom/android/server/wifi/HalDeviceManager;->-$$Nest$sfgetIFACE_TYPES_BY_PRIORITY()[I

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_4e
    if-ge v3, v2, :cond_73

    aget v4, v1, v3

    .line 1103
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, ", ifaces["

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "].length="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->ifaces:[[Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;

    aget-object v4, v5, v4

    array-length v4, v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_4e

    .line 1105
    :cond_73
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1106
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
