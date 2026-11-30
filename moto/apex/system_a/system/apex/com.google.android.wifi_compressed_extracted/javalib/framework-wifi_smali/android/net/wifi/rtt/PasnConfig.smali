.class public final Landroid/net/wifi/rtt/PasnConfig;
.super Ljava/lang/Object;
.source "PasnConfig.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/wifi/rtt/PasnConfig$Builder;,
        Landroid/net/wifi/rtt/PasnConfig$Cipher;,
        Landroid/net/wifi/rtt/PasnConfig$AkmType;
    }
.end annotation


# static fields
.field public static final whitelist AKM_FILS_EAP_SHA256:I = 0x40

.field public static final whitelist AKM_FILS_EAP_SHA384:I = 0x80

.field public static final whitelist AKM_FT_EAP_SHA256:I = 0x4

.field public static final whitelist AKM_FT_EAP_SHA384:I = 0x10

.field public static final whitelist AKM_FT_PSK_SHA256:I = 0x8

.field public static final whitelist AKM_FT_PSK_SHA384:I = 0x20

.field public static final whitelist AKM_NONE:I = 0x0

.field public static final whitelist AKM_PASN:I = 0x1

.field public static final whitelist AKM_SAE:I = 0x2

.field public static final whitelist CIPHER_CCMP_128:I = 0x1

.field public static final whitelist CIPHER_CCMP_256:I = 0x2

.field public static final whitelist CIPHER_GCMP_128:I = 0x4

.field public static final whitelist CIPHER_GCMP_256:I = 0x8

.field public static final whitelist CIPHER_NONE:I

.field public static final whitelist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/net/wifi/rtt/PasnConfig;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist sStringToAkm:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist sStringToCipher:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mBaseAkms:I

.field private final blacklist mCiphers:I

.field private final blacklist mPasnComebackCookie:[B

.field private blacklist mPassword:Ljava/lang/String;

.field private final blacklist mPmk:[B

.field private final blacklist mProximityDetectionSeekerDeviceIdentityKey:[B

.field private final blacklist mWifiSsid:Landroid/net/wifi/WifiSsid;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 9

    .line 122
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Landroid/net/wifi/rtt/PasnConfig;->sStringToAkm:Ljava/util/Map;

    .line 125
    sget-object v0, Landroid/net/wifi/rtt/PasnConfig;->sStringToAkm:Ljava/util/Map;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "None"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 126
    sget-object v0, Landroid/net/wifi/rtt/PasnConfig;->sStringToAkm:Ljava/util/Map;

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "PASN"

    invoke-interface {v0, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 127
    sget-object v0, Landroid/net/wifi/rtt/PasnConfig;->sStringToAkm:Ljava/util/Map;

    const/4 v4, 0x2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "SAE"

    invoke-interface {v0, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 128
    sget-object v0, Landroid/net/wifi/rtt/PasnConfig;->sStringToAkm:Ljava/util/Map;

    const/16 v5, 0x40

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const-string v6, "EAP-FILS-SHA256"

    invoke-interface {v0, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 129
    sget-object v0, Landroid/net/wifi/rtt/PasnConfig;->sStringToAkm:Ljava/util/Map;

    const/16 v5, 0x80

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const-string v6, "EAP-FILS-SHA384"

    invoke-interface {v0, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 130
    sget-object v0, Landroid/net/wifi/rtt/PasnConfig;->sStringToAkm:Ljava/util/Map;

    const/4 v5, 0x4

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const-string v6, "FT/EAP"

    invoke-interface {v0, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 131
    sget-object v0, Landroid/net/wifi/rtt/PasnConfig;->sStringToAkm:Ljava/util/Map;

    const/16 v6, 0x8

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v7, "FT/PSK"

    invoke-interface {v0, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 132
    sget-object v0, Landroid/net/wifi/rtt/PasnConfig;->sStringToAkm:Ljava/util/Map;

    const/16 v7, 0x10

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const-string v8, "EAP-FT-SHA384"

    invoke-interface {v0, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 133
    sget-object v0, Landroid/net/wifi/rtt/PasnConfig;->sStringToAkm:Ljava/util/Map;

    const/16 v7, 0x20

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const-string v8, "FT/PSK-SHA384"

    invoke-interface {v0, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 173
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Landroid/net/wifi/rtt/PasnConfig;->sStringToCipher:Ljava/util/Map;

    .line 176
    sget-object v0, Landroid/net/wifi/rtt/PasnConfig;->sStringToCipher:Ljava/util/Map;

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 177
    sget-object v0, Landroid/net/wifi/rtt/PasnConfig;->sStringToCipher:Ljava/util/Map;

    const-string v1, "CCMP-128"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 178
    sget-object v0, Landroid/net/wifi/rtt/PasnConfig;->sStringToCipher:Ljava/util/Map;

    const-string v1, "CCMP-256"

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 179
    sget-object v0, Landroid/net/wifi/rtt/PasnConfig;->sStringToCipher:Ljava/util/Map;

    const-string v1, "GCMP-128"

    invoke-interface {v0, v1, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 180
    sget-object v0, Landroid/net/wifi/rtt/PasnConfig;->sStringToCipher:Ljava/util/Map;

    const-string v1, "GCMP-256"

    invoke-interface {v0, v1, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 287
    new-instance v0, Landroid/net/wifi/rtt/PasnConfig$1;

    invoke-direct {v0}, Landroid/net/wifi/rtt/PasnConfig$1;-><init>()V

    sput-object v0, Landroid/net/wifi/rtt/PasnConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/net/wifi/rtt/PasnConfig$Builder;)V
    .registers 3
    .param p1, "builder"    # Landroid/net/wifi/rtt/PasnConfig$Builder;

    .line 349
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 350
    invoke-static {p1}, Landroid/net/wifi/rtt/PasnConfig$Builder;->-$$Nest$fgetmBaseAkms(Landroid/net/wifi/rtt/PasnConfig$Builder;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/PasnConfig;->mBaseAkms:I

    .line 351
    invoke-static {p1}, Landroid/net/wifi/rtt/PasnConfig$Builder;->-$$Nest$fgetmCiphers(Landroid/net/wifi/rtt/PasnConfig$Builder;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/PasnConfig;->mCiphers:I

    .line 352
    invoke-static {p1}, Landroid/net/wifi/rtt/PasnConfig$Builder;->-$$Nest$fgetmPassword(Landroid/net/wifi/rtt/PasnConfig$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/net/wifi/rtt/PasnConfig;->mPassword:Ljava/lang/String;

    .line 353
    invoke-static {p1}, Landroid/net/wifi/rtt/PasnConfig$Builder;->-$$Nest$fgetmWifiSsid(Landroid/net/wifi/rtt/PasnConfig$Builder;)Landroid/net/wifi/WifiSsid;

    move-result-object v0

    iput-object v0, p0, Landroid/net/wifi/rtt/PasnConfig;->mWifiSsid:Landroid/net/wifi/WifiSsid;

    .line 354
    iget-object v0, p1, Landroid/net/wifi/rtt/PasnConfig$Builder;->mPasnComebackCookie:[B

    iput-object v0, p0, Landroid/net/wifi/rtt/PasnConfig;->mPasnComebackCookie:[B

    .line 355
    invoke-static {p1}, Landroid/net/wifi/rtt/PasnConfig$Builder;->-$$Nest$fgetmProximityDetectionSeekerDeviceIdentityKey(Landroid/net/wifi/rtt/PasnConfig$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Landroid/net/wifi/rtt/PasnConfig;->mProximityDetectionSeekerDeviceIdentityKey:[B

    .line 357
    invoke-static {p1}, Landroid/net/wifi/rtt/PasnConfig$Builder;->-$$Nest$fgetmPmk(Landroid/net/wifi/rtt/PasnConfig$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Landroid/net/wifi/rtt/PasnConfig;->mPmk:[B

    .line 358
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/net/wifi/rtt/PasnConfig$Builder;Landroid/net/wifi/rtt/PasnConfig-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/net/wifi/rtt/PasnConfig;-><init>(Landroid/net/wifi/rtt/PasnConfig$Builder;)V

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 276
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 277
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/PasnConfig;->mBaseAkms:I

    .line 278
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/PasnConfig;->mCiphers:I

    .line 279
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/net/wifi/rtt/PasnConfig;->mPassword:Ljava/lang/String;

    .line 280
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-eqz v0, :cond_2a

    const-class v0, Landroid/net/wifi/WifiSsid;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/net/wifi/WifiSsid;

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiSsid;

    goto :goto_36

    .line 281
    :cond_2a
    const-class v0, Landroid/net/wifi/WifiSsid;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiSsid;

    :goto_36
    iput-object v0, p0, Landroid/net/wifi/rtt/PasnConfig;->mWifiSsid:Landroid/net/wifi/WifiSsid;

    .line 282
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Landroid/net/wifi/rtt/PasnConfig;->mPasnComebackCookie:[B

    .line 283
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Landroid/net/wifi/rtt/PasnConfig;->mProximityDetectionSeekerDeviceIdentityKey:[B

    .line 284
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Landroid/net/wifi/rtt/PasnConfig;->mPmk:[B

    .line 285
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/net/wifi/rtt/PasnConfig-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/net/wifi/rtt/PasnConfig;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public static blacklist getBaseAkmsFromCapabilities(Ljava/lang/String;)I
    .registers 5
    .param p0, "capabilities"    # Ljava/lang/String;

    .line 322
    const/4 v0, 0x0

    .line 323
    .local v0, "akms":I
    if-nez p0, :cond_4

    return v0

    .line 324
    :cond_4
    sget-object v1, Landroid/net/wifi/rtt/PasnConfig;->sStringToAkm:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 325
    .local v2, "akm":Ljava/lang/String;
    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2d

    .line 326
    sget-object v3, Landroid/net/wifi/rtt/PasnConfig;->sStringToAkm:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    or-int/2addr v0, v3

    .line 328
    .end local v2    # "akm":Ljava/lang/String;
    :cond_2d
    goto :goto_e

    .line 329
    :cond_2e
    return v0
.end method

.method public static blacklist getCiphersFromCapabilities(Ljava/lang/String;)I
    .registers 5
    .param p0, "capabilities"    # Ljava/lang/String;

    .line 339
    const/4 v0, 0x0

    .line 340
    .local v0, "ciphers":I
    if-nez p0, :cond_4

    return v0

    .line 341
    :cond_4
    sget-object v1, Landroid/net/wifi/rtt/PasnConfig;->sStringToCipher:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 342
    .local v2, "cipher":Ljava/lang/String;
    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2d

    .line 343
    sget-object v3, Landroid/net/wifi/rtt/PasnConfig;->sStringToCipher:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    or-int/2addr v0, v3

    .line 345
    .end local v2    # "cipher":Ljava/lang/String;
    :cond_2d
    goto :goto_e

    .line 346
    :cond_2e
    return v0
.end method

.method public static blacklist isAkmRequiresPassword(I)Z
    .registers 2
    .param p0, "akms"    # I

    .line 364
    and-int/lit8 v0, p0, 0x2

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 301
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 560
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 561
    :cond_4
    instance-of v1, p1, Landroid/net/wifi/rtt/PasnConfig;

    const/4 v2, 0x0

    if-eqz v1, :cond_4d

    move-object v1, p1

    check-cast v1, Landroid/net/wifi/rtt/PasnConfig;

    .line 562
    .local v1, "that":Landroid/net/wifi/rtt/PasnConfig;
    iget v3, p0, Landroid/net/wifi/rtt/PasnConfig;->mBaseAkms:I

    iget v4, v1, Landroid/net/wifi/rtt/PasnConfig;->mBaseAkms:I

    if-ne v3, v4, :cond_4b

    iget v3, p0, Landroid/net/wifi/rtt/PasnConfig;->mCiphers:I

    iget v4, v1, Landroid/net/wifi/rtt/PasnConfig;->mCiphers:I

    if-ne v3, v4, :cond_4b

    iget-object v3, p0, Landroid/net/wifi/rtt/PasnConfig;->mPassword:Ljava/lang/String;

    iget-object v4, v1, Landroid/net/wifi/rtt/PasnConfig;->mPassword:Ljava/lang/String;

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4b

    iget-object v3, p0, Landroid/net/wifi/rtt/PasnConfig;->mWifiSsid:Landroid/net/wifi/WifiSsid;

    iget-object v4, v1, Landroid/net/wifi/rtt/PasnConfig;->mWifiSsid:Landroid/net/wifi/WifiSsid;

    .line 563
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4b

    iget-object v3, p0, Landroid/net/wifi/rtt/PasnConfig;->mPasnComebackCookie:[B

    iget-object v4, v1, Landroid/net/wifi/rtt/PasnConfig;->mPasnComebackCookie:[B

    .line 564
    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_4b

    iget-object v3, p0, Landroid/net/wifi/rtt/PasnConfig;->mProximityDetectionSeekerDeviceIdentityKey:[B

    iget-object v4, v1, Landroid/net/wifi/rtt/PasnConfig;->mProximityDetectionSeekerDeviceIdentityKey:[B

    .line 565
    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_4b

    iget-object v3, p0, Landroid/net/wifi/rtt/PasnConfig;->mPmk:[B

    iget-object v4, v1, Landroid/net/wifi/rtt/PasnConfig;->mPmk:[B

    .line 567
    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_4b

    goto :goto_4c

    :cond_4b
    move v0, v2

    .line 562
    :goto_4c
    return v0

    .line 561
    .end local v1    # "that":Landroid/net/wifi/rtt/PasnConfig;
    :cond_4d
    return v2
.end method

.method public whitelist getBaseAkms()I
    .registers 2

    .line 197
    iget v0, p0, Landroid/net/wifi/rtt/PasnConfig;->mBaseAkms:I

    return v0
.end method

.method public whitelist getCiphers()I
    .registers 2

    .line 204
    iget v0, p0, Landroid/net/wifi/rtt/PasnConfig;->mCiphers:I

    return v0
.end method

.method public whitelist getPasnComebackCookie()[B
    .registers 2

    .line 240
    iget-object v0, p0, Landroid/net/wifi/rtt/PasnConfig;->mPasnComebackCookie:[B

    return-object v0
.end method

.method public whitelist getPassword()Ljava/lang/String;
    .registers 2

    .line 214
    iget-object v0, p0, Landroid/net/wifi/rtt/PasnConfig;->mPassword:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getPmk()[B
    .registers 2

    .line 269
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 272
    iget-object v0, p0, Landroid/net/wifi/rtt/PasnConfig;->mPmk:[B

    return-object v0

    .line 270
    :cond_9
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public blacklist getProximityDetectionSeekerDeviceIdentityKey()[B
    .registers 2

    .line 252
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 255
    iget-object v0, p0, Landroid/net/wifi/rtt/PasnConfig;->mProximityDetectionSeekerDeviceIdentityKey:[B

    return-object v0

    .line 253
    :cond_9
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist getWifiSsid()Landroid/net/wifi/WifiSsid;
    .registers 2

    .line 232
    iget-object v0, p0, Landroid/net/wifi/rtt/PasnConfig;->mWifiSsid:Landroid/net/wifi/WifiSsid;

    return-object v0
.end method

.method public whitelist test-api hashCode()I
    .registers 5

    .line 572
    iget v0, p0, Landroid/net/wifi/rtt/PasnConfig;->mBaseAkms:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/rtt/PasnConfig;->mCiphers:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Landroid/net/wifi/rtt/PasnConfig;->mPassword:Ljava/lang/String;

    iget-object v3, p0, Landroid/net/wifi/rtt/PasnConfig;->mWifiSsid:Landroid/net/wifi/WifiSsid;

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    .line 573
    .local v0, "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Landroid/net/wifi/rtt/PasnConfig;->mPasnComebackCookie:[B

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([B)I

    move-result v2

    add-int/2addr v1, v2

    .line 574
    .end local v0    # "result":I
    .local v1, "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Landroid/net/wifi/rtt/PasnConfig;->mProximityDetectionSeekerDeviceIdentityKey:[B

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([B)I

    move-result v2

    add-int/2addr v0, v2

    .line 575
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Landroid/net/wifi/rtt/PasnConfig;->mPmk:[B

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([B)I

    move-result v2

    add-int/2addr v1, v2

    .line 576
    .end local v0    # "result":I
    .restart local v1    # "result":I
    return v1
.end method

.method public blacklist setPassword(Ljava/lang/String;)V
    .registers 2
    .param p1, "password"    # Ljava/lang/String;

    .line 221
    iput-object p1, p0, Landroid/net/wifi/rtt/PasnConfig;->mPassword:Ljava/lang/String;

    .line 222
    return-void
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 6

    .line 581
    iget-object v0, p0, Landroid/net/wifi/rtt/PasnConfig;->mPassword:Ljava/lang/String;

    const-string v1, "null"

    if-eqz v0, :cond_9

    const-string v0, "*"

    goto :goto_a

    :cond_9
    move-object v0, v1

    .line 583
    .local v0, "password":Ljava/lang/String;
    :goto_a
    iget-object v2, p0, Landroid/net/wifi/rtt/PasnConfig;->mProximityDetectionSeekerDeviceIdentityKey:[B

    if-eqz v2, :cond_11

    const-string v2, "[SeekerDevIK]"

    goto :goto_12

    :cond_11
    move-object v2, v1

    .line 584
    .local v2, "seekerDevIK":Ljava/lang/String;
    :goto_12
    iget-object v3, p0, Landroid/net/wifi/rtt/PasnConfig;->mPmk:[B

    if-eqz v3, :cond_18

    const-string v1, "[pmk]"

    .line 585
    .local v1, "pmk":Ljava/lang/String;
    :cond_18
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "PasnConfig{mBaseAkms="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Landroid/net/wifi/rtt/PasnConfig;->mBaseAkms:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", mCiphers="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Landroid/net/wifi/rtt/PasnConfig;->mCiphers:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", mPassword=\'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0x27

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", mWifiSsid="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Landroid/net/wifi/rtt/PasnConfig;->mWifiSsid:Landroid/net/wifi/WifiSsid;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", mPasnComebackCookie="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Landroid/net/wifi/rtt/PasnConfig;->mPasnComebackCookie:[B

    .line 587
    invoke-static {v4}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", seekerDeviceIdentityKey="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", mPmk="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0x7d

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 585
    return-object v3
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 306
    iget v0, p0, Landroid/net/wifi/rtt/PasnConfig;->mBaseAkms:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 307
    iget v0, p0, Landroid/net/wifi/rtt/PasnConfig;->mCiphers:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 308
    iget-object v0, p0, Landroid/net/wifi/rtt/PasnConfig;->mPassword:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 309
    iget-object v0, p0, Landroid/net/wifi/rtt/PasnConfig;->mWifiSsid:Landroid/net/wifi/WifiSsid;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 310
    iget-object v0, p0, Landroid/net/wifi/rtt/PasnConfig;->mPasnComebackCookie:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 311
    iget-object v0, p0, Landroid/net/wifi/rtt/PasnConfig;->mProximityDetectionSeekerDeviceIdentityKey:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 312
    iget-object v0, p0, Landroid/net/wifi/rtt/PasnConfig;->mPmk:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 313
    return-void
.end method
