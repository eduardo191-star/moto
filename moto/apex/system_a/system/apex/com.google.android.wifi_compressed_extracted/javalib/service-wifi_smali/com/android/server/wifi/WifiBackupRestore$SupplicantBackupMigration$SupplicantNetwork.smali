.class Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;
.super Ljava/lang/Object;
.source "WifiBackupRestore.java"


# instance fields
.field public certUsed:Z

.field public isEap:Z

.field private mParsedAuthAlgLine:Ljava/lang/String;

.field private mParsedHiddenLine:Ljava/lang/String;

.field private mParsedIdStrLine:Ljava/lang/String;

.field private mParsedKeyMgmtLine:Ljava/lang/String;

.field private mParsedPskLine:Ljava/lang/String;

.field private mParsedSSIDLine:Ljava/lang/String;

.field private mParsedWepKeyLines:[Ljava/lang/String;

.field private mParsedWepTxKeyIdxLine:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fgetmParsedKeyMgmtLine(Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;->mParsedKeyMgmtLine:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmParsedSSIDLine(Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;->mParsedSSIDLine:Ljava/lang/String;

    return-object p0
.end method

.method constructor <init>()V
    .registers 2

    .line 547
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    .line 553
    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;->mParsedWepKeyLines:[Ljava/lang/String;

    const/4 v0, 0x0

    .line 556
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;->certUsed:Z

    .line 557
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;->isEap:Z

    return-void
.end method

.method public static readNetworkFromStream(Ljava/io/BufferedReader;)Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;
    .registers 4

    .line 563
    new-instance v0, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;-><init>()V

    .line 566
    :goto_5
    :try_start_5
    invoke-virtual {p0}, Ljava/io/BufferedReader;->ready()Z

    move-result v1

    if-eqz v1, :cond_1e

    .line 567
    invoke-virtual {p0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1e

    .line 568
    const-string v2, "}"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1a

    goto :goto_1e

    .line 571
    :cond_1a
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;->parseLine(Ljava/lang/String;)V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_1d} :catch_1f

    goto :goto_5

    :cond_1e
    :goto_1e
    return-object v0

    :catch_1f
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public createWifiConfiguration()Landroid/net/wifi/WifiConfiguration;
    .registers 12

    .line 629
    iget-object v0, p0, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;->mParsedSSIDLine:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    .line 633
    :cond_6
    new-instance v0, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {v0}, Landroid/net/wifi/WifiConfiguration;-><init>()V

    .line 634
    iget-object v2, p0, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;->mParsedSSIDLine:Ljava/lang/String;

    const/16 v3, 0x3d

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    const/4 v5, 0x1

    add-int/2addr v4, v5

    invoke-virtual {v2, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 636
    iget-object v2, p0, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;->mParsedHiddenLine:Ljava/lang/String;

    const/4 v4, 0x0

    if-eqz v2, :cond_34

    .line 640
    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    add-int/2addr v6, v5

    .line 639
    invoke-virtual {v2, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_31

    move v2, v5

    goto :goto_32

    :cond_31
    move v2, v4

    :goto_32
    iput-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->hiddenSSID:Z

    .line 642
    :cond_34
    iget-object v2, p0, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;->mParsedKeyMgmtLine:Ljava/lang/String;

    const/4 v6, 0x3

    const/4 v7, 0x2

    if-nez v2, :cond_41

    .line 645
    iget-object v2, v0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v2, v5}, Ljava/util/BitSet;->set(I)V

    goto/16 :goto_b0

    .line 649
    :cond_41
    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    add-int/2addr v8, v5

    invoke-virtual {v2, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 650
    const-string v8, "\\s+"

    invoke-virtual {v2, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    move v8, v4

    .line 655
    :goto_51
    array-length v9, v2

    if-ge v8, v9, :cond_b0

    .line 656
    aget-object v9, v2, v8

    .line 657
    const-string v10, "NONE"

    invoke-virtual {v9, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_64

    .line 658
    iget-object v9, v0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v9, v4}, Ljava/util/BitSet;->set(I)V

    goto :goto_ad

    .line 660
    :cond_64
    const-string v10, "WPA-PSK"

    invoke-virtual {v9, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_72

    .line 661
    iget-object v9, v0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v9, v5}, Ljava/util/BitSet;->set(I)V

    goto :goto_ad

    .line 663
    :cond_72
    const-string v10, "WPA-EAP"

    invoke-virtual {v9, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_80

    .line 664
    iget-object v9, v0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v9, v7}, Ljava/util/BitSet;->set(I)V

    goto :goto_ad

    .line 666
    :cond_80
    const-string v10, "IEEE8021X"

    invoke-virtual {v9, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_8e

    .line 667
    iget-object v9, v0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v9, v6}, Ljava/util/BitSet;->set(I)V

    goto :goto_ad

    .line 669
    :cond_8e
    const-string v10, "WAPI-PSK"

    invoke-virtual {v9, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_9e

    .line 670
    iget-object v9, v0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    const/16 v10, 0xd

    invoke-virtual {v9, v10}, Ljava/util/BitSet;->set(I)V

    goto :goto_ad

    .line 672
    :cond_9e
    const-string v10, "WAPI-CERT"

    invoke-virtual {v9, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_ad

    .line 673
    iget-object v9, v0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    const/16 v10, 0xe

    invoke-virtual {v9, v10}, Ljava/util/BitSet;->set(I)V

    :cond_ad
    :goto_ad
    add-int/lit8 v8, v8, 0x1

    goto :goto_51

    .line 678
    :cond_b0
    :goto_b0
    iget-object v2, p0, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;->mParsedAuthAlgLine:Ljava/lang/String;

    if-eqz v2, :cond_d0

    .line 679
    const-string v8, "OPEN"

    invoke-virtual {v2, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_c1

    .line 680
    iget-object v2, v0, Landroid/net/wifi/WifiConfiguration;->allowedAuthAlgorithms:Ljava/util/BitSet;

    invoke-virtual {v2, v4}, Ljava/util/BitSet;->set(I)V

    .line 683
    :cond_c1
    iget-object v2, p0, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;->mParsedAuthAlgLine:Ljava/lang/String;

    const-string v8, "SHARED"

    invoke-virtual {v2, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_d0

    .line 684
    iget-object v2, v0, Landroid/net/wifi/WifiConfiguration;->allowedAuthAlgorithms:Ljava/util/BitSet;

    invoke-virtual {v2, v5}, Ljava/util/BitSet;->set(I)V

    .line 688
    :cond_d0
    iget-object v2, p0, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;->mParsedPskLine:Ljava/lang/String;

    if-eqz v2, :cond_df

    .line 690
    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    add-int/2addr v8, v5

    invoke-virtual {v2, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    .line 692
    :cond_df
    iget-object v2, p0, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;->mParsedWepKeyLines:[Ljava/lang/String;

    aget-object v2, v2, v4

    if-eqz v2, :cond_f2

    .line 693
    iget-object v8, v0, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    .line 694
    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v9

    add-int/2addr v9, v5

    invoke-virtual {v2, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v8, v4

    .line 696
    :cond_f2
    iget-object v2, p0, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;->mParsedWepKeyLines:[Ljava/lang/String;

    aget-object v2, v2, v5

    if-eqz v2, :cond_105

    .line 697
    iget-object v4, v0, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    .line 698
    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    add-int/2addr v8, v5

    invoke-virtual {v2, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v4, v5

    .line 700
    :cond_105
    iget-object v2, p0, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;->mParsedWepKeyLines:[Ljava/lang/String;

    aget-object v2, v2, v7

    if-eqz v2, :cond_118

    .line 701
    iget-object v4, v0, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    .line 702
    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    add-int/2addr v8, v5

    invoke-virtual {v2, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v4, v7

    .line 704
    :cond_118
    iget-object v2, p0, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;->mParsedWepKeyLines:[Ljava/lang/String;

    aget-object v2, v2, v6

    if-eqz v2, :cond_12b

    .line 705
    iget-object v4, v0, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    .line 706
    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    add-int/2addr v7, v5

    invoke-virtual {v2, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v4, v6

    .line 708
    :cond_12b
    iget-object v2, p0, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;->mParsedWepTxKeyIdxLine:Ljava/lang/String;

    if-eqz v2, :cond_142

    .line 711
    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    add-int/2addr v4, v5

    .line 710
    invoke-virtual {v2, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iput v2, v0, Landroid/net/wifi/WifiConfiguration;->wepTxKeyIndex:I

    .line 713
    :cond_142
    iget-object p0, p0, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;->mParsedIdStrLine:Ljava/lang/String;

    if-eqz p0, :cond_1be

    .line 715
    invoke-virtual {p0, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    add-int/2addr v2, v5

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 719
    invoke-static {p0}, Lcom/android/server/wifi/util/NativeUtil;->removeEnclosingQuotes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 718
    invoke-static {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->parseNetworkExtra(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    .line 720
    const-string v2, "WifiBackupRestore"

    if-nez p0, :cond_161

    .line 721
    const-string p0, "Error parsing network extras, ignoring network."

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 724
    :cond_161
    const-string v3, "configKey"

    invoke-interface {p0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-nez v3, :cond_171

    .line 729
    const-string p0, "Configuration key was not passed, ignoring network."

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 732
    :cond_171
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getKey()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_198

    .line 735
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Configuration key does not match. Retrieved: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", Calculated: "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 736
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getKey()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 735
    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 740
    :cond_198
    const-string v3, "creatorUid"

    .line 741
    invoke-interface {p0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    const/16 v3, 0x2710

    if-lt p0, v3, :cond_1be

    .line 744
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v3, "Ignoring network from non-system app: "

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 745
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getKey()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 744
    invoke-static {v2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    :cond_1be
    return-object v0
.end method

.method parseLine(Ljava/lang/String;)V
    .registers 6

    .line 584
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 585
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    goto/16 :goto_104

    .line 589
    :cond_c
    const-string v0, "ssid="

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 590
    iput-object p1, p0, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;->mParsedSSIDLine:Ljava/lang/String;

    return-void

    .line 591
    :cond_17
    const-string v0, "scan_ssid="

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 592
    iput-object p1, p0, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;->mParsedHiddenLine:Ljava/lang/String;

    return-void

    .line 593
    :cond_22
    const-string v0, "key_mgmt="

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_38

    .line 594
    iput-object p1, p0, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;->mParsedKeyMgmtLine:Ljava/lang/String;

    .line 595
    const-string v0, "EAP"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_104

    .line 596
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;->isEap:Z

    return-void

    .line 598
    :cond_38
    const-string v0, "auth_alg="

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_43

    .line 599
    iput-object p1, p0, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;->mParsedAuthAlgLine:Ljava/lang/String;

    return-void

    .line 600
    :cond_43
    const-string v0, "client_cert="

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4e

    .line 601
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;->certUsed:Z

    return-void

    .line 602
    :cond_4e
    const-string v0, "ca_cert="

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_59

    .line 603
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;->certUsed:Z

    return-void

    .line 604
    :cond_59
    const-string v0, "ca_path="

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_64

    .line 605
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;->certUsed:Z

    return-void

    .line 606
    :cond_64
    const-string v0, "eap="

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6f

    .line 607
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;->isEap:Z

    return-void

    .line 608
    :cond_6f
    const-string v0, "psk="

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7a

    .line 609
    iput-object p1, p0, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;->mParsedPskLine:Ljava/lang/String;

    return-void

    .line 610
    :cond_7a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration;->SUPPLICANT_KEY_WEP_KEY0:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_99

    .line 611
    iget-object p0, p0, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;->mParsedWepKeyLines:[Ljava/lang/String;

    const/4 v0, 0x0

    aput-object p1, p0, v0

    return-void

    .line 612
    :cond_99
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration;->SUPPLICANT_KEY_WEP_KEY1:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b5

    .line 613
    iget-object p0, p0, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;->mParsedWepKeyLines:[Ljava/lang/String;

    aput-object p1, p0, v1

    return-void

    .line 614
    :cond_b5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration;->SUPPLICANT_KEY_WEP_KEY2:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d2

    .line 615
    iget-object p0, p0, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;->mParsedWepKeyLines:[Ljava/lang/String;

    const/4 v0, 0x2

    aput-object p1, p0, v0

    return-void

    .line 616
    :cond_d2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration;->SUPPLICANT_KEY_WEP_KEY3:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_ef

    .line 617
    iget-object p0, p0, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;->mParsedWepKeyLines:[Ljava/lang/String;

    const/4 v0, 0x3

    aput-object p1, p0, v0

    return-void

    .line 618
    :cond_ef
    const-string v0, "wep_tx_keyidx="

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_fa

    .line 619
    iput-object p1, p0, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;->mParsedWepTxKeyIdxLine:Ljava/lang/String;

    return-void

    .line 620
    :cond_fa
    const-string v0, "id_str="

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_104

    .line 621
    iput-object p1, p0, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration$SupplicantNetwork;->mParsedIdStrLine:Ljava/lang/String;

    :cond_104
    :goto_104
    return-void
.end method
