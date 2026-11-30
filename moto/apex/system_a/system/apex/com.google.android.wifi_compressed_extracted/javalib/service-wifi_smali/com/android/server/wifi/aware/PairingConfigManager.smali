.class public Lcom/android/server/wifi/aware/PairingConfigManager;
.super Ljava/lang/Object;
.source "PairingConfigManager.java"


# static fields
.field public static final NIR:[B


# instance fields
.field private final mAliasToNikMap:Ljava/util/Map;

.field private final mAliasToSecurityInfoMap:Ljava/util/Map;

.field private final mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

.field private mHasNewDataToSerialize:Z

.field private final mPackageNameToNikMap:Ljava/util/Map;

.field private final mPerAppPairedAliasMap:Ljava/util/Map;

.field private final mWifiInjector:Lcom/android/server/wifi/WifiInjector;


# direct methods
.method public static synthetic $r8$lambda$qjw2Ny468kPZ3smVWlh12Byb7pg(Ljava/lang/String;)Ljava/util/Set;
    .registers 1

    .line 224
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x3

    .line 56
    new-array v0, v0, [B

    fill-array-data v0, :array_a

    sput-object v0, Lcom/android/server/wifi/aware/PairingConfigManager;->NIR:[B

    return-void

    nop

    :array_a
    .array-data 1
        0x4et
        0x49t
        0x52t
    .end array-data
.end method

.method public constructor <init>(Lcom/android/server/wifi/WifiInjector;)V
    .registers 3

    .line 124
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 115
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/aware/PairingConfigManager;->mPackageNameToNikMap:Ljava/util/Map;

    .line 116
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/aware/PairingConfigManager;->mPerAppPairedAliasMap:Ljava/util/Map;

    .line 117
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/aware/PairingConfigManager;->mAliasToNikMap:Ljava/util/Map;

    .line 118
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/aware/PairingConfigManager;->mAliasToSecurityInfoMap:Ljava/util/Map;

    const/4 v0, 0x0

    .line 121
    iput-boolean v0, p0, Lcom/android/server/wifi/aware/PairingConfigManager;->mHasNewDataToSerialize:Z

    .line 125
    iput-object p1, p0, Lcom/android/server/wifi/aware/PairingConfigManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 126
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getDeviceConfigFacade()Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/DeviceConfigFacade;->getFeatureFlags()Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/aware/PairingConfigManager;->mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    return-void
.end method

.method private checkMatchAlias(Ljava/lang/String;[B[B[B)Z
    .registers 7

    .line 187
    iget-object p0, p0, Lcom/android/server/wifi/aware/PairingConfigManager;->mAliasToNikMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    const/4 p1, 0x0

    if-nez p0, :cond_c

    return p1

    .line 189
    :cond_c
    new-instance v0, Ljavax/crypto/spec/SecretKeySpec;

    const-string v1, "HmacSHA256"

    invoke-direct {v0, p0, v1}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    .line 192
    :try_start_13
    invoke-static {v1}, Ljavax/crypto/Mac;->getInstance(Ljava/lang/String;)Ljavax/crypto/Mac;

    move-result-object p0

    .line 193
    invoke-virtual {p0, v0}, Ljavax/crypto/Mac;->init(Ljava/security/Key;)V

    .line 194
    sget-object v0, Lcom/android/server/wifi/aware/PairingConfigManager;->NIR:[B

    invoke-virtual {p0, v0}, Ljavax/crypto/Mac;->update([B)V

    .line 195
    invoke-virtual {p0, p4}, Ljavax/crypto/Mac;->update([B)V

    .line 196
    invoke-virtual {p0, p2}, Ljavax/crypto/Mac;->update([B)V

    .line 197
    invoke-virtual {p0}, Ljavax/crypto/Mac;->doFinal()[B

    move-result-object p0

    const/16 p2, 0x8

    invoke-static {p0, p2}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p0

    .line 198
    invoke-static {p3, p0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0
    :try_end_33
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_13 .. :try_end_33} :catch_37
    .catch Ljava/security/InvalidKeyException; {:try_start_13 .. :try_end_33} :catch_37

    if-eqz p0, :cond_3f

    const/4 p0, 0x1

    return p0

    :catch_37
    move-exception p0

    .line 203
    const-string p2, "AwarePairingManager"

    const-string p3, "Unexpected exception caught in getPairedDeviceAlias"

    invoke-static {p2, p3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_3f
    return p1
.end method

.method private createRandomNik()[B
    .registers 5

    .line 144
    new-instance p0, Ljava/security/SecureRandom;

    invoke-direct {p0}, Ljava/security/SecureRandom;-><init>()V

    .line 145
    invoke-virtual {p0}, Ljava/util/Random;->nextLong()J

    move-result-wide v0

    .line 146
    invoke-virtual {p0}, Ljava/util/Random;->nextLong()J

    move-result-wide v2

    const/16 p0, 0x10

    .line 147
    invoke-static {p0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 148
    invoke-virtual {p0, v0, v1}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 149
    invoke-virtual {p0, v2, v3}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 150
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    return-object p0
.end method

.method private saveToStore()V
    .registers 1

    .line 0
    return-void
.end method


# virtual methods
.method public addPairedDeviceSecurityAssociation(Ljava/lang/String;Ljava/lang/String;Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;)V
    .registers 6

    if-nez p3, :cond_3

    return-void

    .line 223
    :cond_3
    iget-object v0, p0, Lcom/android/server/wifi/aware/PairingConfigManager;->mPerAppPairedAliasMap:Ljava/util/Map;

    new-instance v1, Lcom/android/server/wifi/aware/PairingConfigManager$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/android/server/wifi/aware/PairingConfigManager$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    .line 225
    invoke-interface {p1, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 226
    iget-object p1, p0, Lcom/android/server/wifi/aware/PairingConfigManager;->mAliasToNikMap:Ljava/util/Map;

    iget-object v0, p3, Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;->mPeerNik:[B

    invoke-interface {p1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 227
    iget-object p1, p0, Lcom/android/server/wifi/aware/PairingConfigManager;->mAliasToSecurityInfoMap:Ljava/util/Map;

    invoke-interface {p1, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x1

    .line 228
    iput-boolean p1, p0, Lcom/android/server/wifi/aware/PairingConfigManager;->mHasNewDataToSerialize:Z

    .line 229
    invoke-direct {p0}, Lcom/android/server/wifi/aware/PairingConfigManager;->saveToStore()V

    return-void
.end method

.method public getAllPairedDevices(Ljava/lang/String;)Ljava/util/List;
    .registers 2

    .line 267
    iget-object p0, p0, Lcom/android/server/wifi/aware/PairingConfigManager;->mPerAppPairedAliasMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    if-nez p0, :cond_d

    .line 269
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    .line 271
    :cond_d
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p1
.end method

.method public getNikForCallingPackage(Ljava/lang/String;)[B
    .registers 4

    .line 159
    iget-object v0, p0, Lcom/android/server/wifi/aware/PairingConfigManager;->mPackageNameToNikMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 160
    iget-object p0, p0, Lcom/android/server/wifi/aware/PairingConfigManager;->mPackageNameToNikMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0

    .line 163
    :cond_11
    invoke-direct {p0}, Lcom/android/server/wifi/aware/PairingConfigManager;->createRandomNik()[B

    move-result-object v0

    .line 164
    iget-object v1, p0, Lcom/android/server/wifi/aware/PairingConfigManager;->mPackageNameToNikMap:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x1

    .line 165
    iput-boolean p1, p0, Lcom/android/server/wifi/aware/PairingConfigManager;->mHasNewDataToSerialize:Z

    .line 166
    invoke-direct {p0}, Lcom/android/server/wifi/aware/PairingConfigManager;->saveToStore()V

    return-object v0
.end method

.method public getPairedDeviceAlias(Ljava/lang/String;[B[B[B)Ljava/lang/String;
    .registers 8

    .line 174
    iget-object v0, p0, Lcom/android/server/wifi/aware/PairingConfigManager;->mPerAppPairedAliasMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    const/4 v0, 0x0

    if-nez p1, :cond_c

    return-object v0

    .line 178
    :cond_c
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_10
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 179
    invoke-direct {p0, v1, p2, p3, p4}, Lcom/android/server/wifi/aware/PairingConfigManager;->checkMatchAlias(Ljava/lang/String;[B[B[B)Z

    move-result v2

    if-eqz v2, :cond_10

    return-object v1

    :cond_23
    return-object v0
.end method

.method public getSecurityInfoPairedDevice(Ljava/lang/String;)Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;
    .registers 2

    .line 212
    iget-object p0, p0, Lcom/android/server/wifi/aware/PairingConfigManager;->mAliasToSecurityInfoMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;

    return-object p0
.end method

.method public removePackage(Ljava/lang/String;)V
    .registers 4

    .line 236
    iget-object v0, p0, Lcom/android/server/wifi/aware/PairingConfigManager;->mPackageNameToNikMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 239
    :cond_9
    iget-object v0, p0, Lcom/android/server/wifi/aware/PairingConfigManager;->mPerAppPairedAliasMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    if-eqz p1, :cond_2e

    .line 241
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_17
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 242
    iget-object v1, p0, Lcom/android/server/wifi/aware/PairingConfigManager;->mAliasToNikMap:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 243
    iget-object v1, p0, Lcom/android/server/wifi/aware/PairingConfigManager;->mAliasToSecurityInfoMap:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_17

    :cond_2e
    const/4 p1, 0x1

    .line 246
    iput-boolean p1, p0, Lcom/android/server/wifi/aware/PairingConfigManager;->mHasNewDataToSerialize:Z

    .line 247
    invoke-direct {p0}, Lcom/android/server/wifi/aware/PairingConfigManager;->saveToStore()V

    return-void
.end method

.method public removePairedDevice(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 254
    iget-object v0, p0, Lcom/android/server/wifi/aware/PairingConfigManager;->mAliasToNikMap:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 255
    iget-object v0, p0, Lcom/android/server/wifi/aware/PairingConfigManager;->mAliasToSecurityInfoMap:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 256
    iget-object v0, p0, Lcom/android/server/wifi/aware/PairingConfigManager;->mPerAppPairedAliasMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 257
    iget-object v0, p0, Lcom/android/server/wifi/aware/PairingConfigManager;->mPerAppPairedAliasMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    invoke-interface {p1, p2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :cond_1d
    const/4 p1, 0x1

    .line 259
    iput-boolean p1, p0, Lcom/android/server/wifi/aware/PairingConfigManager;->mHasNewDataToSerialize:Z

    .line 260
    invoke-direct {p0}, Lcom/android/server/wifi/aware/PairingConfigManager;->saveToStore()V

    return-void
.end method
