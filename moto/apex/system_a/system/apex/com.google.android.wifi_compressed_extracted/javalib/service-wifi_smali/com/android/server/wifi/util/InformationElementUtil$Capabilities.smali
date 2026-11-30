.class public Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;
.super Ljava/lang/Object;
.source "InformationElementUtil.java"


# instance fields
.field public groupCipher:Ljava/util/List;

.field public groupManagementCipher:Ljava/util/List;

.field public isESS:Z

.field public isIBSS:Z

.field public isManagementFrameProtectionCapable:Z

.field public isManagementFrameProtectionRequired:Z

.field public isPrivacy:Z

.field public isRSNEOverrideElementPresent:Z

.field public isWPS:Z

.field public keyManagement:Ljava/util/List;

.field private mHasPmfRequiredBitSetToFalseOccurred:Z

.field public pairwiseCipher:Ljava/util/List;

.field public protocol:Ljava/util/List;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1962
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static akmToScanResultKeyManagementScheme(I)I
    .registers 1

    .line 0
    sparse-switch p0, :sswitch_data_38

    const/16 p0, 0x17

    return p0

    :sswitch_6
    const/16 p0, 0x13

    return p0

    :sswitch_9
    const/16 p0, 0x12

    return p0

    :sswitch_c
    const/16 p0, 0x14

    return p0

    :sswitch_f
    const/16 p0, 0x16

    return p0

    :sswitch_12
    const/16 p0, 0x9

    return p0

    :sswitch_15
    const/16 p0, 0x10

    return p0

    :sswitch_18
    const/16 p0, 0xf

    return p0

    :sswitch_1b
    const/16 p0, 0x15

    return p0

    :sswitch_1e
    const/16 p0, 0xa

    return p0

    :sswitch_21
    const/16 p0, 0xb

    return p0

    :sswitch_24
    const/16 p0, 0x8

    return p0

    :sswitch_27
    const/4 p0, 0x5

    return p0

    :sswitch_29
    const/4 p0, 0x6

    return p0

    :sswitch_2b
    const/4 p0, 0x3

    return p0

    :sswitch_2d
    const/4 p0, 0x4

    return p0

    :sswitch_2f
    const/4 p0, 0x1

    return p0

    :sswitch_31
    const/16 p0, 0x11

    return p0

    :sswitch_34
    const/4 p0, 0x2

    return p0

    :sswitch_36
    const/4 p0, 0x7

    return p0

    :sswitch_data_38
    .sparse-switch
        0x19a6f50 -> :sswitch_36
        0x1ac0f00 -> :sswitch_34
        0x1f25000 -> :sswitch_34
        0x29a6f50 -> :sswitch_31
        0x2ac0f00 -> :sswitch_2f
        0x2f25000 -> :sswitch_2f
        0x3ac0f00 -> :sswitch_2d
        0x4ac0f00 -> :sswitch_2b
        0x5ac0f00 -> :sswitch_29
        0x6ac0f00 -> :sswitch_27
        0x8ac0f00 -> :sswitch_24
        0x9ac0f00 -> :sswitch_21
        0xcac0f00 -> :sswitch_1e
        0xdac0f00 -> :sswitch_1b
        0xeac0f00 -> :sswitch_18
        0xfac0f00 -> :sswitch_15
        0x12ac0f00 -> :sswitch_12
        0x13ac0f00 -> :sswitch_f
        0x15ac0f00 -> :sswitch_c
        0x18ac0f00 -> :sswitch_9
        0x19ac0f00 -> :sswitch_6
    .end sparse-switch
.end method

.method private cipherToString(I)Ljava/lang/String;
    .registers 2

    if-eqz p1, :cond_2a

    const/16 p0, 0xa

    if-eq p1, p0, :cond_27

    const/4 p0, 0x2

    if-eq p1, p0, :cond_24

    const/4 p0, 0x3

    if-eq p1, p0, :cond_21

    const/4 p0, 0x4

    if-eq p1, p0, :cond_1e

    const/4 p0, 0x5

    if-eq p1, p0, :cond_1b

    const/4 p0, 0x6

    if-eq p1, p0, :cond_18

    .line 2547
    const-string p0, "?"

    return-object p0

    .line 2539
    :cond_18
    const-string p0, "GCMP-128"

    return-object p0

    .line 2545
    :cond_1b
    const-string p0, "SMS4"

    return-object p0

    .line 2541
    :cond_1e
    const-string p0, "GCMP-256"

    return-object p0

    .line 2535
    :cond_21
    const-string p0, "CCMP-128"

    return-object p0

    .line 2543
    :cond_24
    const-string p0, "TKIP"

    return-object p0

    .line 2537
    :cond_27
    const-string p0, "CCMP-256"

    return-object p0

    .line 2533
    :cond_2a
    const-string p0, "None"

    return-object p0
.end method

.method private generateCapabilitiesStringPerProtocol(I)Ljava/lang/String;
    .registers 8

    .line 2600
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2601
    iget-object v1, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->protocol:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->protocolToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2603
    iget-object v1, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->keyManagement:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const-string v2, "+"

    const-string v3, "-"

    const/4 v4, 0x0

    if-ge p1, v1, :cond_5a

    move v1, v4

    .line 2604
    :goto_28
    iget-object v5, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->keyManagement:Ljava/util/List;

    invoke-interface {v5, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v1, v5, :cond_5a

    if-nez v1, :cond_3a

    move-object v5, v3

    goto :goto_3b

    :cond_3a
    move-object v5, v2

    .line 2605
    :goto_3b
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->keyManagement:Ljava/util/List;

    .line 2606
    invoke-interface {v5, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-direct {p0, v5}, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->keyManagementToString(I)Ljava/lang/String;

    move-result-object v5

    .line 2605
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_28

    .line 2609
    :cond_5a
    iget-object v1, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->pairwiseCipher:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_94

    .line 2610
    :goto_62
    iget-object v1, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->pairwiseCipher:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v4, v1, :cond_94

    if-nez v4, :cond_74

    move-object v1, v3

    goto :goto_75

    :cond_74
    move-object v1, v2

    .line 2611
    :goto_75
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->pairwiseCipher:Ljava/util/List;

    .line 2612
    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->cipherToString(I)Ljava/lang/String;

    move-result-object v1

    .line 2611
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_62

    .line 2615
    :cond_94
    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2616
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private generateWPA2CapabilitiesString(Ljava/lang/String;I)Ljava/lang/String;
    .registers 9

    .line 2626
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2628
    const-string v1, "EAP_SUITE_B_192"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_c1

    const-string v1, "RSN-EAP"

    .line 2629
    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2f

    const-string v1, "RSN-FT/EAP"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2f

    const-string v1, "RSN-PSK"

    .line 2630
    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2f

    const-string v1, "RSN-FT/PSK"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2f

    goto/16 :goto_c1

    .line 2633
    :cond_2f
    const-string v1, "[WPA2"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2634
    iget-object v1, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->keyManagement:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const-string v2, "+"

    const-string v3, "-"

    const/4 v4, 0x0

    if-ge p2, v1, :cond_7d

    move v1, v4

    .line 2635
    :goto_42
    iget-object v5, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->keyManagement:Ljava/util/List;

    invoke-interface {v5, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v1, v5, :cond_7d

    if-nez v1, :cond_54

    move-object v5, v3

    goto :goto_55

    :cond_54
    move-object v5, v2

    .line 2636
    :goto_55
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->keyManagement:Ljava/util/List;

    .line 2637
    invoke-interface {v5, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-direct {p0, v5}, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->keyManagementToString(I)Ljava/lang/String;

    move-result-object v5

    .line 2636
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2639
    const-string v5, "SAE"

    invoke-virtual {p1, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_7a

    goto :goto_7d

    :cond_7a
    add-int/lit8 v1, v1, 0x1

    goto :goto_42

    .line 2644
    :cond_7d
    :goto_7d
    iget-object p1, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->pairwiseCipher:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-ge p2, p1, :cond_b7

    .line 2645
    :goto_85
    iget-object p1, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->pairwiseCipher:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-ge v4, p1, :cond_b7

    if-nez v4, :cond_97

    move-object p1, v3

    goto :goto_98

    :cond_97
    move-object p1, v2

    .line 2646
    :goto_98
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->pairwiseCipher:Ljava/util/List;

    .line 2647
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->cipherToString(I)Ljava/lang/String;

    move-result-object p1

    .line 2646
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_85

    .line 2650
    :cond_b7
    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2651
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2631
    :cond_c1
    :goto_c1
    const-string p0, ""

    return-object p0
.end method

.method private getScanResultAkmSchemeOfUnknownAkmIfConfigured(ILandroid/util/SparseIntArray;)I
    .registers 3

    const/16 p0, 0x17

    if-eqz p2, :cond_8

    .line 2144
    invoke-virtual {p2, p1, p0}, Landroid/util/SparseIntArray;->get(II)I

    move-result p0

    :cond_8
    return p0
.end method

.method private static isOweElement(Landroid/net/wifi/ScanResult$InformationElement;)Z
    .registers 3

    .line 2450
    iget-object p0, p0, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p0

    const/4 v0, 0x0

    .line 2453
    :try_start_d
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0
    :try_end_11
    .catch Ljava/nio/BufferUnderflowException; {:try_start_d .. :try_end_11} :catch_19

    const v1, 0x1c9a6f50

    if-ne p0, v1, :cond_18

    const/4 p0, 0x1

    return p0

    :cond_18
    return v0

    .line 2455
    :catch_19
    const-string p0, "IE_Capabilities"

    const-string v1, "Couldn\'t parse VSA IE, buffer underflow"

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method private static isRsneOverrideElement(Landroid/net/wifi/ScanResult$InformationElement;)Z
    .registers 3

    .line 1966
    iget-object p0, p0, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p0

    const/4 v0, 0x0

    .line 1968
    :try_start_d
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0
    :try_end_11
    .catch Ljava/nio/BufferUnderflowException; {:try_start_d .. :try_end_11} :catch_1f

    const v1, 0x299a6f50

    if-eq p0, v1, :cond_1d

    const v1, 0x2a9a6f50

    if-ne p0, v1, :cond_1c

    goto :goto_1d

    :cond_1c
    return v0

    :cond_1d
    :goto_1d
    const/4 p0, 0x1

    return p0

    .line 1973
    :catch_1f
    const-string p0, "IE_Capabilities"

    const-string v1, "Couldn\'t parse VSA IE, buffer underflow"

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method private static isWpaOneElement(Landroid/net/wifi/ScanResult$InformationElement;)Z
    .registers 3

    .line 2206
    iget-object p0, p0, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p0

    const/4 v0, 0x0

    .line 2210
    :try_start_d
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0
    :try_end_11
    .catch Ljava/nio/BufferUnderflowException; {:try_start_d .. :try_end_11} :catch_19

    const v1, 0x1f25000

    if-ne p0, v1, :cond_18

    const/4 p0, 0x1

    return p0

    :cond_18
    return v0

    .line 2212
    :catch_19
    const-string p0, "IE_Capabilities"

    const-string v1, "Couldn\'t parse VSA IE, buffer underflow"

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method private static isWpsElement(Landroid/net/wifi/ScanResult$InformationElement;)Z
    .registers 3

    .line 2195
    iget-object p0, p0, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p0

    const/4 v0, 0x0

    .line 2198
    :try_start_d
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0
    :try_end_11
    .catch Ljava/nio/BufferUnderflowException; {:try_start_d .. :try_end_11} :catch_19

    const v1, 0x4f25000

    if-ne p0, v1, :cond_18

    const/4 p0, 0x1

    return p0

    :cond_18
    return v0

    .line 2200
    :catch_19
    const-string p0, "IE_Capabilities"

    const-string v1, "Couldn\'t parse VSA IE, buffer underflow"

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method private keyManagementToString(I)Ljava/lang/String;
    .registers 2

    packed-switch p1, :pswitch_data_4c

    .line 2526
    const-string p0, "?"

    return-object p0

    .line 2520
    :pswitch_6
    const-string p0, "FT/PSK-SHA384"

    return-object p0

    .line 2522
    :pswitch_9
    const-string p0, "EAP-FT-SHA384"

    return-object p0

    .line 2524
    :pswitch_c
    const-string p0, "PASN"

    return-object p0

    .line 2504
    :pswitch_f
    const-string p0, "FT/SAE_EXT_KEY"

    return-object p0

    .line 2502
    :pswitch_12
    const-string p0, "SAE_EXT_KEY"

    return-object p0

    .line 2518
    :pswitch_15
    const-string p0, "DPP"

    return-object p0

    .line 2516
    :pswitch_18
    const-string p0, "EAP-FILS-SHA384"

    return-object p0

    .line 2514
    :pswitch_1b
    const-string p0, "EAP-FILS-SHA256"

    return-object p0

    .line 2512
    :pswitch_1e
    const-string p0, "WAPI-CERT"

    return-object p0

    .line 2510
    :pswitch_21
    const-string p0, "WAPI-PSK"

    return-object p0

    .line 2496
    :pswitch_24
    const-string p0, "OWE_TRANSITION"

    return-object p0

    .line 2500
    :pswitch_27
    const-string p0, "FT/SAE"

    return-object p0

    .line 2506
    :pswitch_2a
    const-string p0, "EAP_SUITE_B_192"

    return-object p0

    .line 2494
    :pswitch_2d
    const-string p0, "OWE"

    return-object p0

    .line 2498
    :pswitch_30
    const-string p0, "SAE"

    return-object p0

    .line 2508
    :pswitch_33
    const-string p0, "OSEN"

    return-object p0

    .line 2490
    :pswitch_36
    const-string p0, "EAP/SHA256"

    return-object p0

    .line 2492
    :pswitch_39
    const-string p0, "PSK-SHA256"

    return-object p0

    .line 2486
    :pswitch_3c
    const-string p0, "FT/EAP"

    return-object p0

    .line 2488
    :pswitch_3f
    const-string p0, "FT/PSK"

    return-object p0

    .line 2484
    :pswitch_42
    const-string p0, "EAP/SHA1"

    return-object p0

    .line 2482
    :pswitch_45
    const-string p0, "PSK"

    return-object p0

    .line 2480
    :pswitch_48
    const-string p0, "None"

    return-object p0

    nop

    :pswitch_data_4c
    .packed-switch 0x0
        :pswitch_48
        :pswitch_45
        :pswitch_42
        :pswitch_3f
        :pswitch_3c
        :pswitch_39
        :pswitch_36
        :pswitch_33
        :pswitch_30
        :pswitch_2d
        :pswitch_2a
        :pswitch_27
        :pswitch_24
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
        :pswitch_15
        :pswitch_12
        :pswitch_f
        :pswitch_c
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method

.method private static parseRsnCipher(I)I
    .registers 4

    const/4 v0, 0x0

    sparse-switch p0, :sswitch_data_32

    .line 2188
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unknown RSN cipher suite: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2189
    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 2188
    const-string v1, "IE_Capabilities"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    :sswitch_1c
    const/16 p0, 0x9

    return p0

    :sswitch_1f
    const/16 p0, 0x8

    return p0

    :sswitch_22
    const/4 p0, 0x7

    return p0

    :sswitch_24
    const/16 p0, 0xa

    return p0

    :sswitch_27
    const/4 p0, 0x4

    return p0

    :sswitch_29
    const/4 p0, 0x6

    return p0

    :sswitch_2b
    const/4 p0, 0x1

    return p0

    :sswitch_2d
    const/4 p0, 0x3

    return p0

    :sswitch_2f
    const/4 p0, 0x2

    return p0

    :sswitch_31
    return v0

    :sswitch_data_32
    .sparse-switch
        0xac0f00 -> :sswitch_31
        0x2ac0f00 -> :sswitch_2f
        0x4ac0f00 -> :sswitch_2d
        0x7ac0f00 -> :sswitch_2b
        0x8ac0f00 -> :sswitch_29
        0x9ac0f00 -> :sswitch_27
        0xaac0f00 -> :sswitch_24
        0xbac0f00 -> :sswitch_22
        0xcac0f00 -> :sswitch_1f
        0xdac0f00 -> :sswitch_1c
    .end sparse-switch
.end method

.method private parseRsnElement(Ljava/nio/ByteBuffer;Landroid/util/SparseIntArray;)V
    .registers 13

    const/4 v0, 0x2

    .line 2001
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 1995
    :try_start_5
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_e

    goto/16 :goto_172

    .line 2001
    :cond_e
    iget-object v2, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->protocol:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2004
    iget-object v2, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->groupCipher:Ljava/util/List;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v4

    invoke-static {v4}, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->parseRsnCipher(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2007
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    .line 2008
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    const/4 v5, 0x0

    move v6, v5

    :goto_2f
    if-ge v6, v2, :cond_43

    .line 2011
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v7

    invoke-static {v7}, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->parseRsnCipher(I)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_2f

    .line 2013
    :cond_43
    iget-object v2, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->pairwiseCipher:Ljava/util/List;

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2017
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    .line 2018
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    move v6, v5

    :goto_52
    const/4 v7, 0x4

    const/16 v8, 0x10

    if-ge v6, v2, :cond_123

    .line 2021
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v9

    sparse-switch v9, :sswitch_data_18e

    .line 2082
    invoke-direct {p0, v9, p2}, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->getScanResultAkmSchemeOfUnknownAkmIfConfigured(ILandroid/util/SparseIntArray;)I

    move-result v7

    .line 2084
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_11f

    :sswitch_6b
    const/16 v7, 0x13

    .line 2051
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_11f

    :sswitch_76
    const/16 v7, 0x12

    .line 2048
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_11f

    :sswitch_81
    const/16 v7, 0x14

    .line 2078
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_11f

    :sswitch_8c
    const/16 v7, 0x16

    .line 2072
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_11f

    :sswitch_97
    const/16 v7, 0x9

    .line 2054
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_11f

    .line 2066
    :sswitch_a2
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_11f

    :sswitch_ab
    const/16 v7, 0xf

    .line 2063
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_11f

    :sswitch_b6
    const/16 v7, 0x15

    .line 2075
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_11f

    :sswitch_c0
    const/16 v7, 0xa

    .line 2057
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_11f

    :sswitch_ca
    const/16 v7, 0xb

    .line 2045
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_11f

    :sswitch_d4
    const/16 v7, 0x8

    .line 2042
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_11f

    :sswitch_de
    const/4 v7, 0x5

    .line 2039
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_11f

    :sswitch_e7
    const/4 v7, 0x6

    .line 2036
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_11f

    :sswitch_f0
    const/4 v7, 0x3

    .line 2033
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_11f

    .line 2030
    :sswitch_f9
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_11f

    .line 2027
    :sswitch_101
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_11f

    :sswitch_109
    const/16 v7, 0x11

    .line 2069
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_11f

    .line 2024
    :sswitch_113
    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_11f

    :sswitch_117
    const/4 v7, 0x7

    .line 2060
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_11f
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_52

    .line 2090
    :cond_123
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_12c

    .line 2091
    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2093
    :cond_12c
    iget-object p2, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->keyManagement:Ljava/util/List;

    invoke-interface {p2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2097
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p2

    if-ge p2, v0, :cond_138

    goto :goto_172

    .line 2098
    :cond_138
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p2

    and-int/lit8 v1, p2, 0x40

    if-nez v1, :cond_145

    .line 2104
    iput-boolean v3, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->mHasPmfRequiredBitSetToFalseOccurred:Z

    .line 2105
    iput-boolean v5, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->isManagementFrameProtectionRequired:Z

    goto :goto_14b

    .line 2106
    :cond_145
    iget-boolean v1, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->mHasPmfRequiredBitSetToFalseOccurred:Z

    if-nez v1, :cond_14b

    .line 2107
    iput-boolean v3, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->isManagementFrameProtectionRequired:Z

    .line 2109
    :cond_14b
    :goto_14b
    iget-boolean v1, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->isManagementFrameProtectionCapable:Z

    and-int/lit16 p2, p2, 0x80

    if-eqz p2, :cond_152

    goto :goto_153

    :cond_152
    move v3, v5

    :goto_153
    or-int p2, v1, v3

    iput-boolean p2, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->isManagementFrameProtectionCapable:Z

    .line 2112
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p2

    if-ge p2, v0, :cond_15e

    goto :goto_172

    .line 2114
    :cond_15e
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p2

    :goto_162
    if-ge v5, p2, :cond_16c

    .line 2117
    new-array v0, v8, [B

    .line 2118
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    add-int/lit8 v5, v5, 0x1

    goto :goto_162

    .line 2122
    :cond_16c
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p2

    if-ge p2, v7, :cond_173

    :goto_172
    return-void

    .line 2123
    :cond_173
    iget-object p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->groupManagementCipher:Ljava/util/List;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p1

    invoke-static {p1}, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->parseRsnCipher(I)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_184
    .catch Ljava/nio/BufferUnderflowException; {:try_start_5 .. :try_end_184} :catch_185

    return-void

    .line 2125
    :catch_185
    const-string p0, "IE_Capabilities"

    const-string p1, "Couldn\'t parse RSNE, buffer underflow"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    nop

    :sswitch_data_18e
    .sparse-switch
        0x19a6f50 -> :sswitch_117
        0x1ac0f00 -> :sswitch_113
        0x29a6f50 -> :sswitch_109
        0x2ac0f00 -> :sswitch_101
        0x3ac0f00 -> :sswitch_f9
        0x4ac0f00 -> :sswitch_f0
        0x5ac0f00 -> :sswitch_e7
        0x6ac0f00 -> :sswitch_de
        0x8ac0f00 -> :sswitch_d4
        0x9ac0f00 -> :sswitch_ca
        0xcac0f00 -> :sswitch_c0
        0xdac0f00 -> :sswitch_b6
        0xeac0f00 -> :sswitch_ab
        0xfac0f00 -> :sswitch_a2
        0x12ac0f00 -> :sswitch_97
        0x13ac0f00 -> :sswitch_8c
        0x15ac0f00 -> :sswitch_81
        0x18ac0f00 -> :sswitch_76
        0x19ac0f00 -> :sswitch_6b
    .end sparse-switch
.end method

.method private static parseWpaCipher(I)I
    .registers 4

    const v0, 0xf25000

    const/4 v1, 0x0

    if-eq p0, v0, :cond_2c

    const v0, 0x2f25000

    if-eq p0, v0, :cond_2a

    const v0, 0x4f25000

    if-eq p0, v0, :cond_28

    .line 2159
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Unknown WPA cipher suite: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2160
    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 2159
    const-string v0, "IE_Capabilities"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_28
    const/4 p0, 0x3

    return p0

    :cond_2a
    const/4 p0, 0x2

    return p0

    :cond_2c
    return v1
.end method

.method private parseWpaOneElement(Landroid/net/wifi/ScanResult$InformationElement;Landroid/util/SparseIntArray;)V
    .registers 10

    const/4 v0, 0x2

    .line 2270
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    .line 2246
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 2232
    iget-object p1, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    sget-object v3, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 2237
    :try_start_16
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    .line 2240
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v3

    if-eq v3, v1, :cond_20

    return-void

    .line 2246
    :cond_20
    iget-object v1, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->protocol:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2249
    iget-object v1, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->groupCipher:Ljava/util/List;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v3

    invoke-static {v3}, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->parseWpaCipher(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2252
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    .line 2253
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const/4 v4, 0x0

    move v5, v4

    :goto_41
    if-ge v5, v1, :cond_55

    .line 2256
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v6

    invoke-static {v6}, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->parseWpaCipher(I)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_41

    .line 2258
    :cond_55
    iget-object v1, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->pairwiseCipher:Ljava/util/List;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2262
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    .line 2263
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    :goto_63
    if-ge v4, v1, :cond_89

    .line 2267
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v5

    const v6, 0x1f25000

    if-eq v5, v6, :cond_83

    const v6, 0x2f25000

    if-eq v5, v6, :cond_7f

    .line 2277
    invoke-direct {p0, v5, p2}, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->getScanResultAkmSchemeOfUnknownAkmIfConfigured(ILandroid/util/SparseIntArray;)I

    move-result v5

    .line 2279
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_86

    .line 2273
    :cond_7f
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_86

    .line 2270
    :cond_83
    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_86
    add-int/lit8 v4, v4, 0x1

    goto :goto_63

    .line 2284
    :cond_89
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_92

    .line 2285
    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2287
    :cond_92
    iget-object p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->keyManagement:Ljava/util/List;

    invoke-interface {p0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_97
    .catch Ljava/nio/BufferUnderflowException; {:try_start_16 .. :try_end_97} :catch_98

    return-void

    .line 2289
    :catch_98
    const-string p0, "IE_Capabilities"

    const-string p1, "Couldn\'t parse type 1 WPA, buffer underflow"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private protocolToString(I)Ljava/lang/String;
    .registers 2

    if-eqz p1, :cond_1d

    const/4 p0, 0x1

    if-eq p1, p0, :cond_1a

    const/4 p0, 0x2

    if-eq p1, p0, :cond_17

    const/4 p0, 0x3

    if-eq p1, p0, :cond_14

    const/4 p0, 0x4

    if-eq p1, p0, :cond_11

    .line 2473
    const-string p0, "?"

    return-object p0

    .line 2471
    :cond_11
    const-string p0, "WAPI"

    return-object p0

    .line 2469
    :cond_14
    const-string p0, "OSEN"

    return-object p0

    .line 2467
    :cond_17
    const-string p0, "RSN"

    return-object p0

    .line 2465
    :cond_1a
    const-string p0, "WPA"

    return-object p0

    .line 2463
    :cond_1d
    const-string p0, "None"

    return-object p0
.end method


# virtual methods
.method public from([Landroid/net/wifi/ScanResult$InformationElement;IZZILandroid/util/SparseIntArray;)V
    .registers 14

    const/4 v0, 0x3

    .line 2389
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 2315
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->protocol:Ljava/util/List;

    .line 2316
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->keyManagement:Ljava/util/List;

    .line 2317
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->groupCipher:Ljava/util/List;

    .line 2318
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->pairwiseCipher:Ljava/util/List;

    .line 2319
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->groupManagementCipher:Ljava/util/List;

    if-nez p1, :cond_2c

    goto/16 :goto_115

    :cond_2c
    and-int/lit8 v2, p2, 0x10

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_34

    move v2, v4

    goto :goto_35

    :cond_34
    move v2, v3

    .line 2324
    :goto_35
    iput-boolean v2, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->isPrivacy:Z

    .line 2325
    invoke-static {p5}, Landroid/net/wifi/ScanResult;->is60GHz(I)Z

    move-result p5

    const/4 v2, 0x2

    if-eqz p5, :cond_4b

    and-int/lit8 p5, p2, 0x3

    if-ne p5, v0, :cond_45

    .line 2329
    iput-boolean v4, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->isESS:Z

    goto :goto_5c

    :cond_45
    and-int/2addr p2, v4

    if-eqz p2, :cond_5c

    .line 2331
    iput-boolean v4, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->isIBSS:Z

    goto :goto_5c

    :cond_4b
    and-int/lit8 p5, p2, 0x1

    if-eqz p5, :cond_51

    move p5, v4

    goto :goto_52

    :cond_51
    move p5, v3

    .line 2334
    :goto_52
    iput-boolean p5, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->isESS:Z

    and-int/2addr p2, v2

    if-eqz p2, :cond_59

    move p2, v4

    goto :goto_5a

    :cond_59
    move p2, v3

    .line 2335
    :goto_5a
    iput-boolean p2, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->isIBSS:Z

    .line 2337
    :cond_5c
    :goto_5c
    array-length p2, p1

    :goto_5d
    if-ge v3, p2, :cond_115

    aget-object p5, p1, v3

    .line 2338
    iget v0, p5, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    iget v5, p5, Landroid/net/wifi/ScanResult$InformationElement;->idExt:I

    iget-object v6, p5, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    .line 2339
    invoke-static {v0, v5, v6}, Landroid/net/wifi/nl80211/WifiNl80211Manager;->parseOemSecurityTypeElement(II[B)Landroid/net/wifi/nl80211/WifiNl80211Manager$OemSecurityType;

    move-result-object v0

    if-eqz v0, :cond_93

    .line 2341
    iget v5, v0, Landroid/net/wifi/nl80211/WifiNl80211Manager$OemSecurityType;->protocol:I

    if-eqz v5, :cond_93

    .line 2343
    iget-object v6, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->protocol:Ljava/util/List;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2344
    iget-object v5, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->keyManagement:Ljava/util/List;

    iget-object v6, v0, Landroid/net/wifi/nl80211/WifiNl80211Manager$OemSecurityType;->keyManagement:Ljava/util/List;

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2345
    iget-object v5, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->pairwiseCipher:Ljava/util/List;

    iget-object v6, v0, Landroid/net/wifi/nl80211/WifiNl80211Manager$OemSecurityType;->pairwiseCipher:Ljava/util/List;

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2346
    iget-object v5, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->groupCipher:Ljava/util/List;

    iget v0, v0, Landroid/net/wifi/nl80211/WifiNl80211Manager$OemSecurityType;->groupCipher:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2349
    :cond_93
    iget v0, p5, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    const/16 v5, 0x30

    if-ne v0, v5, :cond_a8

    .line 2350
    iget-object v0, p5, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v5, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v5}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-direct {p0, v0, p6}, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->parseRsnElement(Ljava/nio/ByteBuffer;Landroid/util/SparseIntArray;)V

    .line 2354
    :cond_a8
    iget v0, p5, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    const/16 v5, 0xdd

    if-ne v0, v5, :cond_111

    if-eqz p4, :cond_ca

    .line 2355
    invoke-static {p5}, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->isRsneOverrideElement(Landroid/net/wifi/ScanResult$InformationElement;)Z

    move-result v0

    if-eqz v0, :cond_ca

    .line 2356
    iget-object v0, p5, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v5, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v5}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 2362
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    .line 2363
    invoke-direct {p0, v0, p6}, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->parseRsnElement(Ljava/nio/ByteBuffer;Landroid/util/SparseIntArray;)V

    .line 2364
    iput-boolean v4, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->isRSNEOverrideElementPresent:Z

    .line 2366
    :cond_ca
    invoke-static {p5}, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->isWpaOneElement(Landroid/net/wifi/ScanResult$InformationElement;)Z

    move-result v0

    if-eqz v0, :cond_d3

    .line 2367
    invoke-direct {p0, p5, p6}, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->parseWpaOneElement(Landroid/net/wifi/ScanResult$InformationElement;Landroid/util/SparseIntArray;)V

    .line 2369
    :cond_d3
    invoke-static {p5}, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->isWpsElement(Landroid/net/wifi/ScanResult$InformationElement;)Z

    move-result v0

    if-eqz v0, :cond_db

    .line 2371
    iput-boolean v4, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->isWPS:Z

    :cond_db
    if-eqz p3, :cond_111

    .line 2373
    invoke-static {p5}, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->isOweElement(Landroid/net/wifi/ScanResult$InformationElement;)Z

    move-result p5

    if-eqz p5, :cond_111

    .line 2388
    iget-object p5, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->protocol:Ljava/util/List;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2389
    iget-object p5, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->groupCipher:Ljava/util/List;

    invoke-interface {p5, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2390
    new-instance p5, Ljava/util/ArrayList;

    invoke-direct {p5}, Ljava/util/ArrayList;-><init>()V

    .line 2391
    invoke-virtual {p5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2392
    iget-object v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->pairwiseCipher:Ljava/util/List;

    invoke-interface {v0, p5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2393
    new-instance p5, Ljava/util/ArrayList;

    invoke-direct {p5}, Ljava/util/ArrayList;-><init>()V

    const/16 v0, 0xc

    .line 2394
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2395
    iget-object v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->keyManagement:Ljava/util/List;

    invoke-interface {v0, p5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_111
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_5d

    :cond_115
    :goto_115
    return-void
.end method

.method public generateCapabilitiesString()Ljava/lang/String;
    .registers 5

    .line 2557
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2559
    iget-object v1, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->protocol:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_16

    iget-boolean v1, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->isPrivacy:Z

    if-eqz v1, :cond_16

    .line 2562
    const-string v1, "[WEP]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_16
    const/4 v1, 0x0

    .line 2564
    :goto_17
    iget-object v2, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->protocol:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_30

    .line 2565
    invoke-direct {p0, v1}, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->generateCapabilitiesStringPerProtocol(I)Ljava/lang/String;

    move-result-object v2

    .line 2568
    invoke-direct {p0, v2, v1}, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->generateWPA2CapabilitiesString(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    .line 2569
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2570
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_17

    .line 2572
    :cond_30
    iget-boolean v1, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->isESS:Z

    if-eqz v1, :cond_39

    .line 2573
    const-string v1, "[ESS]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2575
    :cond_39
    iget-boolean v1, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->isIBSS:Z

    if-eqz v1, :cond_42

    .line 2576
    const-string v1, "[IBSS]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2578
    :cond_42
    iget-boolean v1, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->isWPS:Z

    if-eqz v1, :cond_4b

    .line 2579
    const-string v1, "[WPS]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2581
    :cond_4b
    iget-boolean v1, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->isManagementFrameProtectionRequired:Z

    if-eqz v1, :cond_54

    .line 2582
    const-string v1, "[MFPR]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2584
    :cond_54
    iget-boolean v1, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->isManagementFrameProtectionCapable:Z

    if-eqz v1, :cond_5d

    .line 2585
    const-string v1, "[MFPC]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2587
    :cond_5d
    iget-boolean p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->isRSNEOverrideElementPresent:Z

    if-eqz p0, :cond_66

    .line 2588
    const-string p0, "[RSNO]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2591
    :cond_66
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
