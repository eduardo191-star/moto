.class public final Lcom/mediatek/internal/telephony/MtkNetworkTypeController;
.super Lcom/android/internal/telephony/NetworkTypeController;
.source "MtkNetworkTypeController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/internal/telephony/MtkNetworkTypeController$MtkHandler;
    }
.end annotation


# static fields
.field private static final blacklist EVENT_5G_ICON_INFO_CHANGED:I = 0x64

.field public static final blacklist TAG:Ljava/lang/String; = "MtkNetworkTypeController"


# instance fields
.field private blacklist mDisplayNrAdvanced:I

.field private blacklist mHandler:Landroid/os/Handler;

.field private blacklist mNrAdvancedPhysicalChannelConfigItemCount:I

.field private final blacklist mSaNrAdvancedSpecialBandListSets:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmDisplayNrAdvanced(Lcom/mediatek/internal/telephony/MtkNetworkTypeController;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->mDisplayNrAdvanced:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmDisplayNrAdvanced(Lcom/mediatek/internal/telephony/MtkNetworkTypeController;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->mDisplayNrAdvanced:I

    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/DisplayInfoController;Lcom/android/internal/telephony/flags/FeatureFlags;)V
    .registers 6
    .param p1, "phone"    # Lcom/android/internal/telephony/Phone;
    .param p2, "displayInfoController"    # Lcom/android/internal/telephony/DisplayInfoController;
    .param p3, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 80
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/NetworkTypeController;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/DisplayInfoController;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    .line 74
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->mDisplayNrAdvanced:I

    .line 75
    iput v0, p0, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->mNrAdvancedPhysicalChannelConfigItemCount:I

    .line 76
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->mSaNrAdvancedSpecialBandListSets:Ljava/util/Set;

    .line 81
    new-instance v0, Lcom/mediatek/internal/telephony/MtkNetworkTypeController$MtkHandler;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/mediatek/internal/telephony/MtkNetworkTypeController$MtkHandler;-><init>(Lcom/mediatek/internal/telephony/MtkNetworkTypeController;Lcom/mediatek/internal/telephony/MtkNetworkTypeController$MtkHandler-IA;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->mHandler:Landroid/os/Handler;

    .line 82
    return-void
.end method

.method static synthetic blacklist access$000(Lcom/mediatek/internal/telephony/MtkNetworkTypeController;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/MtkNetworkTypeController;
    .param p1, "x1"    # Ljava/lang/String;

    .line 70
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->loge(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$100(Lcom/mediatek/internal/telephony/MtkNetworkTypeController;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/MtkNetworkTypeController;
    .param p1, "x1"    # Ljava/lang/String;

    .line 70
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->loge(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$200(Lcom/mediatek/internal/telephony/MtkNetworkTypeController;)V
    .registers 1
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/MtkNetworkTypeController;

    .line 70
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->updateOverrideNetworkType()V

    return-void
.end method

.method private blacklist isDataInService()Z
    .registers 4

    .line 169
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->mServiceState:Landroid/telephony/ServiceState;

    const/4 v1, 0x2

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfo(II)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object v0

    .line 171
    .local v0, "nri":Landroid/telephony/NetworkRegistrationInfo;
    if-eqz v0, :cond_11

    invoke-virtual {v0}, Landroid/telephony/NetworkRegistrationInfo;->isInService()Z

    move-result v1

    if-eqz v1, :cond_11

    goto :goto_12

    :cond_11
    const/4 v2, 0x0

    :goto_12
    return v2
.end method

.method private blacklist isSpecialSaNrAdvancedBandsSet(Ljava/util/ArrayList;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)Z"
        }
    .end annotation

    .line 130
    .local p1, "bands":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v0, 0x0

    .line 131
    .local v0, "isSpecial":Z
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_25

    .line 132
    invoke-static {p1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 133
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->mSaNrAdvancedSpecialBandListSets:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_10
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_25

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    .line 134
    .local v2, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_24

    .line 135
    const/4 v0, 0x1

    .line 136
    goto :goto_25

    .line 138
    .end local v2    # "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    :cond_24
    goto :goto_10

    .line 140
    :cond_25
    :goto_25
    return v0
.end method

.method static synthetic blacklist lambda$isNrAdvanced$0(Ljava/util/ArrayList;Landroid/telephony/PhysicalChannelConfig;)V
    .registers 3
    .param p0, "bands"    # Ljava/util/ArrayList;
    .param p1, "config"    # Landroid/telephony/PhysicalChannelConfig;

    .line 118
    invoke-virtual {p1}, Landroid/telephony/PhysicalChannelConfig;->getBand()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 119
    return-void
.end method


# virtual methods
.method protected blacklist getCurrentOverrideNetworkType()I
    .registers 4

    .line 98
    invoke-super {p0}, Lcom/android/internal/telephony/NetworkTypeController;->getCurrentOverrideNetworkType()I

    move-result v0

    .line 99
    .local v0, "displayNetworkType":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[Override]getCurrentOverrideNetworkType: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MtkNetworkTypeController"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->isDataInService()Z

    move-result v1

    if-eqz v1, :cond_28

    iget v1, p0, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->mDisplayNrAdvanced:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_28

    .line 101
    const/4 v0, 0x5

    .line 103
    :cond_28
    return v0
.end method

.method protected blacklist isAdditionalNrAdvancedBand(Ljava/util/Set;)Z
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)Z"
        }
    .end annotation

    .line 145
    .local p1, "bands":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    const/4 v0, 0x0

    .line 146
    .local v0, "result":Z
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->mPhysicalChannelConfigs:Ljava/util/List;

    if-eqz v1, :cond_13

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->mPhysicalChannelConfigs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_e

    goto :goto_13

    .line 163
    :cond_e
    invoke-super {p0, p1}, Lcom/android/internal/telephony/NetworkTypeController;->isAdditionalNrAdvancedBand(Ljava/util/Set;)Z

    move-result v0

    goto :goto_68

    .line 147
    :cond_13
    :goto_13
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->mServiceState:Landroid/telephony/ServiceState;

    const/4 v2, 0x2

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfo(II)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object v1

    .line 150
    .local v1, "nri":Landroid/telephony/NetworkRegistrationInfo;
    if-eqz v1, :cond_67

    invoke-virtual {v1}, Landroid/telephony/NetworkRegistrationInfo;->getCellIdentity()Landroid/telephony/CellIdentity;

    move-result-object v2

    if-eqz v2, :cond_67

    .line 151
    invoke-virtual {v1}, Landroid/telephony/NetworkRegistrationInfo;->getCellIdentity()Landroid/telephony/CellIdentity;

    move-result-object v2

    .line 152
    .local v2, "cellIdentity":Landroid/telephony/CellIdentity;
    invoke-virtual {v2}, Landroid/telephony/CellIdentity;->getType()I

    move-result v3

    const/4 v4, 0x6

    if-ne v3, v4, :cond_67

    .line 153
    move-object v3, v2

    check-cast v3, Landroid/telephony/CellIdentityNr;

    invoke-virtual {v3}, Landroid/telephony/CellIdentityNr;->getBands()[I

    move-result-object v3

    .line 154
    .local v3, "cellBands":[I
    array-length v4, v3

    const/4 v5, 0x0

    :goto_37
    if-ge v5, v4, :cond_67

    aget v6, v3, v5

    .line 155
    .local v6, "band":I
    iget-object v7, p0, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->mAdditionalNrAdvancedBands:Ljava/util/Set;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_64

    .line 156
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "use additional NR band["

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "] as MMWave"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v7}, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->log(Ljava/lang/String;)V

    .line 157
    const/4 v0, 0x1

    .line 154
    .end local v6    # "band":I
    :cond_64
    add-int/lit8 v5, v5, 0x1

    goto :goto_37

    .line 162
    .end local v1    # "nri":Landroid/telephony/NetworkRegistrationInfo;
    .end local v2    # "cellIdentity":Landroid/telephony/CellIdentity;
    .end local v3    # "cellBands":[I
    :cond_67
    nop

    .line 165
    :goto_68
    return v0
.end method

.method protected blacklist isNrAdvanced()Z
    .registers 7

    .line 108
    iget v0, p0, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->mNrAdvancedPhysicalChannelConfigItemCount:I

    if-lez v0, :cond_39

    .line 109
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->mPhysicalChannelConfigs:Ljava/util/List;

    const/4 v1, 0x0

    if-nez v0, :cond_b

    move v0, v1

    goto :goto_11

    .line 110
    :cond_b
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->mPhysicalChannelConfigs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    :goto_11
    nop

    .line 111
    .local v0, "physicalChannelItemCount":I
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->getDataNetworkType()I

    move-result v2

    .line 112
    .local v2, "dataNetworkType":I
    const/16 v3, 0x14

    if-eq v2, v3, :cond_1b

    .line 113
    return v1

    .line 114
    :cond_1b
    iget v3, p0, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->mNrAdvancedPhysicalChannelConfigItemCount:I

    if-eq v0, v3, :cond_39

    .line 115
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 116
    .local v3, "bands":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->mPhysicalChannelConfigs:Ljava/util/List;

    if-eqz v4, :cond_32

    .line 117
    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->mPhysicalChannelConfigs:Ljava/util/List;

    new-instance v5, Lcom/mediatek/internal/telephony/MtkNetworkTypeController$$ExternalSyntheticLambda0;

    invoke-direct {v5, v3}, Lcom/mediatek/internal/telephony/MtkNetworkTypeController$$ExternalSyntheticLambda0;-><init>(Ljava/util/ArrayList;)V

    invoke-interface {v4, v5}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 121
    :cond_32
    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->isSpecialSaNrAdvancedBandsSet(Ljava/util/ArrayList;)Z

    move-result v4

    if-nez v4, :cond_39

    .line 122
    return v1

    .line 126
    .end local v0    # "physicalChannelItemCount":I
    .end local v2    # "dataNetworkType":I
    .end local v3    # "bands":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    :cond_39
    invoke-super {p0}, Lcom/android/internal/telephony/NetworkTypeController;->isNrAdvanced()Z

    move-result v0

    return v0
.end method

.method protected blacklist onParseCarrierConfigs(Landroid/os/PersistableBundle;)V
    .registers 14
    .param p1, "config"    # Landroid/os/PersistableBundle;

    .line 207
    const-string v0, "mtk_nr_advanced_physical_channel_config_items_count_int"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->mNrAdvancedPhysicalChannelConfigItemCount:I

    .line 210
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mNrAdvancedPhysicalChannelConfigItemCount = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->mNrAdvancedPhysicalChannelConfigItemCount:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "MtkNetworkTypeController"

    invoke-static {v2, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 213
    const-string v0, "mtk_sa_nr_advanced_special_bands_combinations_array"

    invoke-virtual {p1, v0}, Landroid/os/PersistableBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 215
    .local v0, "bandArrays":[Ljava/lang/String;
    if-eqz v0, :cond_94

    .line 216
    array-length v3, v0

    move v4, v1

    :goto_2d
    if-ge v4, v3, :cond_94

    aget-object v5, v0, v4

    .line 217
    .local v5, "bandArray":Ljava/lang/String;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Special SA NR Advanced band combination = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 218
    const-string v6, ","

    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 219
    .local v6, "bands":[Ljava/lang/String;
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 220
    .local v7, "bandList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    array-length v8, v6

    move v9, v1

    :goto_54
    if-ge v9, v8, :cond_83

    aget-object v10, v6, v9

    .line 222
    .local v10, "bandString":Ljava/lang/String;
    :try_start_58
    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    .line 223
    .local v11, "bandInt":Ljava/lang/Integer;
    invoke-virtual {v7, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_67
    .catch Ljava/lang/NumberFormatException; {:try_start_58 .. :try_end_67} :catch_6b

    .line 227
    nop

    .line 220
    .end local v10    # "bandString":Ljava/lang/String;
    .end local v11    # "bandInt":Ljava/lang/Integer;
    add-int/lit8 v9, v9, 0x1

    goto :goto_54

    .line 224
    .restart local v10    # "bandString":Ljava/lang/String;
    :catch_6b
    move-exception v8

    .line 225
    .local v8, "e":Ljava/lang/NumberFormatException;
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "NumberFormatException on "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v2, v9}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 226
    nop

    .line 229
    .end local v8    # "e":Ljava/lang/NumberFormatException;
    .end local v10    # "bandString":Ljava/lang/String;
    :cond_83
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-lez v8, :cond_91

    .line 230
    invoke-static {v7}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 231
    iget-object v8, p0, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->mSaNrAdvancedSpecialBandListSets:Ljava/util/Set;

    invoke-interface {v8, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 216
    .end local v5    # "bandArray":Ljava/lang/String;
    .end local v6    # "bands":[Ljava/lang/String;
    .end local v7    # "bandList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    :cond_91
    add-int/lit8 v4, v4, 0x1

    goto :goto_2d

    .line 235
    :cond_94
    return-void
.end method

.method protected blacklist registerForAllEvents()V
    .registers 5

    .line 86
    invoke-super {p0}, Lcom/android/internal/telephony/NetworkTypeController;->registerForAllEvents()V

    .line 87
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v0, v0, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v0, Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->mHandler:Landroid/os/Handler;

    const/16 v2, 0x64

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/mediatek/internal/telephony/MtkRIL;->registerFor5gUWInfo(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 88
    return-void
.end method

.method protected blacklist unRegisterForAllEvents()V
    .registers 3

    .line 92
    invoke-super {p0}, Lcom/android/internal/telephony/NetworkTypeController;->unRegisterForAllEvents()V

    .line 93
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v0, v0, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v0, Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unregisterFor5gUWInfo(Landroid/os/Handler;)V

    .line 94
    return-void
.end method
