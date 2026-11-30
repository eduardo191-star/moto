.class public abstract Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration;
.super Ljava/lang/Object;
.source "WifiBackupRestore.java"


# static fields
.field public static final SUPPLICANT_KEY_WEP_KEY0:Ljava/lang/String;

.field public static final SUPPLICANT_KEY_WEP_KEY1:Ljava/lang/String;

.field public static final SUPPLICANT_KEY_WEP_KEY2:Ljava/lang/String;

.field public static final SUPPLICANT_KEY_WEP_KEY3:Ljava/lang/String;

.field private static final WEP_KEYS_MASK_LINE_MATCH_PATTERN:Ljava/lang/String;

.field private static final WEP_KEYS_MASK_SEARCH_PATTERN:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 488
    sget-object v0, Landroid/net/wifi/WifiConfiguration;->wepKeyVarNames:[Ljava/lang/String;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    sput-object v0, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration;->SUPPLICANT_KEY_WEP_KEY0:Ljava/lang/String;

    .line 489
    sget-object v1, Landroid/net/wifi/WifiConfiguration;->wepKeyVarNames:[Ljava/lang/String;

    const/4 v2, 0x1

    aget-object v1, v1, v2

    sput-object v1, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration;->SUPPLICANT_KEY_WEP_KEY1:Ljava/lang/String;

    .line 490
    sget-object v1, Landroid/net/wifi/WifiConfiguration;->wepKeyVarNames:[Ljava/lang/String;

    const/4 v2, 0x2

    aget-object v1, v1, v2

    sput-object v1, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration;->SUPPLICANT_KEY_WEP_KEY2:Ljava/lang/String;

    .line 491
    sget-object v1, Landroid/net/wifi/WifiConfiguration;->wepKeyVarNames:[Ljava/lang/String;

    const/4 v2, 0x3

    aget-object v1, v1, v2

    sput-object v1, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration;->SUPPLICANT_KEY_WEP_KEY3:Ljava/lang/String;

    .line 505
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ".*"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 506
    const-string v2, "0"

    const-string v3, ""

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ".*=.*"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration;->WEP_KEYS_MASK_LINE_MATCH_PATTERN:Ljava/lang/String;

    .line 507
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "(.*"

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 508
    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".*=)(.*)"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration;->WEP_KEYS_MASK_SEARCH_PATTERN:Ljava/lang/String;

    return-void
.end method

.method public static createLogFromBackupData([B)Ljava/lang/String;
    .registers 8

    .line 525
    const-string v0, "\n"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 527
    :try_start_7
    new-instance v2, Ljava/lang/String;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v3}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, p0, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 528
    invoke-virtual {v2, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v2, p0

    const/4 v3, 0x0

    :goto_18
    if-ge v3, v2, :cond_43

    aget-object v4, p0, v3

    .line 529
    const-string v5, ".*psk.*=.*"

    invoke-virtual {v4, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5
    :try_end_22
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_7 .. :try_end_22} :catch_48

    const-string v6, "$1*"

    if-eqz v5, :cond_2c

    .line 530
    :try_start_26
    const-string v5, "(.*psk.*=)(.*)"

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 532
    :cond_2c
    sget-object v5, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration;->WEP_KEYS_MASK_LINE_MATCH_PATTERN:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3a

    .line 533
    sget-object v5, Lcom/android/server/wifi/WifiBackupRestore$SupplicantBackupMigration;->WEP_KEYS_MASK_SEARCH_PATTERN:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 536
    :cond_3a
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_40
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_26 .. :try_end_40} :catch_48

    add-int/lit8 v3, v3, 0x1

    goto :goto_18

    .line 541
    :cond_43
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 539
    :catch_48
    const-string p0, ""

    return-object p0
.end method
