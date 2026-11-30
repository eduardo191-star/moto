.class public Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;
.super Ljava/lang/Object;
.source "ApnSettingsPolicy.java"


# static fields
.field private static final APN_TYPE_INT_MAP:Ljava/util/Map;

.field private static final CONTENT_URI:Landroid/net/Uri;

.field private static final PREFERAPN_URI:Landroid/net/Uri;

.field private static final TAG:Ljava/lang/String;

.field private static final sProjection:[Ljava/lang/String;


# instance fields
.field private mAction:Ljava/util/Map;

.field private mApnToRemove:Ljava/util/List;

.field private final mContext:Landroid/content/Context;

.field private final mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;


# direct methods
.method public static synthetic $r8$lambda$E-UiJ0mcBh5Hl47LrHjYpFxwSCM(Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;Landroid/os/Bundle;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->checkData(Landroid/os/Bundle;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$HHjzFQqcT_PAqC0X2IQvXPQrK-U(Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->remove(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$XdpDdoZdYlmnLMEAg0LY3eGdVWY(Ljava/lang/String;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->lambda$stringToSparseArray$4(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$ZldVwlFcrhF-H64H7HOXsd-0Wrs(Ljava/lang/String;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->lambda$stringToMap$0(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$cBdn64zL2zBHb9ZcBXAV4Fnd5pQ([Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->lambda$stringToMap$3([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$iYoAJ4G4WObNaWSEVYtbcXE_mEg(Landroid/util/SparseArray;[Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->lambda$stringToSparseArray$6(Landroid/util/SparseArray;[Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$nYYzKDat2e1VW1N0CQwIm4jErEo([Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->lambda$stringToMap$2([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$oulfCPrJbiYwpINrziPjiY7-3l8(Ljava/lang/String;)[Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->lambda$stringToMap$1(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$t13GPMAfXmiy_HyyeV_PIZdjYrA(Ljava/lang/String;)[Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->lambda$stringToSparseArray$5(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 43

    .line 69
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    sput-object v0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->APN_TYPE_INT_MAP:Ljava/util/Map;

    const/4 v1, 0x1

    .line 70
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "default"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x2

    .line 71
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "mms"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x4

    .line 72
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "supl"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x8

    .line 73
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "dun"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x10

    .line 74
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "hipri"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x20

    .line 75
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "fota"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x40

    .line 76
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "ims"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x80

    .line 77
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "cbs"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x100

    .line 78
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "ia"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x200

    .line 79
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "emergency"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x400

    .line 80
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "mcx"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x800

    .line 81
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "xcap"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x1000

    .line 82
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "vsim"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x2000

    .line 83
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "bip"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    const-string v41, "esim_bootstrap_provisioning"

    const-string v42, "edited"

    const-string v3, "_id"

    const-string v4, "name"

    const-string v5, "apn"

    const-string v6, "proxy"

    const-string v7, "port"

    const-string v8, "user"

    const-string v9, "server"

    const-string v10, "password"

    const-string v11, "mmsc"

    const-string v12, "mcc"

    const-string v13, "mnc"

    const-string v14, "numeric"

    const-string v15, "mmsproxy"

    const-string v16, "mmsport"

    const-string v17, "authtype"

    const-string v18, "type"

    const-string v19, "protocol"

    const-string v20, "roaming_protocol"

    const-string v21, "carrier_enabled"

    const-string v22, "bearer"

    const-string v23, "bearer_bitmask"

    const-string v24, "network_type_bitmask"

    const-string v25, "lingering_network_type_bitmask"

    const-string v26, "mvno_type"

    const-string v27, "mvno_match_data"

    const-string v28, "wait_time"

    const-string v29, "max_conns"

    const-string v30, "max_conns_time"

    const-string v31, "mtu"

    const-string v32, "mtu_v4"

    const-string v33, "mtu_v6"

    const-string v34, "profile_id"

    const-string v35, "apn_set_id"

    const-string v36, "carrier_id"

    const-string v37, "always_on"

    const-string v38, "modem_cognitive"

    const-string v39, "skip_464xlat"

    const-string v40, "infrastructure_bitmask"

    filled-new-array/range {v3 .. v42}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->sProjection:[Ljava/lang/String;

    .line 152
    const-string v0, "content://telephony/carriers/preferapn"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->PREFERAPN_URI:Landroid/net/Uri;

    .line 153
    sget-object v0, Landroid/provider/Telephony$Carriers;->CONTENT_URI:Landroid/net/Uri;

    sput-object v0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->CONTENT_URI:Landroid/net/Uri;

    .line 175
    const-class v0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    .line 185
    invoke-direct {p0, p1, v0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 3

    .line 177
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 178
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    .line 179
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->mContext:Landroid/content/Context;

    .line 180
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->mAction:Ljava/util/Map;

    .line 181
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->mApnToRemove:Ljava/util/List;

    return-void
.end method

.method private add(Landroid/os/Bundle;)V
    .registers 8

    .line 259
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->makeApnSetting(Landroid/os/Bundle;)Landroid/telephony/data/ApnSetting;

    move-result-object v0

    .line 260
    const-string v1, "apn_it_id_key"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 262
    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->toContentValues()Landroid/content/ContentValues;

    move-result-object v0

    .line 263
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->setDefaultValues(Landroid/content/ContentValues;)Landroid/content/ContentValues;

    move-result-object v0

    .line 264
    invoke-direct {p0, p1, v0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->putContentValues(Landroid/os/Bundle;Landroid/content/ContentValues;)Landroid/content/ContentValues;

    move-result-object v0

    .line 266
    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 268
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3

    .line 269
    sget-object v5, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v2, v5, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v0

    .line 270
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    if-eqz v0, :cond_84

    .line 276
    :try_start_2b
    invoke-virtual {v0}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_33
    .catch Ljava/lang/NumberFormatException; {:try_start_2b .. :try_end_33} :catch_6a

    .line 282
    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-object v2, v2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mApnIds:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 283
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mApnHashes:Ljava/util/Map;

    invoke-static {p1}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->deepHashCode(Landroid/os/Bundle;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 284
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "The APN "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " was added with the following ID "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->slogd(Ljava/lang/String;)V

    goto :goto_84

    .line 278
    :catch_6a
    sget-object p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->TAG:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Failded to parse inserted APN id: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 279
    invoke-virtual {v0}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 278
    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_84
    :goto_84
    return-void
.end method

.method private checkData(Landroid/os/Bundle;)Z
    .registers 6

    .line 611
    const-string p0, "apn_name_key"

    invoke-virtual {p1, p0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    const/4 v0, 0x0

    if-eqz p0, :cond_e

    return v0

    .line 614
    :cond_e
    const-string p0, "apn_it_id_key"

    invoke-virtual {p1, p0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1b

    return v0

    .line 617
    :cond_1b
    const-string p0, "apn_entry_name_key"

    invoke-virtual {p1, p0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_28

    return v0

    .line 620
    :cond_28
    const-string p0, "apn_mcc_key"

    invoke-virtual {p1, p0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6d

    .line 621
    invoke-virtual {p1, p0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    const/4 v1, 0x3

    if-eq p0, v1, :cond_40

    goto :goto_6d

    .line 624
    :cond_40
    const-string p0, "apn_mnc_key"

    invoke-virtual {p1, p0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_6d

    .line 625
    invoke-virtual {p1, p0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x2

    if-lt v2, v3, :cond_6d

    .line 626
    invoke-virtual {p1, p0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-le p0, v1, :cond_62

    goto :goto_6d

    .line 629
    :cond_62
    const-string p0, "apn_type_bitmask_key"

    invoke-virtual {p1, p0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_6b

    return v0

    :cond_6b
    const/4 p0, 0x1

    return p0

    :cond_6d
    :goto_6d
    return v0
.end method

.method public static deepHashCode(Landroid/os/Bundle;)I
    .registers 12

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 813
    :cond_4
    invoke-virtual {p0}, Landroid/os/Bundle;->size()I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    new-array v1, v1, [I

    .line 821
    invoke-virtual {p0}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v3

    new-array v4, v0, [Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    .line 822
    invoke-static {v3}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 824
    invoke-static {v3}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v4

    aput v4, v1, v0

    move v4, v0

    .line 825
    :goto_22
    array-length v5, v3

    if-ge v4, v5, :cond_17e

    .line 826
    aget-object v5, v3, v4

    invoke-virtual {p0, v5}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 827
    instance-of v6, v5, Landroid/os/Bundle;

    if-eqz v6, :cond_3c

    add-int/lit8 v6, v2, 0x1

    .line 828
    check-cast v5, Landroid/os/Bundle;

    invoke-static {v5}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->deepHashCode(Landroid/os/Bundle;)I

    move-result v5

    aput v5, v1, v2

    :goto_39
    move v2, v6

    goto/16 :goto_17a

    .line 829
    :cond_3c
    instance-of v6, v5, [I

    if-eqz v6, :cond_4b

    add-int/lit8 v6, v2, 0x1

    .line 830
    check-cast v5, [I

    invoke-static {v5}, Ljava/util/Arrays;->hashCode([I)I

    move-result v5

    aput v5, v1, v2

    goto :goto_39

    .line 831
    :cond_4b
    instance-of v6, v5, [B

    if-eqz v6, :cond_5a

    add-int/lit8 v6, v2, 0x1

    .line 832
    check-cast v5, [B

    invoke-static {v5}, Ljava/util/Arrays;->hashCode([B)I

    move-result v5

    aput v5, v1, v2

    goto :goto_39

    .line 833
    :cond_5a
    instance-of v6, v5, [C

    if-eqz v6, :cond_69

    add-int/lit8 v6, v2, 0x1

    .line 834
    check-cast v5, [C

    invoke-static {v5}, Ljava/util/Arrays;->hashCode([C)I

    move-result v5

    aput v5, v1, v2

    goto :goto_39

    .line 835
    :cond_69
    instance-of v6, v5, [J

    if-eqz v6, :cond_78

    add-int/lit8 v6, v2, 0x1

    .line 836
    check-cast v5, [J

    invoke-static {v5}, Ljava/util/Arrays;->hashCode([J)I

    move-result v5

    aput v5, v1, v2

    goto :goto_39

    .line 837
    :cond_78
    instance-of v6, v5, [F

    if-eqz v6, :cond_87

    add-int/lit8 v6, v2, 0x1

    .line 838
    check-cast v5, [F

    invoke-static {v5}, Ljava/util/Arrays;->hashCode([F)I

    move-result v5

    aput v5, v1, v2

    goto :goto_39

    .line 839
    :cond_87
    instance-of v6, v5, [S

    if-eqz v6, :cond_96

    add-int/lit8 v6, v2, 0x1

    .line 840
    check-cast v5, [S

    invoke-static {v5}, Ljava/util/Arrays;->hashCode([S)I

    move-result v5

    aput v5, v1, v2

    goto :goto_39

    .line 841
    :cond_96
    instance-of v6, v5, [D

    if-eqz v6, :cond_a5

    add-int/lit8 v6, v2, 0x1

    .line 842
    check-cast v5, [D

    invoke-static {v5}, Ljava/util/Arrays;->hashCode([D)I

    move-result v5

    aput v5, v1, v2

    goto :goto_39

    .line 843
    :cond_a5
    instance-of v6, v5, [Z

    if-eqz v6, :cond_b4

    add-int/lit8 v6, v2, 0x1

    .line 844
    check-cast v5, [Z

    invoke-static {v5}, Ljava/util/Arrays;->hashCode([Z)I

    move-result v5

    aput v5, v1, v2

    goto :goto_39

    .line 845
    :cond_b4
    instance-of v6, v5, [Ljava/lang/String;

    if-eqz v6, :cond_c4

    add-int/lit8 v6, v2, 0x1

    .line 847
    check-cast v5, [Ljava/lang/String;

    invoke-static {v5}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v5

    aput v5, v1, v2

    goto/16 :goto_39

    .line 848
    :cond_c4
    instance-of v6, v5, [Ljava/lang/Object;

    if-eqz v6, :cond_f6

    .line 849
    check-cast v5, [Ljava/lang/Object;

    .line 850
    array-length v6, v5

    new-array v6, v6, [I

    move v7, v0

    .line 851
    :goto_ce
    array-length v8, v5

    if-ge v7, v8, :cond_eb

    .line 852
    aget-object v8, v5, v7

    instance-of v9, v8, Landroid/os/Bundle;

    if-eqz v9, :cond_e0

    .line 853
    check-cast v8, Landroid/os/Bundle;

    invoke-static {v8}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->deepHashCode(Landroid/os/Bundle;)I

    move-result v8

    aput v8, v6, v7

    goto :goto_e8

    :cond_e0
    if-eqz v8, :cond_e8

    .line 855
    invoke-virtual {v8}, Ljava/lang/Object;->hashCode()I

    move-result v8

    aput v8, v6, v7

    :cond_e8
    :goto_e8
    add-int/lit8 v7, v7, 0x1

    goto :goto_ce

    :cond_eb
    add-int/lit8 v5, v2, 0x1

    .line 858
    invoke-static {v6}, Ljava/util/Arrays;->hashCode([I)I

    move-result v6

    aput v6, v1, v2

    :goto_f3
    move v2, v5

    goto/16 :goto_17a

    .line 859
    :cond_f6
    instance-of v6, v5, Ljava/util/ArrayList;

    if-eqz v6, :cond_12a

    .line 860
    check-cast v5, Ljava/util/ArrayList;

    .line 861
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v6

    new-array v7, v6, [I

    move v8, v0

    :goto_103
    if-ge v8, v6, :cond_121

    .line 863
    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    .line 864
    instance-of v10, v9, Landroid/os/Bundle;

    if-eqz v10, :cond_116

    .line 865
    check-cast v9, Landroid/os/Bundle;

    invoke-static {v9}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->deepHashCode(Landroid/os/Bundle;)I

    move-result v9

    aput v9, v7, v8

    goto :goto_11e

    :cond_116
    if-eqz v9, :cond_11e

    .line 867
    invoke-virtual {v9}, Ljava/lang/Object;->hashCode()I

    move-result v9

    aput v9, v7, v8

    :cond_11e
    :goto_11e
    add-int/lit8 v8, v8, 0x1

    goto :goto_103

    :cond_121
    add-int/lit8 v5, v2, 0x1

    .line 870
    invoke-static {v7}, Ljava/util/Arrays;->hashCode([I)I

    move-result v6

    aput v6, v1, v2

    goto :goto_f3

    .line 871
    :cond_12a
    instance-of v6, v5, Landroid/util/SparseArray;

    if-eqz v6, :cond_170

    .line 872
    check-cast v5, Landroid/util/SparseArray;

    .line 873
    invoke-virtual {v5}, Landroid/util/SparseArray;->size()I

    move-result v6

    mul-int/lit8 v6, v6, 0x2

    new-array v6, v6, [I

    move v7, v0

    .line 874
    :goto_139
    invoke-virtual {v5}, Landroid/util/SparseArray;->size()I

    move-result v8

    if-ge v7, v8, :cond_167

    mul-int/lit8 v8, v7, 0x2

    .line 875
    invoke-virtual {v5, v7}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v9

    aput v9, v6, v8

    .line 876
    invoke-virtual {v5, v7}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v9

    .line 877
    instance-of v10, v9, Landroid/os/Bundle;

    if-eqz v10, :cond_15a

    add-int/lit8 v8, v8, 0x1

    .line 878
    check-cast v9, Landroid/os/Bundle;

    invoke-static {v9}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->deepHashCode(Landroid/os/Bundle;)I

    move-result v9

    aput v9, v6, v8

    goto :goto_164

    :cond_15a
    if-eqz v9, :cond_164

    add-int/lit8 v8, v8, 0x1

    .line 880
    invoke-virtual {v9}, Ljava/lang/Object;->hashCode()I

    move-result v9

    aput v9, v6, v8

    :cond_164
    :goto_164
    add-int/lit8 v7, v7, 0x1

    goto :goto_139

    :cond_167
    add-int/lit8 v5, v2, 0x1

    .line 883
    invoke-static {v6}, Ljava/util/Arrays;->hashCode([I)I

    move-result v6

    aput v6, v1, v2

    goto :goto_f3

    :cond_170
    add-int/lit8 v6, v2, 0x1

    .line 885
    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    move-result v5

    aput v5, v1, v2

    goto/16 :goto_39

    :goto_17a
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_22

    .line 888
    :cond_17e
    invoke-static {v1}, Ljava/util/Arrays;->hashCode([I)I

    move-result p0

    return p0
.end method

.method private static getApnTypesStringFromBitmask(I)Ljava/lang/String;
    .registers 6

    .line 778
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 779
    sget-object v1, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->APN_TYPE_INT_MAP:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_f
    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_32

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 780
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    and-int/2addr v3, p0

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ne v3, v4, :cond_f

    .line 781
    sget-object v3, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->APN_TYPE_INT_MAP:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_f

    .line 784
    :cond_32
    const-string p0, ","

    invoke-static {p0, v0}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getApns(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)[Landroid/telephony/data/ApnSetting;
    .registers 12

    .line 407
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 409
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v6

    .line 410
    sget-object v1, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->CONTENT_URI:Landroid/net/Uri;

    sget-object v2, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->sProjection:[Ljava/lang/String;

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    .line 411
    invoke-static {v6, v7}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p1, 0x0

    if-eqz p0, :cond_3f

    .line 414
    invoke-interface {p0}, Landroid/database/Cursor;->getCount()I

    move-result p2

    if-gez p2, :cond_22

    return-object p1

    .line 419
    :cond_22
    new-array p1, p2, [Landroid/telephony/data/ApnSetting;

    const/4 p2, 0x0

    .line 423
    :goto_25
    :try_start_25
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result p3

    if-eqz p3, :cond_37

    add-int/lit8 p3, p2, 0x1

    .line 424
    invoke-static {p0}, Landroid/telephony/data/ApnSetting;->makeApnSetting(Landroid/database/Cursor;)Landroid/telephony/data/ApnSetting;

    move-result-object v0

    aput-object v0, p1, p2
    :try_end_33
    .catchall {:try_start_25 .. :try_end_33} :catchall_35

    move p2, p3

    goto :goto_25

    :catchall_35
    move-exception p1

    goto :goto_3b

    .line 428
    :cond_37
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return-object p1

    :goto_3b
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 429
    throw p1

    :cond_3f
    return-object p1
.end method

.method private getOwnedByEnterpriseValue()I
    .registers 2

    .line 892
    const-class p0, Landroid/provider/Telephony$Carriers;

    .line 893
    const-string v0, "OWNED_BY_ENTERPRISE"

    .line 895
    :try_start_4
    invoke-virtual {p0, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_13} :catch_14

    return p0

    :catch_14
    const/4 p0, 0x2

    return p0
.end method

.method private getUriForCurrSubId(Landroid/net/Uri;I)Landroid/net/Uri;
    .registers 5

    .line 763
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "subId/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->mContext:Landroid/content/Context;

    .line 764
    invoke-static {p0, p2}, Lcom/motorola/server/enterprise/utils/TelephonyUtils;->getSubId(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 763
    invoke-static {p1, p0}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method private getUriForId(Landroid/net/Uri;I)Landroid/net/Uri;
    .registers 3

    .line 768
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method private isValidBundleArray([Landroid/os/Bundle;)Z
    .registers 3

    .line 580
    invoke-static {p1}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy$$ExternalSyntheticLambda9;-><init>(Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;)V

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->allMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method private static synthetic lambda$stringToMap$0(Ljava/lang/String;)Z
    .registers 1

    .line 697
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private static synthetic lambda$stringToMap$1(Ljava/lang/String;)[Ljava/lang/String;
    .registers 2

    .line 698
    const-string v0, "="

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$stringToMap$2([Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    .line 699
    aget-object p0, p0, v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$stringToMap$3([Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    const/4 v0, 0x1

    .line 699
    aget-object p0, p0, v0

    return-object p0
.end method

.method private static synthetic lambda$stringToSparseArray$4(Ljava/lang/String;)Z
    .registers 1

    .line 713
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private static synthetic lambda$stringToSparseArray$5(Ljava/lang/String;)[Ljava/lang/String;
    .registers 2

    .line 714
    const-string v0, "="

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$stringToSparseArray$6(Landroid/util/SparseArray;[Ljava/lang/String;)V
    .registers 4

    const/4 v0, 0x0

    .line 715
    aget-object v0, p1, v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    aget-object p1, p1, v1

    invoke-virtual {p0, v0, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method private makeActionMapping([Landroid/os/Bundle;)V
    .registers 8

    .line 599
    new-instance v0, Ljava/util/HashSet;

    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-object v1, v1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mApnIds:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 601
    array-length v1, p1

    const/4 v2, 0x0

    :goto_f
    if-ge v2, v1, :cond_2c

    aget-object v3, p1, v2

    .line 602
    const-string v4, "apn_it_id_key"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 603
    invoke-interface {v0, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    .line 604
    iget-object v5, p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->mAction:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v5, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 605
    invoke-interface {v0, v3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    .line 607
    :cond_2c
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->mApnToRemove:Ljava/util/List;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p1, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy$$ExternalSyntheticLambda8;

    invoke-direct {p1, p0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy$$ExternalSyntheticLambda8;-><init>(Ljava/util/List;)V

    invoke-interface {v0, p1}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method

.method private makeApnSetting(Landroid/os/Bundle;)Landroid/telephony/data/ApnSetting;
    .registers 6

    .line 654
    new-instance v0, Landroid/telephony/data/ApnSetting$Builder;

    invoke-direct {v0}, Landroid/telephony/data/ApnSetting$Builder;-><init>()V

    const-string v1, "apn_user_key"

    .line 655
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting$Builder;->setUser(Ljava/lang/String;)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    const-string v1, "apn_name_key"

    .line 656
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting$Builder;->setEntryName(Ljava/lang/String;)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    const-string v1, "apn_entry_name_key"

    .line 657
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting$Builder;->setApnName(Ljava/lang/String;)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    const-string v1, "apn_password_key"

    .line 658
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting$Builder;->setPassword(Ljava/lang/String;)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    const-string v1, "apn_proxy_address_key"

    .line 659
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting$Builder;->setProxyAddress(Ljava/lang/String;)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    const-string v1, "apn_proxy_port_key"

    .line 660
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, -0x1

    invoke-direct {p0, v1, v2}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->parseInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting$Builder;->setProxyPort(I)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    const-string v1, "apn_mmsc_key"

    .line 661
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->nullToEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting$Builder;->setMmsc(Landroid/net/Uri;)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    const-string v1, "apn_mms_proxy_address_key"

    .line 662
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting$Builder;->setMmsProxyAddress(Ljava/lang/String;)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    const-string v1, "apn_mms_proxy_port_key"

    .line 663
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1, v2}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->parseInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting$Builder;->setMmsProxyPort(I)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    const-string v1, "apn_authentication_type_key"

    .line 664
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    invoke-direct {p0, v1, v3}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->parseInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting$Builder;->setAuthType(I)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    const-string v1, "apn_type_bitmask_key"

    .line 665
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting$Builder;->setApnTypeBitmask(I)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    const-string v1, "apn_protocol_key"

    .line 666
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1, v3}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->parseInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting$Builder;->setProtocol(I)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    const-string v1, "apn_roaming_protocol_key"

    .line 667
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1, v3}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->parseInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting$Builder;->setRoamingProtocol(I)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    const-string v1, "apn_carrier_enabled_key"

    .line 668
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting$Builder;->setCarrierEnabled(Z)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    const-string v1, "apn_mvno_type_key"

    .line 669
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1, v2}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->parseInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting$Builder;->setMvnoType(I)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    const-string v1, "apn_network_type_bitmask_key"

    .line 670
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting$Builder;->setNetworkTypeBitmask(I)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "apn_mcc_key"

    .line 671
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->nullToEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "apn_mnc_key"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->nullToEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/telephony/data/ApnSetting$Builder;->setOperatorNumeric(Ljava/lang/String;)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object p0

    .line 672
    invoke-virtual {p0}, Landroid/telephony/data/ApnSetting$Builder;->build()Landroid/telephony/data/ApnSetting;

    move-result-object p0

    return-object p0
.end method

.method private nullToEmpty(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    if-nez p1, :cond_4

    .line 684
    const-string p1, ""

    :cond_4
    return-object p1
.end method

.method private parseInt(Ljava/lang/String;I)I
    .registers 3

    .line 677
    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_4
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_4} :catch_5

    return p0

    :catch_5
    return p2
.end method

.method private putContentValues(Landroid/os/Bundle;Landroid/content/ContentValues;)Landroid/content/ContentValues;
    .registers 5

    .line 332
    const-string v0, "user_can_edit_key"

    .line 333
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 332
    const-string v1, "user_editable"

    invoke-virtual {p2, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 334
    const-string v0, "apn_mcc_key"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->nullToEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "mcc"

    invoke-virtual {p2, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 335
    const-string v0, "apn_mnc_key"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->nullToEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "mnc"

    invoke-virtual {p2, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 336
    const-string v0, "apn_type_bitmask_key"

    .line 337
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->getApnTypesStringFromBitmask(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->nullToEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 336
    const-string v1, "type"

    invoke-virtual {p2, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 338
    const-string v0, "apn_server_key"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->nullToEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "server"

    invoke-virtual {p2, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 339
    const-string v0, "apn_mvno_value_key"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->nullToEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "mvno_match_data"

    invoke-virtual {p2, p1, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    return-object p2
.end method

.method private remove(I)I
    .registers 6

    .line 380
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 381
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 383
    :try_start_a
    sget-object v3, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->CONTENT_URI:Landroid/net/Uri;

    invoke-direct {p0, v3, p1}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->getUriForId(Landroid/net/Uri;I)Landroid/net/Uri;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {v0, p0, p1, p1}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p0
    :try_end_15
    .catchall {:try_start_a .. :try_end_15} :catchall_19

    .line 385
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :catchall_19
    move-exception p0

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 386
    throw p0
.end method

.method private remove(Ljava/lang/String;)V
    .registers 4

    .line 357
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-object v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mApnIds:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 358
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-object v1, v1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mPreferredApn:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->indexOfValue(Ljava/lang/Object;)I

    move-result v1

    .line 360
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->remove(I)I

    move-result v0

    if-gtz v0, :cond_38

    .line 361
    sget-object p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "APN "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " could not be removed"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 365
    :cond_38
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-object v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mApnIds:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 366
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-object v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mApnHashes:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    if-ltz v1, :cond_4f

    .line 368
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mPreferredApn:Landroid/util/SparseArray;

    invoke-virtual {p0, v1}, Landroid/util/SparseArray;->removeAt(I)V

    .line 369
    :cond_4f
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "The APN "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " has been removed"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->slogd(Ljava/lang/String;)V

    return-void
.end method

.method private removeAll()V
    .registers 5

    .line 731
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "owned_by="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->getOwnedByEnterpriseValue()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 732
    const-string v2, "name ASC"

    invoke-direct {p0, v0, v1, v2}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->getApns(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)[Landroid/telephony/data/ApnSetting;

    move-result-object v0

    if-nez v0, :cond_26

    .line 735
    sget-object p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->TAG:Ljava/lang/String;

    const-string v0, "The APNs could not be removed"

    invoke-static {p0, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 739
    :cond_26
    array-length v1, v0

    const/4 v2, 0x0

    :goto_28
    if-ge v2, v1, :cond_36

    aget-object v3, v0, v2

    .line 740
    invoke-virtual {v3}, Landroid/telephony/data/ApnSetting;->getId()I

    move-result v3

    invoke-direct {p0, v3}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->remove(I)I

    add-int/lit8 v2, v2, 0x1

    goto :goto_28

    .line 742
    :cond_36
    const-string p0, "All APNs have been removed"

    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->slogd(Ljava/lang/String;)V

    return-void
.end method

.method private removeAllAndCleanPolicy()V
    .registers 3

    .line 756
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->removeAll()V

    .line 757
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mApnIds:Ljava/util/Map;

    .line 758
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mApnHashes:Ljava/util/Map;

    .line 759
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mPreferredApn:Landroid/util/SparseArray;

    return-void
.end method

.method private removePreferred(I)V
    .registers 7

    .line 499
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-object v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mPreferredApn:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v0

    if-nez v0, :cond_1f

    .line 500
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "There is no preferred APN for slot index: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 504
    :cond_1f
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 506
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 509
    :try_start_29
    sget-object v3, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->PREFERAPN_URI:Landroid/net/Uri;

    invoke-direct {p0, v3, p1}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->getUriForCurrSubId(Landroid/net/Uri;I)Landroid/net/Uri;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4, v4}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0
    :try_end_34
    .catchall {:try_start_29 .. :try_end_34} :catchall_76

    if-lez v0, :cond_5a

    .line 517
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 520
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mPreferredApn:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->delete(I)V

    .line 521
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "The preferred APN for SIM index "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " has been removed"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 513
    :cond_5a
    :try_start_5a
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "The preferred APN for slot index "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " could not be removed"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_76
    .catchall {:try_start_5a .. :try_end_76} :catchall_76

    :catchall_76
    move-exception p0

    .line 517
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 518
    throw p0
.end method

.method private setDefaultValues(Landroid/content/ContentValues;)Landroid/content/ContentValues;
    .registers 4

    .line 772
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v1, "user_visible"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 773
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->getOwnedByEnterpriseValue()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string v0, "owned_by"

    invoke-virtual {p1, v0, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    return-object p1
.end method

.method private static slogd(Ljava/lang/String;)V
    .registers 2

    .line 798
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_9

    .line 799
    sget-object v0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method

.method public static stringToMap(Ljava/lang/String;)Ljava/util/Map;
    .registers 3

    .line 696
    const-string v0, "[{}]"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, ","

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy$$ExternalSyntheticLambda0;-><init>()V

    .line 697
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy$$ExternalSyntheticLambda1;-><init>()V

    .line 698
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy$$ExternalSyntheticLambda2;-><init>()V

    new-instance v1, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy$$ExternalSyntheticLambda3;-><init>()V

    .line 699
    invoke-static {v0, v1}, Ljava/util/stream/Collectors;->toMap(Ljava/util/function/Function;Ljava/util/function/Function;)Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map;

    return-object p0
.end method

.method public static stringToSparseArray(Ljava/lang/String;)Landroid/util/SparseArray;
    .registers 4

    .line 711
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    .line 712
    const-string v1, "[{}]"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v1, ","

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v1, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy$$ExternalSyntheticLambda4;

    invoke-direct {v1}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy$$ExternalSyntheticLambda4;-><init>()V

    .line 713
    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v1, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy$$ExternalSyntheticLambda5;

    invoke-direct {v1}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy$$ExternalSyntheticLambda5;-><init>()V

    .line 714
    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v1, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy$$ExternalSyntheticLambda6;

    invoke-direct {v1, v0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy$$ExternalSyntheticLambda6;-><init>(Landroid/util/SparseArray;)V

    .line 715
    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    return-object v0
.end method

.method private update(Landroid/os/Bundle;)V
    .registers 10

    .line 299
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->makeApnSetting(Landroid/os/Bundle;)Landroid/telephony/data/ApnSetting;

    move-result-object v0

    .line 300
    const-string v1, "apn_it_id_key"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 301
    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-object v2, v2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mApnIds:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 302
    iget-object v3, p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-object v3, v3, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mApnHashes:Ljava/util/Map;

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 303
    invoke-static {p1}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->deepHashCode(Landroid/os/Bundle;)I

    move-result v4

    .line 305
    const-string v5, "The APN "

    if-ne v3, v4, :cond_46

    .line 306
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " will not be updated; the bundle is the same"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 309
    :cond_46
    iget-object v3, p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-object v3, v3, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mApnHashes:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 311
    const-string v3, "user_can_edit_key"

    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    .line 313
    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->toContentValues()Landroid/content/ContentValues;

    move-result-object v0

    .line 314
    invoke-direct {p0, p1, v0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->putContentValues(Landroid/os/Bundle;Landroid/content/ContentValues;)Landroid/content/ContentValues;

    move-result-object v0

    .line 316
    iget-object v3, p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    .line 318
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v6

    .line 319
    sget-object v4, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->CONTENT_URI:Landroid/net/Uri;

    invoke-direct {p0, v4, v2}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->getUriForId(Landroid/net/Uri;I)Landroid/net/Uri;

    move-result-object v2

    const/4 v4, 0x0

    invoke-virtual {v3, v2, v0, v4, v4}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    .line 320
    invoke-static {v6, v7}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    if-gtz v0, :cond_9b

    .line 323
    sget-object v0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "APN "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " could not be updated; trying to add"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 324
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->add(Landroid/os/Bundle;)V

    return-void

    .line 328
    :cond_9b
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " has been updated"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->slogd(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public reset()V
    .registers 1

    .line 794
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->removeAll()V

    return-void
.end method

.method public setApnRestriction([Landroid/os/Bundle;)V
    .registers 9

    if-eqz p1, :cond_7f

    .line 210
    array-length v0, p1

    if-nez v0, :cond_7

    goto/16 :goto_7f

    .line 216
    :cond_7
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->isValidBundleArray([Landroid/os/Bundle;)Z

    move-result v0

    if-eqz v0, :cond_77

    .line 219
    const-string v0, "The Bundle array is valid"

    invoke-static {v0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->slogd(Ljava/lang/String;)V

    .line 221
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->makeActionMapping([Landroid/os/Bundle;)V

    .line 223
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 225
    array-length v1, p1

    const/4 v2, 0x0

    :goto_1c
    if-ge v2, v1, :cond_67

    aget-object v3, p1, v2

    .line 226
    const-string v4, "apn_it_id_key"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 230
    invoke-interface {v0, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    const/4 v6, -0x1

    if-nez v5, :cond_3a

    .line 231
    iget-object v5, p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->mAction:Ljava/util/Map;

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    goto :goto_3b

    :cond_3a
    move v5, v6

    :goto_3b
    if-eq v5, v6, :cond_5e

    if-eqz v5, :cond_5a

    const/4 v6, 0x1

    if-ne v5, v6, :cond_43

    goto :goto_5e

    .line 242
    :cond_43
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Could not recognize action: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 235
    :cond_5a
    invoke-direct {p0, v3}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->add(Landroid/os/Bundle;)V

    goto :goto_61

    .line 239
    :cond_5e
    :goto_5e
    invoke-direct {p0, v3}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->update(Landroid/os/Bundle;)V

    .line 244
    :goto_61
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_1c

    .line 247
    :cond_67
    iget-object p1, p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->mApnToRemove:Ljava/util/List;

    new-instance v0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy$$ExternalSyntheticLambda7;-><init>(Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;)V

    invoke-interface {p1, v0}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 248
    const-string p0, "All restrictions have been set"

    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 217
    :cond_77
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "The BundleArray is not valid"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 211
    :cond_7f
    :goto_7f
    sget-object p1, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->TAG:Ljava/lang/String;

    const-string v0, "Received a null or empty array"

    invoke-static {p1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->removeAllAndCleanPolicy()V

    return-void
.end method

.method public setPreferred(Ljava/lang/String;I)V
    .registers 9

    .line 457
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 458
    invoke-direct {p0, p2}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->removePreferred(I)V

    return-void

    .line 462
    :cond_a
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-object v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mApnIds:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8d

    .line 463
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-object v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mApnIds:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 464
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 466
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 467
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v3, "apn_id"

    invoke-virtual {v2, v3, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 469
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3

    .line 471
    :try_start_3a
    sget-object v0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->PREFERAPN_URI:Landroid/net/Uri;

    invoke-direct {p0, v0, p2}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->getUriForCurrSubId(Landroid/net/Uri;I)Landroid/net/Uri;

    move-result-object v0

    const/4 v5, 0x0

    invoke-virtual {v1, v0, v2, v5, v5}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0
    :try_end_45
    .catchall {:try_start_3a .. :try_end_45} :catchall_88

    .line 474
    const-string v1, "The APN "

    if-lez v0, :cond_6e

    .line 479
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 482
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mPreferredApn:Landroid/util/SparseArray;

    invoke-virtual {p0, p2, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 483
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " has been set as the preferred for SIM index "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 475
    :cond_6e
    :try_start_6e
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " could not be set as the preferred"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_88
    .catchall {:try_start_6e .. :try_end_88} :catchall_88

    :catchall_88
    move-exception p0

    .line 479
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 480
    throw p0

    .line 485
    :cond_8d
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "APN not recognized: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
