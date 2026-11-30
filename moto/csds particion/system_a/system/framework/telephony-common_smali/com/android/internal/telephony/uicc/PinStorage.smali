.class public Lcom/android/internal/telephony/uicc/PinStorage;
.super Landroid/os/Handler;
.source "PinStorage.java"


# instance fields
.field private final blacklist mBootCount:I

.field private final blacklist mBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private final blacklist mContext:Landroid/content/Context;

.field private blacklist mIsDeviceLocked:Z

.field private blacklist mIsDeviceSecure:Z

.field private final blacklist mKeyStore:Ljava/security/KeyStore;

.field private blacklist mLastCommitResult:Z

.field private blacklist mLongTermSecretKey:Ljavax/crypto/SecretKey;

.field private final blacklist mRamStorage:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "[B>;"
        }
    .end annotation
.end field

.field private blacklist mShortTermSecretKey:Ljavax/crypto/SecretKey;

.field public blacklist mShortTermSecretKeyDurationMinutes:I
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field


# direct methods
.method public static synthetic blacklist $r8$lambda$uBfmLTkhH1NJWPPTJUyLNDh4i5g(Lcom/android/internal/telephony/uicc/PinStorage;IIII)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/uicc/PinStorage;->lambda$new$0(IIII)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mvalidateSlotId(Lcom/android/internal/telephony/uicc/PinStorage;I)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/uicc/PinStorage;->validateSlotId(I)Z

    move-result p0

    return p0
.end method

.method public constructor blacklist <init>(Landroid/content/Context;)V
    .registers 7

    .line 178
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    const/4 v0, 0x1

    .line 150
    iput-boolean v0, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mLastCommitResult:Z

    .line 160
    new-instance v1, Lcom/android/internal/telephony/uicc/PinStorage$1;

    invoke-direct {v1, p0}, Lcom/android/internal/telephony/uicc/PinStorage$1;-><init>(Lcom/android/internal/telephony/uicc/PinStorage;)V

    iput-object v1, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 179
    iput-object p1, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mContext:Landroid/content/Context;

    .line 180
    invoke-direct {p0}, Lcom/android/internal/telephony/uicc/PinStorage;->getBootCount()I

    move-result v2

    iput v2, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mBootCount:I

    .line 181
    invoke-static {}, Lcom/android/internal/telephony/uicc/PinStorage;->initializeKeyStore()Ljava/security/KeyStore;

    move-result-object v2

    iput-object v2, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mKeyStore:Ljava/security/KeyStore;

    const/16 v2, 0xf

    .line 182
    iput v2, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mShortTermSecretKeyDurationMinutes:I

    .line 184
    invoke-direct {p0}, Lcom/android/internal/telephony/uicc/PinStorage;->isDeviceSecure()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mIsDeviceSecure:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_2d

    .line 185
    invoke-direct {p0}, Lcom/android/internal/telephony/uicc/PinStorage;->isDeviceLocked()Z

    move-result v2

    goto :goto_2e

    :cond_2d
    move v2, v3

    :goto_2e
    iput-boolean v2, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mIsDeviceLocked:Z

    .line 188
    new-instance v2, Landroid/content/IntentFilter;

    invoke-direct {v2}, Landroid/content/IntentFilter;-><init>()V

    .line 189
    const-string v4, "android.telephony.action.SIM_CARD_STATE_CHANGED"

    invoke-virtual {v2, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 190
    const-string v4, "android.telephony.action.SIM_APPLICATION_STATE_CHANGED"

    invoke-virtual {v2, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 191
    const-string v4, "android.intent.action.USER_UNLOCKED"

    invoke-virtual {v2, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 192
    invoke-virtual {p1, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 194
    const-class v1, Landroid/telephony/CarrierConfigManager;

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/telephony/CarrierConfigManager;

    if-eqz p1, :cond_5e

    .line 197
    new-instance v1, Lcom/android/internal/telephony/uicc/PinStorage$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/internal/telephony/uicc/PinStorage$$ExternalSyntheticLambda0;-><init>(Lcom/android/internal/telephony/uicc/PinStorage;)V

    new-instance v2, Lcom/android/internal/telephony/uicc/PinStorage$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/android/internal/telephony/uicc/PinStorage$$ExternalSyntheticLambda1;-><init>(Lcom/android/internal/telephony/uicc/PinStorage;)V

    invoke-virtual {p1, v1, v2}, Landroid/telephony/CarrierConfigManager;->registerCarrierConfigChangeListener(Ljava/util/concurrent/Executor;Landroid/telephony/CarrierConfigManager$CarrierConfigChangeListener;)V

    .line 206
    :cond_5e
    iget-boolean p1, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mIsDeviceSecure:Z

    if-eqz p1, :cond_6a

    iget-boolean p1, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mIsDeviceLocked:Z

    if-eqz p1, :cond_67

    goto :goto_6a

    .line 207
    :cond_67
    const-string p1, "PinStorage_longTerm_ua_key"

    goto :goto_6c

    :cond_6a
    :goto_6a
    const-string p1, "PinStorage_longTerm_always_key"

    .line 208
    :goto_6c
    invoke-direct {p0, p1, v0}, Lcom/android/internal/telephony/uicc/PinStorage;->initializeSecretKey(Ljava/lang/String;Z)Ljavax/crypto/SecretKey;

    move-result-object p1

    iput-object p1, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mLongTermSecretKey:Ljavax/crypto/SecretKey;

    .line 212
    iget-boolean p1, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mIsDeviceSecure:Z

    if-eqz p1, :cond_8a

    iget-boolean p1, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mIsDeviceLocked:Z

    if-nez p1, :cond_7b

    goto :goto_8a

    .line 216
    :cond_7b
    const-string p1, "Device is locked - Postponing initialization"

    new-array v0, v3, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/android/internal/telephony/uicc/PinStorage;->logd(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 217
    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mRamStorage:Landroid/util/SparseArray;

    goto :goto_90

    :cond_8a
    :goto_8a
    const/4 p1, 0x0

    .line 213
    iput-object p1, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mRamStorage:Landroid/util/SparseArray;

    .line 214
    invoke-direct {p0}, Lcom/android/internal/telephony/uicc/PinStorage;->onDeviceReady()V

    :goto_90
    return-void
.end method

.method private blacklist cleanRamStorage()V
    .registers 3

    .line 852
    invoke-direct {p0}, Lcom/android/internal/telephony/uicc/PinStorage;->getSlotCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_5
    if-ge v1, v0, :cond_d

    .line 854
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/uicc/PinStorage;->cleanRamStorage(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_d
    return-void
.end method

.method private blacklist cleanRamStorage(I)V
    .registers 4

    .line 860
    iget-object v0, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mRamStorage:Landroid/util/SparseArray;

    if-eqz v0, :cond_15

    .line 861
    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-eqz v0, :cond_10

    const/4 v1, 0x0

    .line 863
    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([BB)V

    .line 865
    :cond_10
    iget-object p0, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mRamStorage:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->delete(I)V

    :cond_15
    return-void
.end method

.method private blacklist createSecretKey(Ljava/lang/String;Ljava/util/Date;Z)Ljavax/crypto/SecretKey;
    .registers 6
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 1106
    :try_start_0
    const-string p0, "AES"

    const-string v0, "AndroidKeyStore"

    .line 1107
    invoke-static {p0, v0}, Ljavax/crypto/KeyGenerator;->getInstance(Ljava/lang/String;Ljava/lang/String;)Ljavax/crypto/KeyGenerator;

    move-result-object p0

    .line 1108
    new-instance v0, Landroid/security/keystore/KeyGenParameterSpec$Builder;

    const/4 v1, 0x3

    invoke-direct {v0, p1, v1}, Landroid/security/keystore/KeyGenParameterSpec$Builder;-><init>(Ljava/lang/String;I)V

    const-string p1, "GCM"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    .line 1110
    invoke-virtual {v0, p1}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setBlockModes([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object p1

    const-string v0, "NoPadding"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 1111
    invoke-virtual {p1, v0}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setEncryptionPaddings([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object p1

    if-eqz p2, :cond_2b

    .line 1114
    invoke-virtual {p1, p2}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setKeyValidityEnd(Ljava/util/Date;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object p1

    goto :goto_2b

    :catch_29
    move-exception p0

    goto :goto_45

    :cond_2b
    :goto_2b
    if-eqz p3, :cond_39

    const/4 p2, 0x1

    .line 1118
    invoke-virtual {p1, p2}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setUserAuthenticationRequired(Z)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object p1

    const p3, 0x7fffffff

    .line 1119
    invoke-virtual {p1, p3, p2}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setUserAuthenticationParameters(II)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object p1

    .line 1121
    :cond_39
    invoke-virtual {p1}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->build()Landroid/security/keystore/KeyGenParameterSpec;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljavax/crypto/KeyGenerator;->init(Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 1122
    invoke-virtual {p0}, Ljavax/crypto/KeyGenerator;->generateKey()Ljavax/crypto/SecretKey;

    move-result-object p0
    :try_end_44
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_44} :catch_29

    return-object p0

    .line 1124
    :goto_45
    const-string p1, "Create key exception"

    invoke-static {p1, p0}, Lcom/android/internal/telephony/uicc/PinStorage;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private blacklist decrypt(Ljavax/crypto/SecretKey;[B)[B
    .registers 7

    const/4 p0, 0x0

    if-nez p1, :cond_d

    .line 1181
    const-string p1, "Decrypt: Secret key is null"

    new-array p2, p0, [Ljava/lang/Object;

    invoke-static {p1, p2}, Lcom/android/internal/telephony/uicc/PinStorage;->loge(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1182
    new-array p0, p0, [B

    return-object p0

    .line 1186
    :cond_d
    :try_start_d
    invoke-static {p2}, Lcom/android/internal/telephony/nano/StoredPinProto$EncryptedPin;->parseFrom([B)Lcom/android/internal/telephony/nano/StoredPinProto$EncryptedPin;

    move-result-object p2

    .line 1187
    iget-object v0, p2, Lcom/android/internal/telephony/nano/StoredPinProto$EncryptedPin;->encryptedStoredPin:[B

    invoke-static {v0}, Lcom/android/internal/util/ArrayUtils;->isEmpty([B)Z

    move-result v0

    if-nez v0, :cond_4b

    iget-object v0, p2, Lcom/android/internal/telephony/nano/StoredPinProto$EncryptedPin;->iv:[B

    .line 1188
    invoke-static {v0}, Lcom/android/internal/util/ArrayUtils;->isEmpty([B)Z

    move-result v0

    if-nez v0, :cond_4b

    .line 1189
    const-string v0, "AES/GCM/NoPadding"

    invoke-static {v0}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v0

    .line 1190
    new-instance v1, Ljavax/crypto/spec/GCMParameterSpec;

    iget-object v2, p2, Lcom/android/internal/telephony/nano/StoredPinProto$EncryptedPin;->iv:[B

    const/16 v3, 0x80

    invoke-direct {v1, v3, v2}, Ljavax/crypto/spec/GCMParameterSpec;-><init>(I[B)V

    const/4 v2, 0x2

    .line 1192
    invoke-virtual {v0, v2, p1, v1}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 1193
    iget-object p1, p2, Lcom/android/internal/telephony/nano/StoredPinProto$EncryptedPin;->encryptedStoredPin:[B

    invoke-virtual {v0, p1}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p0
    :try_end_3a
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_3a} :catch_3b

    return-object p0

    :catch_3b
    move-exception p1

    .line 1196
    const-string p2, "Decrypt exception"

    invoke-static {p2, p1}, Lcom/android/internal/telephony/uicc/PinStorage;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p1, 0x1

    .line 1197
    const-string p2, ""

    const/16 v0, 0x150

    const/16 v1, 0x8

    invoke-static {v0, v1, p1, p2}, Lcom/android/internal/telephony/TelephonyStatsLog;->write(IIILjava/lang/String;)V

    .line 1200
    :cond_4b
    new-array p0, p0, [B

    return-object p0
.end method

.method private blacklist decryptStoredPin([BLjavax/crypto/SecretKey;)Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;
    .registers 4
    .param p2    # Ljavax/crypto/SecretKey;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    if-nez p2, :cond_d

    const/4 p0, 0x1

    .line 729
    const-string p1, ""

    const/16 p2, 0x150

    const/16 v0, 0xa

    invoke-static {p2, v0, p0, p1}, Lcom/android/internal/telephony/TelephonyStatsLog;->write(IIILjava/lang/String;)V

    goto :goto_1f

    .line 734
    :cond_d
    :try_start_d
    invoke-direct {p0, p2, p1}, Lcom/android/internal/telephony/uicc/PinStorage;->decrypt(Ljavax/crypto/SecretKey;[B)[B

    move-result-object p0

    .line 735
    array-length p1, p0

    if-lez p1, :cond_1f

    .line 736
    invoke-static {p0}, Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;->parseFrom([B)Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;

    move-result-object p0
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_18} :catch_19

    return-object p0

    :catch_19
    move-exception p0

    .line 739
    const-string p1, "cannot decrypt/parse PIN information"

    invoke-static {p1, p0}, Lcom/android/internal/telephony/uicc/PinStorage;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1f
    :goto_1f
    const/4 p0, 0x0

    return-object p0
.end method

.method private blacklist deleteSecretKey(Ljava/lang/String;)V
    .registers 4

    .line 1144
    iget-object v0, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mKeyStore:Ljava/security/KeyStore;

    if-eqz v0, :cond_1b

    .line 1145
    const-string v0, "Delete key: %s"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/internal/telephony/uicc/PinStorage;->logd(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1147
    :try_start_d
    iget-object p0, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mKeyStore:Ljava/security/KeyStore;

    invoke-virtual {p0, p1}, Ljava/security/KeyStore;->deleteEntry(Ljava/lang/String;)V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_12} :catch_13

    goto :goto_1b

    :catch_13
    const/4 p0, 0x0

    .line 1150
    new-array p0, p0, [Ljava/lang/Object;

    const-string p1, "Delete key exception"

    invoke-static {p1, p0}, Lcom/android/internal/telephony/uicc/PinStorage;->loge(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1b
    :goto_1b
    return-void
.end method

.method private blacklist encrypt(Ljavax/crypto/SecretKey;[B)[B
    .registers 6

    const/4 p0, 0x0

    if-nez p1, :cond_d

    .line 1158
    const-string p1, "Encrypt: Secret key is null"

    new-array p2, p0, [Ljava/lang/Object;

    invoke-static {p1, p2}, Lcom/android/internal/telephony/uicc/PinStorage;->loge(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1159
    new-array p0, p0, [B

    return-object p0

    :cond_d
    const/4 v0, 0x1

    .line 1163
    :try_start_e
    const-string v1, "AES/GCM/NoPadding"

    invoke-static {v1}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v1

    .line 1164
    invoke-virtual {v1, v0, p1}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    .line 1166
    new-instance p1, Lcom/android/internal/telephony/nano/StoredPinProto$EncryptedPin;

    invoke-direct {p1}, Lcom/android/internal/telephony/nano/StoredPinProto$EncryptedPin;-><init>()V

    .line 1167
    invoke-virtual {v1}, Ljavax/crypto/Cipher;->getIV()[B

    move-result-object v2

    iput-object v2, p1, Lcom/android/internal/telephony/nano/StoredPinProto$EncryptedPin;->iv:[B

    .line 1168
    invoke-virtual {v1, p2}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p2

    iput-object p2, p1, Lcom/android/internal/telephony/nano/StoredPinProto$EncryptedPin;->encryptedStoredPin:[B

    .line 1169
    invoke-static {p1}, Lcom/android/internal/telephony/protobuf/nano/MessageNano;->toByteArray(Lcom/android/internal/telephony/protobuf/nano/MessageNano;)[B

    move-result-object p0
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_2c} :catch_2d

    return-object p0

    :catch_2d
    move-exception p1

    .line 1171
    const-string p2, "Encrypt exception"

    invoke-static {p2, p1}, Lcom/android/internal/telephony/uicc/PinStorage;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/16 p1, 0x9

    .line 1172
    const-string p2, ""

    const/16 v1, 0x150

    invoke-static {v1, p1, v0, p2}, Lcom/android/internal/telephony/TelephonyStatsLog;->write(IIILjava/lang/String;)V

    .line 1175
    new-array p0, p0, [B

    return-object p0
.end method

.method private blacklist getBootCount()I
    .registers 3

    .line 908
    iget-object p0, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mContext:Landroid/content/Context;

    .line 909
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "boot_count"

    const/4 v1, -0x1

    .line 908
    invoke-static {p0, v0, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method private blacklist getIccid(I)Ljava/lang/String;
    .registers 2

    .line 946
    invoke-static {p1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object p0

    if-eqz p0, :cond_b

    .line 947
    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getFullIccSerialNumber()Ljava/lang/String;

    move-result-object p0

    goto :goto_d

    :cond_b
    const-string p0, ""

    :goto_d
    return-object p0
.end method

.method private blacklist getSecretKey(Ljava/lang/String;)Ljavax/crypto/SecretKey;
    .registers 6
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    const/4 v0, 0x0

    .line 1081
    :try_start_1
    iget-object v1, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mKeyStore:Ljava/security/KeyStore;

    .line 1082
    invoke-virtual {v1, p1, v0}, Ljava/security/KeyStore;->getEntry(Ljava/lang/String;Ljava/security/KeyStore$ProtectionParameter;)Ljava/security/KeyStore$Entry;

    move-result-object v1

    check-cast v1, Ljava/security/KeyStore$SecretKeyEntry;

    if-eqz v1, :cond_28

    .line 1084
    invoke-virtual {v1}, Ljava/security/KeyStore$SecretKeyEntry;->getSecretKey()Ljavax/crypto/SecretKey;

    move-result-object p0
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_f} :catch_10

    return-object p0

    :catch_10
    move-exception v1

    .line 1089
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Exception with getting the key "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Lcom/android/internal/telephony/uicc/PinStorage;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1090
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/uicc/PinStorage;->deleteSecretKey(Ljava/lang/String;)V

    :cond_28
    return-object v0
.end method

.method private blacklist getShortLivedKeyValidityEnd()Ljava/util/Date;
    .registers 3
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 1132
    iget v0, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mShortTermSecretKeyDurationMinutes:I

    if-lez v0, :cond_1c

    .line 1133
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 1134
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    const/16 v1, 0xc

    .line 1135
    iget p0, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mShortTermSecretKeyDurationMinutes:I

    invoke-virtual {v0, v1, p0}, Ljava/util/Calendar;->add(II)V

    .line 1136
    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object p0

    return-object p0

    :cond_1c
    const/4 p0, 0x0

    return-object p0
.end method

.method private blacklist getSlotCount()I
    .registers 1

    .line 920
    :try_start_0
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object p0

    array-length p0, p0
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_6

    return p0

    .line 922
    :catch_6
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object p0

    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result p0

    return p0
.end method

.method private static blacklist initializeKeyStore()Ljava/security/KeyStore;
    .registers 3
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    const/4 v0, 0x0

    .line 1029
    :try_start_1
    const-string v1, "AndroidKeyStore"

    invoke-static {v1}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object v1

    .line 1030
    invoke-virtual {v1, v0}, Ljava/security/KeyStore;->load(Ljava/security/KeyStore$LoadStoreParameter;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_a} :catch_13

    const/4 v0, 0x0

    .line 1036
    new-array v0, v0, [Ljava/lang/Object;

    const-string v2, "KeyStore ready"

    invoke-static {v2, v0}, Lcom/android/internal/telephony/uicc/PinStorage;->logv(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v1

    :catch_13
    move-exception v1

    .line 1033
    const-string v2, "Error loading KeyStore"

    invoke-static {v2, v1}, Lcom/android/internal/telephony/uicc/PinStorage;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v0
.end method

.method private blacklist initializeSecretKey(Ljava/lang/String;Z)Ljavax/crypto/SecretKey;
    .registers 6
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 1049
    iget-object v0, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mKeyStore:Ljava/security/KeyStore;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    .line 1053
    :cond_6
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/uicc/PinStorage;->getSecretKey(Ljava/lang/String;)Ljavax/crypto/SecretKey;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 1055
    const-string p0, "KeyStore: alias %s exists"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/internal/telephony/uicc/PinStorage;->logd(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0

    :cond_16
    if-eqz p2, :cond_50

    .line 1059
    const-string p2, "PinStorage_shortTerm_key"

    invoke-virtual {p2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_24

    invoke-direct {p0}, Lcom/android/internal/telephony/uicc/PinStorage;->getShortLivedKeyValidityEnd()Ljava/util/Date;

    move-result-object v1

    .line 1060
    :cond_24
    const-string p2, "PinStorage_longTerm_always_key"

    .line 1061
    invoke-virtual {p2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_34

    invoke-direct {p0}, Lcom/android/internal/telephony/uicc/PinStorage;->isDeviceSecure()Z

    move-result p2

    if-eqz p2, :cond_34

    const/4 p2, 0x1

    goto :goto_35

    :cond_34
    const/4 p2, 0x0

    :goto_35
    if-eqz v1, :cond_3c

    .line 1063
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3e

    :cond_3c
    const-string v0, ""

    :goto_3e
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {p1, v0, v2}, [Ljava/lang/Object;

    move-result-object v0

    .line 1062
    const-string v2, "KeyStore: alias %s does not exist - Creating (exp=%s, auth=%s)"

    invoke-static {v2, v0}, Lcom/android/internal/telephony/uicc/PinStorage;->logd(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1064
    invoke-direct {p0, p1, v1, p2}, Lcom/android/internal/telephony/uicc/PinStorage;->createSecretKey(Ljava/lang/String;Ljava/util/Date;Z)Ljavax/crypto/SecretKey;

    move-result-object p0

    return-object p0

    .line 1067
    :cond_50
    const-string p0, "KeyStore: alias %s does not exist - Nothing to do"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/internal/telephony/uicc/PinStorage;->logd(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v1
.end method

.method private blacklist isCacheAllowed(I)Z
    .registers 2

    .line 989
    invoke-direct {p0}, Lcom/android/internal/telephony/uicc/PinStorage;->isCacheAllowedByDevice()Z

    move-result p0

    return p0
.end method

.method private blacklist isCacheAllowedByCarrier(I)Z
    .registers 4

    .line 1006
    iget-object v0, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mContext:Landroid/content/Context;

    const-class v1, Landroid/telephony/CarrierConfigManager;

    .line 1007
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/CarrierConfigManager;

    .line 1008
    invoke-static {p1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object p1

    .line 1009
    const-string v1, "store_sim_pin_for_unattended_reboot_bool"

    if-eqz v0, :cond_23

    if-eqz p1, :cond_23

    .line 1010
    iget-object p0, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mContext:Landroid/content/Context;

    .line 1013
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result p1

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v0

    .line 1011
    invoke-static {p0, p1, v0}, Landroid/telephony/CarrierConfigManager;->getCarrierConfigSubset(Landroid/content/Context;I[Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object p0

    goto :goto_24

    :cond_23
    const/4 p0, 0x0

    :goto_24
    if-eqz p0, :cond_2c

    .line 1016
    invoke-virtual {p0}, Landroid/os/PersistableBundle;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_30

    .line 1017
    :cond_2c
    invoke-static {}, Landroid/telephony/CarrierConfigManager;->getDefaultConfig()Landroid/os/PersistableBundle;

    move-result-object p0

    :cond_30
    const/4 p1, 0x1

    .line 1020
    invoke-virtual {p0, v1, p1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method private blacklist isCacheAllowedByDevice()Z
    .registers 3

    .line 995
    iget-object p0, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x111002d

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    if-nez p0, :cond_18

    .line 997
    const-string p0, "Pin caching disabled in resources"

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    invoke-static {p0, v1}, Lcom/android/internal/telephony/uicc/PinStorage;->logv(Ljava/lang/String;[Ljava/lang/Object;)V

    return v0

    :cond_18
    const/4 p0, 0x1

    return p0
.end method

.method private blacklist isDeviceLocked()Z
    .registers 3

    .line 623
    iget-object p0, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mContext:Landroid/content/Context;

    const-class v0, Landroid/app/KeyguardManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/KeyguardManager;

    const/4 v0, 0x0

    if-eqz p0, :cond_1a

    .line 625
    invoke-virtual {p0}, Landroid/app/KeyguardManager;->isDeviceSecure()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-virtual {p0}, Landroid/app/KeyguardManager;->isDeviceLocked()Z

    move-result p0

    if-eqz p0, :cond_1a

    const/4 v0, 0x1

    :cond_1a
    return v0
.end method

.method private blacklist isDeviceSecure()Z
    .registers 2

    .line 617
    iget-object p0, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mContext:Landroid/content/Context;

    const-class v0, Landroid/app/KeyguardManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/KeyguardManager;

    if-eqz p0, :cond_11

    .line 618
    invoke-virtual {p0}, Landroid/app/KeyguardManager;->isDeviceSecure()Z

    move-result p0

    goto :goto_12

    :cond_11
    const/4 p0, 0x0

    :goto_12
    return p0
.end method

.method private blacklist isPinState(ILcom/android/internal/telephony/uicc/IccCardStatus$PinState;)Z
    .registers 5

    .line 964
    invoke-static {}, Lcom/android/internal/telephony/uicc/UiccController;->getInstance()Lcom/android/internal/telephony/uicc/UiccController;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/uicc/UiccController;->getUiccProfileForPhone(I)Lcom/android/internal/telephony/uicc/UiccProfile;

    move-result-object p0

    const/4 p1, 0x0

    if-eqz p0, :cond_20

    move v0, p1

    :goto_c
    const/4 v1, 0x3

    if-ge v0, v1, :cond_20

    .line 973
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/uicc/UiccProfile;->getApplication(I)Lcom/android/internal/telephony/uicc/UiccCardApplication;

    move-result-object v1

    if-eqz v1, :cond_1d

    .line 975
    invoke-virtual {v1}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getPin1State()Lcom/android/internal/telephony/uicc/IccCardStatus$PinState;

    move-result-object p0

    if-ne p0, p2, :cond_1c

    const/4 p1, 0x1

    :cond_1c
    return p1

    :cond_1d
    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_20
    return p1
.end method

.method private synthetic blacklist lambda$new$0(IIII)V
    .registers 5

    .line 199
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/uicc/PinStorage;->onCarrierConfigurationChanged(I)V

    return-void
.end method

.method private blacklist loadPinInformation()Landroid/util/SparseArray;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/SparseArray<",
            "Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;",
            ">;"
        }
    .end annotation

    .line 631
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    .line 632
    invoke-direct {p0}, Lcom/android/internal/telephony/uicc/PinStorage;->getSlotCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_a
    if-ge v2, v1, :cond_18

    .line 634
    invoke-direct {p0, v2}, Lcom/android/internal/telephony/uicc/PinStorage;->loadPinInformation(I)Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;

    move-result-object v3

    if-eqz v3, :cond_15

    .line 636
    invoke-virtual {v0, v2, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_15
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_18
    return-object v0
.end method

.method private blacklist loadPinInformation(I)Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;
    .registers 6
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 653
    iget-boolean v0, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mLastCommitResult:Z

    const/4 v1, 0x0

    if-nez v0, :cond_e

    const/4 p0, 0x0

    .line 655
    new-array p0, p0, [Ljava/lang/Object;

    const-string p1, "Last commit failed - returning empty values"

    invoke-static {p1, p0}, Lcom/android/internal/telephony/uicc/PinStorage;->loge(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v1

    .line 661
    :cond_e
    iget-boolean v0, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mIsDeviceLocked:Z

    if-eqz v0, :cond_2b

    .line 663
    iget-object v0, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mRamStorage:Landroid/util/SparseArray;

    if-eqz v0, :cond_46

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_46

    .line 664
    iget-object v0, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mRamStorage:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iget-object v2, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mLongTermSecretKey:Ljavax/crypto/SecretKey;

    invoke-direct {p0, v0, v2}, Lcom/android/internal/telephony/uicc/PinStorage;->decryptStoredPin([BLjavax/crypto/SecretKey;)Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;

    move-result-object p0

    goto :goto_47

    .line 670
    :cond_2b
    const-string v0, "encrypted_pin_available_"

    iget-object v2, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mLongTermSecretKey:Ljavax/crypto/SecretKey;

    invoke-direct {p0, p1, v0, v2}, Lcom/android/internal/telephony/uicc/PinStorage;->loadPinInformationFromDisk(ILjava/lang/String;Ljavax/crypto/SecretKey;)Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;

    move-result-object v0

    .line 672
    const-string v2, "encrypted_pin_reboot_"

    iget-object v3, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mShortTermSecretKey:Ljavax/crypto/SecretKey;

    invoke-direct {p0, p1, v2, v3}, Lcom/android/internal/telephony/uicc/PinStorage;->loadPinInformationFromDisk(ILjava/lang/String;Ljavax/crypto/SecretKey;)Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;

    move-result-object p0

    if-eqz v0, :cond_41

    if-nez p0, :cond_41

    move-object p0, v0

    goto :goto_47

    :cond_41
    if-nez v0, :cond_46

    if-eqz p0, :cond_46

    goto :goto_47

    :cond_46
    move-object p0, v1

    :goto_47
    if-eqz p0, :cond_5f

    .line 682
    iget v0, p0, Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;->slotId:I

    if-eq v0, p1, :cond_5f

    .line 683
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {p0, v0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Load PIN: slot ID does not match (%d != %d)"

    invoke-static {v0, p0}, Lcom/android/internal/telephony/uicc/PinStorage;->loge(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_60

    :cond_5f
    move-object v1, p0

    :goto_60
    if-eqz v1, :cond_70

    .line 688
    invoke-virtual {v1}, Lcom/android/internal/telephony/protobuf/nano/MessageNano;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Load PIN: %s"

    invoke-static {p1, p0}, Lcom/android/internal/telephony/uicc/PinStorage;->logv(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_7d

    .line 690
    :cond_70
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Load PIN for slot %d: null"

    invoke-static {p1, p0}, Lcom/android/internal/telephony/uicc/PinStorage;->logv(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_7d
    return-object v1
.end method

.method private blacklist loadPinInformationFromDisk(ILjava/lang/String;Ljavax/crypto/SecretKey;)Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;
    .registers 7
    .param p3    # Ljavax/crypto/SecretKey;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 706
    iget-object v0, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mContext:Landroid/content/Context;

    .line 707
    const-string v1, "pinstorage_prefs"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, ""

    .line 708
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 709
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_2d

    .line 711
    :try_start_24
    invoke-static {p1, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p1

    .line 712
    invoke-direct {p0, p1, p3}, Lcom/android/internal/telephony/uicc/PinStorage;->decryptStoredPin([BLjavax/crypto/SecretKey;)Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;

    move-result-object p0
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_2c} :catch_2d

    return-object p0

    :catch_2d
    :cond_2d
    const/4 p0, 0x0

    return-object p0
.end method

.method private static varargs blacklist logd(Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 2

    .line 1210
    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "PinStorage"

    invoke-static {p1, p0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static blacklist loge(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 3

    .line 1218
    const-string v0, "PinStorage"

    invoke-static {v0, p0, p1}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private static varargs blacklist loge(Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 2

    .line 1214
    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "PinStorage"

    invoke-static {p1, p0}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static varargs blacklist logv(Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 2

    .line 0
    return-void
.end method

.method private blacklist onCarrierConfigurationChanged(I)V
    .registers 4

    .line 569
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "onCarrierConfigChanged[%d]"

    invoke-static {v1, v0}, Lcom/android/internal/telephony/uicc/PinStorage;->logv(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 570
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/uicc/PinStorage;->isCacheAllowed(I)Z

    move-result v0

    if-nez v0, :cond_23

    .line 571
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "onCarrierConfigChanged[%d] - PIN caching not allowed"

    invoke-static {v1, v0}, Lcom/android/internal/telephony/uicc/PinStorage;->logd(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 572
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/uicc/PinStorage;->clearPin(I)V

    :cond_23
    return-void
.end method

.method private blacklist onDeviceReady()V
    .registers 8

    const/4 v0, 0x0

    .line 419
    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "onDeviceReady"

    invoke-static {v2, v1}, Lcom/android/internal/telephony/uicc/PinStorage;->logd(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 423
    const-string v1, "PinStorage_shortTerm_key"

    .line 424
    invoke-direct {p0, v1, v0}, Lcom/android/internal/telephony/uicc/PinStorage;->initializeSecretKey(Ljava/lang/String;Z)Ljavax/crypto/SecretKey;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mShortTermSecretKey:Ljavax/crypto/SecretKey;

    .line 427
    invoke-direct {p0}, Lcom/android/internal/telephony/uicc/PinStorage;->getSlotCount()I

    move-result v1

    move v2, v0

    move v3, v2

    :goto_16
    if-ge v2, v1, :cond_59

    .line 430
    invoke-direct {p0, v2}, Lcom/android/internal/telephony/uicc/PinStorage;->loadPinInformation(I)Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;

    move-result-object v4

    if-nez v4, :cond_1f

    goto :goto_56

    .line 438
    :cond_1f
    iget v5, v4, Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;->status:I

    const/4 v6, 0x1

    if-ne v5, v6, :cond_49

    .line 439
    iget v5, v4, Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;->bootCount:I

    iget v6, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mBootCount:I

    if-eq v5, v6, :cond_3c

    .line 440
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "Boot count [%d] does not match - remove PIN"

    invoke-static {v5, v4}, Lcom/android/internal/telephony/uicc/PinStorage;->logd(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v4, 0x0

    .line 441
    invoke-direct {p0, v2, v4}, Lcom/android/internal/telephony/uicc/PinStorage;->savePinInformation(ILcom/android/internal/telephony/nano/StoredPinProto$StoredPin;)Z

    goto :goto_56

    .line 444
    :cond_3c
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    const-string v6, "Boot count [%d] matches - keep stored PIN"

    invoke-static {v6, v5}, Lcom/android/internal/telephony/uicc/PinStorage;->logd(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 450
    :cond_49
    iget v5, v4, Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;->status:I

    const/4 v6, 0x2

    if-ne v5, v6, :cond_56

    const/4 v5, 0x3

    .line 451
    iput v5, v4, Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;->status:I

    .line 452
    invoke-direct {p0, v2, v4}, Lcom/android/internal/telephony/uicc/PinStorage;->savePinInformation(ILcom/android/internal/telephony/nano/StoredPinProto$StoredPin;)Z

    add-int/lit8 v3, v3, 0x1

    :cond_56
    :goto_56
    add-int/lit8 v2, v2, 0x1

    goto :goto_16

    :cond_59
    if-lez v3, :cond_60

    const/16 v1, 0x4e20

    .line 457
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/uicc/PinStorage;->startTimer(I)Z

    .line 463
    :cond_60
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/uicc/PinStorage;->saveNumberOfCachedPins(I)I

    move-result p0

    if-le p0, v3, :cond_6f

    sub-int/2addr p0, v3

    .line 465
    const-string v0, ""

    const/16 v1, 0x150

    const/4 v2, 0x7

    invoke-static {v1, v2, p0, v0}, Lcom/android/internal/telephony/TelephonyStatsLog;->write(IIILjava/lang/String;)V

    :cond_6f
    return-void
.end method

.method private declared-synchronized blacklist onSimStatusChange(II)V
    .registers 6

    monitor-enter p0

    .line 526
    :try_start_1
    const-string v0, "SIM card/application changed[%d]: %s"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 527
    invoke-static {p2}, Landroid/telephony/TelephonyManager;->simStateToString(I)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    .line 526
    invoke-static {v0, v1}, Lcom/android/internal/telephony/uicc/PinStorage;->logd(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v0, 0x0

    packed-switch p2, :pswitch_data_3e

    :pswitch_16
    goto :goto_3a

    .line 554
    :pswitch_17
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/uicc/PinStorage;->loadPinInformation(I)Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;

    move-result-object p2

    if-eqz p2, :cond_3a

    .line 555
    iget p2, p2, Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;->status:I

    const/4 v1, 0x1

    if-eq p2, v1, :cond_3a

    .line 556
    invoke-direct {p0, p1, v0}, Lcom/android/internal/telephony/uicc/PinStorage;->savePinInformation(ILcom/android/internal/telephony/nano/StoredPinProto$StoredPin;)Z

    goto :goto_3a

    :catchall_26
    move-exception p1

    goto :goto_3c

    .line 545
    :pswitch_28
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/uicc/PinStorage;->clearPin(I)V

    goto :goto_3a

    .line 534
    :pswitch_2c
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/uicc/PinStorage;->loadPinInformation(I)Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;

    move-result-object p2

    if-eqz p2, :cond_3a

    .line 535
    iget p2, p2, Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;->status:I

    const/4 v1, 0x3

    if-eq p2, v1, :cond_3a

    .line 536
    invoke-direct {p0, p1, v0}, Lcom/android/internal/telephony/uicc/PinStorage;->savePinInformation(ILcom/android/internal/telephony/nano/StoredPinProto$StoredPin;)Z
    :try_end_3a
    .catchall {:try_start_1 .. :try_end_3a} :catchall_26

    .line 566
    :cond_3a
    :goto_3a
    monitor-exit p0

    return-void

    :goto_3c
    monitor-exit p0

    throw p1

    :pswitch_data_3e
    .packed-switch 0x1
        :pswitch_2c
        :pswitch_2c
        :pswitch_28
        :pswitch_17
        :pswitch_17
        :pswitch_16
        :pswitch_28
        :pswitch_28
        :pswitch_17
        :pswitch_17
    .end packed-switch
.end method

.method private blacklist onSupplyPinComplete(IZ)V
    .registers 5

    .line 577
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "onSupplyPinComplete[%d] - success: %s"

    invoke-static {v1, v0}, Lcom/android/internal/telephony/uicc/PinStorage;->logd(Ljava/lang/String;[Ljava/lang/Object;)V

    if-nez p2, :cond_16

    .line 581
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/uicc/PinStorage;->clearPin(I)V

    :cond_16
    const/4 p0, 0x1

    if-eqz p2, :cond_1b

    move p1, p0

    goto :goto_1c

    :cond_1b
    const/4 p1, 0x2

    .line 588
    :goto_1c
    const-string p2, ""

    const/16 v0, 0x150

    .line 584
    invoke-static {v0, p1, p0, p2}, Lcom/android/internal/telephony/TelephonyStatsLog;->write(IIILjava/lang/String;)V

    return-void
.end method

.method private declared-synchronized blacklist onTimerExpiration()V
    .registers 9

    monitor-enter p0

    .line 477
    :try_start_1
    const-string v0, "onTimerExpiration"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {v0, v2}, Lcom/android/internal/telephony/uicc/PinStorage;->logd(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 480
    invoke-direct {p0}, Lcom/android/internal/telephony/uicc/PinStorage;->getSlotCount()I

    move-result v0

    move v2, v1

    move v3, v2

    :goto_f
    const/4 v4, 0x0

    const/4 v5, 0x3

    if-ge v2, v0, :cond_4c

    .line 483
    invoke-direct {p0, v2}, Lcom/android/internal/telephony/uicc/PinStorage;->loadPinInformation(I)Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;

    move-result-object v6

    if-nez v6, :cond_1a

    goto :goto_49

    .line 490
    :cond_1a
    iget v7, v6, Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;->status:I

    if-ne v7, v5, :cond_33

    .line 491
    const-string v5, "onTimerExpiration - Discarding PIN in slot %d"

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/android/internal/telephony/uicc/PinStorage;->logd(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 492
    invoke-direct {p0, v2, v4}, Lcom/android/internal/telephony/uicc/PinStorage;->savePinInformation(ILcom/android/internal/telephony/nano/StoredPinProto$StoredPin;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_49

    :catchall_31
    move-exception v0

    goto :goto_61

    :cond_33
    const/4 v4, 0x2

    if-ne v7, v4, :cond_49

    .line 500
    const-string v4, "onTimerExpiration - Moving PIN in slot %d back to AVAILABLE"

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/android/internal/telephony/uicc/PinStorage;->logd(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v4, 0x1

    .line 501
    iput v4, v6, Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;->status:I

    .line 502
    invoke-direct {p0, v2, v6}, Lcom/android/internal/telephony/uicc/PinStorage;->savePinInformation(ILcom/android/internal/telephony/nano/StoredPinProto$StoredPin;)Z

    :cond_49
    :goto_49
    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    .line 510
    :cond_4c
    const-string v0, "PinStorage_shortTerm_key"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/uicc/PinStorage;->deleteSecretKey(Ljava/lang/String;)V

    .line 511
    iput-object v4, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mShortTermSecretKey:Ljavax/crypto/SecretKey;

    .line 514
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/uicc/PinStorage;->saveNumberOfCachedPins(I)I

    if-lez v3, :cond_5f

    .line 518
    const-string v0, ""

    const/16 v1, 0x150

    invoke-static {v1, v5, v3, v0}, Lcom/android/internal/telephony/TelephonyStatsLog;->write(IIILjava/lang/String;)V
    :try_end_5f
    .catchall {:try_start_1 .. :try_end_5f} :catchall_31

    .line 522
    :cond_5f
    monitor-exit p0

    return-void

    :goto_61
    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized blacklist onUserUnlocked()V
    .registers 5

    monitor-enter p0

    .line 377
    :try_start_1
    iget-boolean v0, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mIsDeviceLocked:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_37

    if-nez v0, :cond_7

    .line 380
    monitor-exit p0

    return-void

    .line 383
    :cond_7
    :try_start_7
    const-string v0, "onUserUnlocked - Device is unlocked"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {v0, v2}, Lcom/android/internal/telephony/uicc/PinStorage;->logd(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 387
    invoke-direct {p0}, Lcom/android/internal/telephony/uicc/PinStorage;->loadPinInformation()Landroid/util/SparseArray;

    move-result-object v0

    .line 388
    invoke-direct {p0}, Lcom/android/internal/telephony/uicc/PinStorage;->cleanRamStorage()V

    .line 391
    iput-boolean v1, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mIsDeviceLocked:Z

    .line 396
    const-string v2, "PinStorage_longTerm_ua_key"

    const/4 v3, 0x1

    .line 397
    invoke-direct {p0, v2, v3}, Lcom/android/internal/telephony/uicc/PinStorage;->initializeSecretKey(Ljava/lang/String;Z)Ljavax/crypto/SecretKey;

    move-result-object v2

    iput-object v2, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mLongTermSecretKey:Ljavax/crypto/SecretKey;

    .line 400
    :goto_21
    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_39

    .line 401
    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;

    invoke-direct {p0, v2, v3}, Lcom/android/internal/telephony/uicc/PinStorage;->savePinInformation(ILcom/android/internal/telephony/nano/StoredPinProto$StoredPin;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_21

    :catchall_37
    move-exception v0

    goto :goto_41

    .line 405
    :cond_39
    invoke-direct {p0}, Lcom/android/internal/telephony/uicc/PinStorage;->onDeviceReady()V

    .line 408
    invoke-direct {p0}, Lcom/android/internal/telephony/uicc/PinStorage;->verifyPendingPins()V
    :try_end_3f
    .catchall {:try_start_7 .. :try_end_3f} :catchall_37

    .line 409
    monitor-exit p0

    return-void

    :goto_41
    monitor-exit p0

    throw v0
.end method

.method private blacklist saveNumberOfCachedPins(I)I
    .registers 4

    .line 931
    iget-object p0, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mContext:Landroid/content/Context;

    .line 932
    const-string v0, "pinstorage_prefs"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 934
    const-string v0, "stored_pins"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 935
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return v1
.end method

.method private blacklist savePinInformation(ILcom/android/internal/telephony/nano/StoredPinProto$StoredPin;)Z
    .registers 12
    .param p2    # Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    if-eqz p2, :cond_6

    .line 759
    iget v0, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mBootCount:I

    iput v0, p2, Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;->bootCount:I

    .line 764
    :cond_6
    iget-boolean v0, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mIsDeviceLocked:Z

    if-eqz v0, :cond_f

    .line 765
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/uicc/PinStorage;->savePinInformationToRam(ILcom/android/internal/telephony/nano/StoredPinProto$StoredPin;)Z

    move-result p0

    return p0

    .line 769
    :cond_f
    iget-object v0, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mContext:Landroid/content/Context;

    const-string v1, "pinstorage_prefs"

    const/4 v2, 0x0

    .line 770
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 771
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "encrypted_pin_available_"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 772
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "encrypted_pin_reboot_"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 773
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz p2, :cond_74

    .line 779
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "Saving PIN for slot %d"

    invoke-static {v4, v3}, Lcom/android/internal/telephony/uicc/PinStorage;->logd(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 780
    iget v3, p2, Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;->status:I

    if-ne v3, v1, :cond_67

    .line 781
    const-string v7, "encrypted_pin_available_"

    iget-object v8, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mLongTermSecretKey:Ljavax/crypto/SecretKey;

    move-object v3, p0

    move-object v4, v0

    move v5, p1

    move-object v6, p2

    invoke-direct/range {v3 .. v8}, Lcom/android/internal/telephony/uicc/PinStorage;->savePinInformation(Landroid/content/SharedPreferences$Editor;ILcom/android/internal/telephony/nano/StoredPinProto$StoredPin;Ljava/lang/String;Ljavax/crypto/SecretKey;)Z

    move-result p1

    goto :goto_82

    .line 784
    :cond_67
    const-string v7, "encrypted_pin_reboot_"

    iget-object v8, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mShortTermSecretKey:Ljavax/crypto/SecretKey;

    move-object v3, p0

    move-object v4, v0

    move v5, p1

    move-object v6, p2

    invoke-direct/range {v3 .. v8}, Lcom/android/internal/telephony/uicc/PinStorage;->savePinInformation(Landroid/content/SharedPreferences$Editor;ILcom/android/internal/telephony/nano/StoredPinProto$StoredPin;Ljava/lang/String;Ljavax/crypto/SecretKey;)Z

    move-result p1

    goto :goto_82

    .line 788
    :cond_74
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "Deleting PIN for slot %d (if existed)"

    invoke-static {p2, p1}, Lcom/android/internal/telephony/uicc/PinStorage;->logv(Ljava/lang/String;[Ljava/lang/Object;)V

    move p1, v1

    .line 791
    :goto_82
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p2

    if-eqz p2, :cond_8b

    if-eqz p1, :cond_8b

    move v2, v1

    :cond_8b
    iput-boolean v2, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mLastCommitResult:Z

    return v2
.end method

.method private blacklist savePinInformation(Landroid/content/SharedPreferences$Editor;ILcom/android/internal/telephony/nano/StoredPinProto$StoredPin;Ljava/lang/String;Ljavax/crypto/SecretKey;)Z
    .registers 9

    const/4 v0, 0x0

    if-nez p5, :cond_4

    return v0

    .line 812
    :cond_4
    iget v1, p3, Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;->slotId:I

    if-eq p2, v1, :cond_1c

    .line 813
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    iget p1, p3, Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;->slotId:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Save PIN: the slotId does not match (%d != %d)"

    invoke-static {p1, p0}, Lcom/android/internal/telephony/uicc/PinStorage;->loge(Ljava/lang/String;[Ljava/lang/Object;)V

    return v0

    .line 817
    :cond_1c
    invoke-virtual {p3}, Lcom/android/internal/telephony/protobuf/nano/MessageNano;->toString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Save PIN: %s"

    invoke-static {v2, v1}, Lcom/android/internal/telephony/uicc/PinStorage;->logv(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 819
    invoke-static {p3}, Lcom/android/internal/telephony/protobuf/nano/MessageNano;->toByteArray(Lcom/android/internal/telephony/protobuf/nano/MessageNano;)[B

    move-result-object p3

    invoke-direct {p0, p5, p3}, Lcom/android/internal/telephony/uicc/PinStorage;->encrypt(Ljavax/crypto/SecretKey;[B)[B

    move-result-object p0

    .line 820
    array-length p3, p0

    if-lez p3, :cond_4c

    .line 821
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 822
    invoke-static {p0, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p0

    .line 821
    invoke-interface {p1, p2, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const/4 p0, 0x1

    return p0

    :cond_4c
    return v0
.end method

.method private blacklist savePinInformationToRam(ILcom/android/internal/telephony/nano/StoredPinProto$StoredPin;)Z
    .registers 6
    .param p2    # Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 832
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/uicc/PinStorage;->cleanRamStorage(I)V

    const/4 v0, 0x1

    if-nez p2, :cond_7

    return v0

    .line 838
    :cond_7
    iget v1, p2, Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;->status:I

    if-ne v1, v0, :cond_2d

    .line 839
    iget-object v1, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mLongTermSecretKey:Ljavax/crypto/SecretKey;

    invoke-static {p2}, Lcom/android/internal/telephony/protobuf/nano/MessageNano;->toByteArray(Lcom/android/internal/telephony/protobuf/nano/MessageNano;)[B

    move-result-object p2

    invoke-direct {p0, v1, p2}, Lcom/android/internal/telephony/uicc/PinStorage;->encrypt(Ljavax/crypto/SecretKey;[B)[B

    move-result-object p2

    if-eqz p2, :cond_2d

    .line 840
    array-length v1, p2

    if-lez v1, :cond_2d

    .line 841
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Saving PIN for slot %d in RAM"

    invoke-static {v2, v1}, Lcom/android/internal/telephony/uicc/PinStorage;->logd(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 842
    iget-object p0, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mRamStorage:Landroid/util/SparseArray;

    invoke-virtual {p0, p1, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return v0

    :cond_2d
    const/4 p0, 0x0

    return p0
.end method

.method private blacklist startTimer(I)Z
    .registers 5

    const/4 v0, 0x3

    .line 940
    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    if-lez p1, :cond_c

    int-to-long v1, p1

    .line 941
    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    move-result p0

    goto :goto_d

    :cond_c
    const/4 p0, 0x1

    :goto_d
    return p0
.end method

.method private blacklist validateIccid(Ljava/lang/String;)Z
    .registers 2

    if-eqz p1, :cond_c

    .line 955
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    const/16 p1, 0xc

    if-lt p0, p1, :cond_c

    const/4 p0, 0x1

    goto :goto_d

    :cond_c
    const/4 p0, 0x0

    :goto_d
    return p0
.end method

.method private blacklist validatePin(Ljava/lang/String;)Z
    .registers 3

    if-eqz p1, :cond_13

    .line 951
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    const/4 v0, 0x4

    if-lt p0, v0, :cond_13

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    const/16 p1, 0x8

    if-gt p0, p1, :cond_13

    const/4 p0, 0x1

    goto :goto_14

    :cond_13
    const/4 p0, 0x0

    :goto_14
    return p0
.end method

.method private blacklist validateSlotId(I)Z
    .registers 2

    if-ltz p1, :cond_a

    .line 959
    invoke-direct {p0}, Lcom/android/internal/telephony/uicc/PinStorage;->getSlotCount()I

    move-result p0

    if-ge p1, p0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method private blacklist verifyPendingPin(I)V
    .registers 5

    .line 888
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/uicc/PinStorage;->getIccid(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/android/internal/telephony/uicc/PinStorage;->getPin(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 889
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_f

    return-void

    .line 894
    :cond_f
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Perform automatic verification of PIN in slot %d"

    invoke-static {v2, v1}, Lcom/android/internal/telephony/uicc/PinStorage;->logd(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 896
    invoke-static {}, Lcom/android/internal/telephony/uicc/UiccController;->getInstance()Lcom/android/internal/telephony/uicc/UiccController;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/android/internal/telephony/uicc/UiccController;->getUiccProfileForPhone(I)Lcom/android/internal/telephony/uicc/UiccProfile;

    move-result-object v1

    if-eqz v1, :cond_31

    const/4 v2, 0x5

    .line 898
    invoke-virtual {p0, v2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p0

    .line 899
    iput p1, p0, Landroid/os/Message;->arg2:I

    .line 900
    invoke-virtual {v1, v0, p0}, Lcom/android/internal/telephony/uicc/UiccProfile;->supplyPin(Ljava/lang/String;Landroid/os/Message;)V

    goto :goto_3e

    .line 902
    :cond_31
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Perform automatic verification of PIN in slot %d not possible"

    invoke-static {p1, p0}, Lcom/android/internal/telephony/uicc/PinStorage;->logd(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_3e
    return-void
.end method

.method private blacklist verifyPendingPins()V
    .registers 4

    .line 876
    invoke-direct {p0}, Lcom/android/internal/telephony/uicc/PinStorage;->getSlotCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_5
    if-ge v1, v0, :cond_15

    .line 878
    sget-object v2, Lcom/android/internal/telephony/uicc/IccCardStatus$PinState;->PINSTATE_ENABLED_NOT_VERIFIED:Lcom/android/internal/telephony/uicc/IccCardStatus$PinState;

    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/uicc/PinStorage;->isPinState(ILcom/android/internal/telephony/uicc/IccCardStatus$PinState;)Z

    move-result v2

    if-eqz v2, :cond_12

    .line 879
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/uicc/PinStorage;->verifyPendingPin(I)V

    :cond_12
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_15
    return-void
.end method


# virtual methods
.method public declared-synchronized blacklist clearPin(I)V
    .registers 4

    monitor-enter p0

    .line 249
    :try_start_1
    const-string v0, "clearPin[%d]"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/internal/telephony/uicc/PinStorage;->logd(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 251
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/uicc/PinStorage;->validateSlotId(I)Z

    move-result v0
    :try_end_12
    .catchall {:try_start_1 .. :try_end_12} :catchall_1c

    if-nez v0, :cond_16

    .line 252
    monitor-exit p0

    return-void

    :cond_16
    const/4 v0, 0x0

    .line 254
    :try_start_17
    invoke-direct {p0, p1, v0}, Lcom/android/internal/telephony/uicc/PinStorage;->savePinInformation(ILcom/android/internal/telephony/nano/StoredPinProto$StoredPin;)Z
    :try_end_1a
    .catchall {:try_start_17 .. :try_end_1a} :catchall_1c

    .line 255
    monitor-exit p0

    return-void

    :catchall_1c
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method blacklist dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6

    .line 1222
    new-instance p1, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    const-string p3, "  "

    invoke-direct {p1, p2, p3}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;)V

    .line 1223
    const-string p2, "PinStorage:"

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1224
    invoke-virtual {p1}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 1225
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "mIsDeviceSecure="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p3, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mIsDeviceSecure:Z

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1226
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "mIsDeviceLocked="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p3, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mIsDeviceLocked:Z

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1227
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "isLongTermSecretKey="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mLongTermSecretKey:Ljavax/crypto/SecretKey;

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p3, :cond_4d

    move p3, v1

    goto :goto_4e

    :cond_4d
    move p3, v0

    :goto_4e
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1228
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "isShortTermSecretKey="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mShortTermSecretKey:Ljavax/crypto/SecretKey;

    if-eqz p3, :cond_67

    goto :goto_68

    :cond_67
    move v1, v0

    :goto_68
    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1229
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "isCacheAllowedByDevice="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/android/internal/telephony/uicc/PinStorage;->isCacheAllowedByDevice()Z

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1230
    invoke-direct {p0}, Lcom/android/internal/telephony/uicc/PinStorage;->getSlotCount()I

    move-result p2

    :goto_8e
    if-ge v0, p2, :cond_b3

    .line 1232
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isCacheAllowedByCarrier["

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]="

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/uicc/PinStorage;->isCacheAllowedByCarrier(I)Z

    move-result v1

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_8e

    .line 1240
    :cond_b3
    invoke-virtual {p1}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    return-void
.end method

.method public declared-synchronized blacklist getPin(ILjava/lang/String;)Ljava/lang/String;
    .registers 6

    monitor-enter p0

    .line 266
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/uicc/PinStorage;->validateSlotId(I)Z

    move-result v0

    if-eqz v0, :cond_4b

    invoke-direct {p0, p2}, Lcom/android/internal/telephony/uicc/PinStorage;->validateIccid(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_4b

    .line 270
    :cond_e
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/uicc/PinStorage;->loadPinInformation(I)Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;

    move-result-object v0

    if-eqz v0, :cond_47

    .line 272
    iget-object v1, v0, Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;->iccid:Ljava/lang/String;

    invoke-virtual {v1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/4 v1, 0x1

    if-nez p2, :cond_2c

    const/4 p2, 0x0

    .line 275
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/uicc/PinStorage;->savePinInformation(ILcom/android/internal/telephony/nano/StoredPinProto$StoredPin;)Z

    .line 276
    const-string p1, ""

    const/16 p2, 0x150

    const/4 v0, 0x6

    invoke-static {p2, v0, v1, p1}, Lcom/android/internal/telephony/TelephonyStatsLog;->write(IIILjava/lang/String;)V

    goto :goto_47

    :catchall_2a
    move-exception p1

    goto :goto_4f

    .line 279
    :cond_2c
    iget p2, v0, Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;->status:I

    const/4 v2, 0x3

    if-ne p2, v2, :cond_47

    .line 280
    const-string p2, "getPin[%d] - Found PIN ready for verification"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {p2, v2}, Lcom/android/internal/telephony/uicc/PinStorage;->logd(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 282
    iput v1, v0, Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;->status:I

    .line 283
    invoke-direct {p0, p1, v0}, Lcom/android/internal/telephony/uicc/PinStorage;->savePinInformation(ILcom/android/internal/telephony/nano/StoredPinProto$StoredPin;)Z

    .line 284
    iget-object p1, v0, Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;->pin:Ljava/lang/String;
    :try_end_45
    .catchall {:try_start_1 .. :try_end_45} :catchall_2a

    monitor-exit p0

    return-object p1

    .line 287
    :cond_47
    :goto_47
    :try_start_47
    const-string p1, ""
    :try_end_49
    .catchall {:try_start_47 .. :try_end_49} :catchall_2a

    monitor-exit p0

    return-object p1

    .line 267
    :cond_4b
    :goto_4b
    :try_start_4b
    const-string p1, ""
    :try_end_4d
    .catchall {:try_start_4b .. :try_end_4d} :catchall_2a

    monitor-exit p0

    return-object p1

    :goto_4f
    monitor-exit p0

    throw p1
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 5

    .line 594
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_29

    const/4 v2, 0x3

    if-eq v0, v2, :cond_25

    const/4 v2, 0x4

    if-eq v0, v2, :cond_21

    const/4 v2, 0x5

    if-eq v0, v2, :cond_f

    goto :goto_30

    .line 605
    :cond_f
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    if-eqz v0, :cond_1a

    .line 606
    iget-object v0, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v0, :cond_1a

    goto :goto_1b

    :cond_1a
    const/4 v1, 0x0

    .line 607
    :goto_1b
    iget p1, p1, Landroid/os/Message;->arg2:I

    invoke-direct {p0, p1, v1}, Lcom/android/internal/telephony/uicc/PinStorage;->onSupplyPinComplete(IZ)V

    goto :goto_30

    .line 602
    :cond_21
    invoke-direct {p0}, Lcom/android/internal/telephony/uicc/PinStorage;->onUserUnlocked()V

    goto :goto_30

    .line 599
    :cond_25
    invoke-direct {p0}, Lcom/android/internal/telephony/uicc/PinStorage;->onTimerExpiration()V

    goto :goto_30

    .line 596
    :cond_29
    iget v0, p1, Landroid/os/Message;->arg1:I

    iget p1, p1, Landroid/os/Message;->arg2:I

    invoke-direct {p0, v0, p1}, Lcom/android/internal/telephony/uicc/PinStorage;->onSimStatusChange(II)V

    :goto_30
    return-void
.end method

.method public declared-synchronized blacklist prepareUnattendedReboot(Landroid/os/WorkSource;)I
    .registers 12

    monitor-enter p0

    .line 301
    :try_start_1
    iget-boolean v0, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mIsDeviceLocked:Z

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-eqz v0, :cond_13

    .line 302
    const-string p1, "prepareUnattendedReboot - Device is locked"

    new-array v0, v2, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/android/internal/telephony/uicc/PinStorage;->loge(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_10

    .line 303
    monitor-exit p0

    return v1

    :catchall_10
    move-exception p1

    goto/16 :goto_b0

    :cond_13
    const/16 v0, 0x4e20

    .line 307
    :try_start_15
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/uicc/PinStorage;->startTimer(I)Z

    move-result v0
    :try_end_19
    .catchall {:try_start_15 .. :try_end_19} :catchall_10

    if-nez v0, :cond_1d

    .line 308
    monitor-exit p0

    return v1

    .line 311
    :cond_1d
    :try_start_1d
    invoke-direct {p0}, Lcom/android/internal/telephony/uicc/PinStorage;->getSlotCount()I

    move-result v0

    .line 312
    invoke-direct {p0}, Lcom/android/internal/telephony/uicc/PinStorage;->loadPinInformation()Landroid/util/SparseArray;

    move-result-object v3

    .line 315
    const-string v4, "PinStorage_shortTerm_key"

    invoke-direct {p0, v4}, Lcom/android/internal/telephony/uicc/PinStorage;->deleteSecretKey(Ljava/lang/String;)V

    const/4 v4, 0x0

    .line 316
    iput-object v4, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mShortTermSecretKey:Ljavax/crypto/SecretKey;

    .line 320
    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v4

    const/4 v5, 0x1

    if-lez v4, :cond_3c

    .line 321
    const-string v4, "PinStorage_shortTerm_key"

    .line 322
    invoke-direct {p0, v4, v5}, Lcom/android/internal/telephony/uicc/PinStorage;->initializeSecretKey(Ljava/lang/String;Z)Ljavax/crypto/SecretKey;

    move-result-object v4

    iput-object v4, p0, Lcom/android/internal/telephony/uicc/PinStorage;->mShortTermSecretKey:Ljavax/crypto/SecretKey;

    :cond_3c
    move v4, v2

    move v6, v4

    move v7, v6

    move v8, v7

    :goto_40
    if-ge v4, v0, :cond_71

    .line 331
    invoke-virtual {v3, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;

    if-eqz v9, :cond_56

    .line 333
    iput v1, v9, Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;->status:I

    .line 334
    invoke-direct {p0, v4, v9}, Lcom/android/internal/telephony/uicc/PinStorage;->savePinInformation(ILcom/android/internal/telephony/nano/StoredPinProto$StoredPin;)Z

    move-result v9

    if-nez v9, :cond_53

    goto :goto_72

    :cond_53
    add-int/lit8 v6, v6, 0x1

    goto :goto_6e

    .line 339
    :cond_56
    sget-object v9, Lcom/android/internal/telephony/uicc/IccCardStatus$PinState;->PINSTATE_ENABLED_VERIFIED:Lcom/android/internal/telephony/uicc/IccCardStatus$PinState;

    invoke-direct {p0, v4, v9}, Lcom/android/internal/telephony/uicc/PinStorage;->isPinState(ILcom/android/internal/telephony/uicc/IccCardStatus$PinState;)Z

    move-result v9

    if-eqz v9, :cond_6e

    .line 342
    const-string v7, "Slot %d requires PIN and is not cached"

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    invoke-static {v7, v9}, Lcom/android/internal/telephony/uicc/PinStorage;->loge(Ljava/lang/String;[Ljava/lang/Object;)V

    add-int/lit8 v8, v8, 0x1

    move v7, v5

    :cond_6e
    :goto_6e
    add-int/lit8 v4, v4, 0x1

    goto :goto_40

    :cond_71
    move v1, v7

    :goto_72
    if-eqz p1, :cond_80

    .line 349
    invoke-virtual {p1}, Landroid/os/WorkSource;->size()I

    move-result v0

    if-nez v0, :cond_7b

    goto :goto_80

    .line 350
    :cond_7b
    invoke-virtual {p1, v2}, Landroid/os/WorkSource;->getPackageName(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_82

    :cond_80
    :goto_80
    const-string p1, ""

    :goto_82
    const/16 v0, 0x150

    if-nez v1, :cond_98

    .line 352
    const-string v2, "prepareUnattendedReboot - Stored %d PINs"

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/android/internal/telephony/uicc/PinStorage;->logd(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v2, 0x4

    .line 353
    invoke-static {v0, v2, v6, p1}, Lcom/android/internal/telephony/TelephonyStatsLog;->write(IIILjava/lang/String;)V

    goto :goto_ab

    :cond_98
    if-ne v1, v5, :cond_ab

    .line 357
    const-string v2, "prepareUnattendedReboot - Required %d PINs after reboot"

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/android/internal/telephony/uicc/PinStorage;->logd(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v2, 0x5

    .line 358
    invoke-static {v0, v2, v8, p1}, Lcom/android/internal/telephony/TelephonyStatsLog;->write(IIILjava/lang/String;)V

    .line 364
    :cond_ab
    :goto_ab
    invoke-direct {p0, v6}, Lcom/android/internal/telephony/uicc/PinStorage;->saveNumberOfCachedPins(I)I
    :try_end_ae
    .catchall {:try_start_1d .. :try_end_ae} :catchall_10

    .line 366
    monitor-exit p0

    return v1

    :goto_b0
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist storePin(Ljava/lang/String;I)V
    .registers 6

    monitor-enter p0

    .line 223
    :try_start_1
    invoke-direct {p0, p2}, Lcom/android/internal/telephony/uicc/PinStorage;->getIccid(I)Ljava/lang/String;

    move-result-object v0

    .line 225
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/uicc/PinStorage;->validatePin(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4f

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/uicc/PinStorage;->validateIccid(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4f

    invoke-direct {p0, p2}, Lcom/android/internal/telephony/uicc/PinStorage;->validateSlotId(I)Z

    move-result v1

    if-nez v1, :cond_18

    goto :goto_4f

    .line 231
    :cond_18
    invoke-direct {p0, p2}, Lcom/android/internal/telephony/uicc/PinStorage;->isCacheAllowed(I)Z

    move-result v1

    if-nez v1, :cond_2f

    .line 232
    const-string p1, "storePin[%d]: caching it not allowed"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/android/internal/telephony/uicc/PinStorage;->logd(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_2b
    .catchall {:try_start_1 .. :try_end_2b} :catchall_2d

    .line 233
    monitor-exit p0

    return-void

    :catchall_2d
    move-exception p1

    goto :goto_61

    .line 236
    :cond_2f
    :try_start_2f
    const-string v1, "storePin[%d]"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/android/internal/telephony/uicc/PinStorage;->logd(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 238
    new-instance v1, Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;

    invoke-direct {v1}, Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;-><init>()V

    .line 239
    iput-object v0, v1, Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;->iccid:Ljava/lang/String;

    .line 240
    iput-object p1, v1, Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;->pin:Ljava/lang/String;

    .line 241
    iput p2, v1, Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;->slotId:I

    const/4 p1, 0x1

    .line 242
    iput p1, v1, Lcom/android/internal/telephony/nano/StoredPinProto$StoredPin;->status:I

    .line 244
    invoke-direct {p0, p2, v1}, Lcom/android/internal/telephony/uicc/PinStorage;->savePinInformation(ILcom/android/internal/telephony/nano/StoredPinProto$StoredPin;)Z
    :try_end_4d
    .catchall {:try_start_2f .. :try_end_4d} :catchall_2d

    .line 245
    monitor-exit p0

    return-void

    .line 227
    :cond_4f
    :goto_4f
    :try_start_4f
    const-string p1, "storePin[%d] - Invalid PIN, slotId or ICCID"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/android/internal/telephony/uicc/PinStorage;->loge(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 228
    invoke-virtual {p0, p2}, Lcom/android/internal/telephony/uicc/PinStorage;->clearPin(I)V
    :try_end_5f
    .catchall {:try_start_4f .. :try_end_5f} :catchall_2d

    .line 229
    monitor-exit p0

    return-void

    :goto_61
    monitor-exit p0

    throw p1
.end method
