.class public Lcom/moto/feature/Carrier;
.super Ljava/lang/Object;
.source "Carrier.java"


# static fields
.field public static final blacklist AMXBR:Ljava/lang/String; = "amxbr"

.field public static final blacklist AMXCO:Ljava/lang/String; = "amxco"

.field public static final blacklist AMXLA:Ljava/lang/String; = "amxla"

.field public static final blacklist AMXMX:Ljava/lang/String; = "amxmx"

.field private static final blacklist AMX_Region:[Ljava/lang/String;

.field private static final blacklist APAC_Region:[Ljava/lang/String;

.field public static final blacklist ATTMX:Ljava/lang/String; = "attmx"

.field private static final blacklist CHANNELID_CHANGES_Region:[Ljava/lang/String;

.field private static final blacklist CLARO_CARRIER_PHONEPROTECT_NEED:[Ljava/lang/String;

.field private static final blacklist CURRENT_CARRIER:Ljava/lang/String;

.field static final blacklist DEBUG:Z = false

.field static blacklist DEBUG_CARRIER:Z = false

.field public static blacklist DT_DEFAULT_INSTALL_CARRIER:Ljava/lang/String; = null

.field public static blacklist DT_SUB_KNOWN_CARRIER:Ljava/lang/String; = null

.field private static final blacklist EMEA_Region:[Ljava/lang/String;

.field private static final blacklist EMEA_Region_PL:[Ljava/lang/String;

.field private static final blacklist EMPTY_VALUE:Ljava/lang/String; = "none"

.field private static final blacklist Glance_Region:[Ljava/lang/String;

.field private static final blacklist INVALID_VALUE:Ljava/lang/String; = "unknown"

.field private static final blacklist LATAM_Region:[Ljava/lang/String;

.field private static final blacklist MEA_Region:[Ljava/lang/String;

.field public static final blacklist O2GB:Ljava/lang/String; = "o2gb"

.field public static final blacklist ORAEU:Ljava/lang/String; = "oraeu"

.field public static final blacklist OVERCHARGE:Ljava/lang/String; = "overcharge"

.field private static final blacklist OVERCHARGE_Region:[Ljava/lang/String;

.field private static final blacklist PayJoy_Region:[Ljava/lang/String;

.field private static final blacklist RETAIL_Region:[Ljava/lang/String;

.field public static final blacklist RETAPAC:Ljava/lang/String; = "retapac"

.field public static final blacklist RETBR:Ljava/lang/String; = "retbr"

.field public static final blacklist RETEU:Ljava/lang/String; = "reteu"

.field public static final blacklist RETGB:Ljava/lang/String; = "retgb"

.field public static final blacklist RETIN:Ljava/lang/String; = "retin"

.field public static final blacklist RETJIO:Ljava/lang/String; = "retjio"

.field public static final blacklist RETLA:Ljava/lang/String; = "retla"

.field public static final blacklist RETRU:Ljava/lang/String; = "retru"

.field public static blacklist TABOOLA_DEFAULT_INSTALL_CARRIER:Ljava/lang/String; = null

.field public static blacklist TABOOLA_SUB_KNOWN_CARRIER:Ljava/lang/String; = null

.field static final blacklist TAG:Ljava/lang/String; = "MotoCarrier"

.field private static blacklist isAMXLA:Z = false

.field private static blacklist isAMXMX:Z = false

.field private static blacklist isAPAC:Z = false

.field private static blacklist isATTMX:Z = false

.field private static blacklist isEMEA:Z = false

.field private static blacklist isLATAM:Z = false

.field private static blacklist isOVERCHARGE:Z = false

.field private static blacklist isRETAIL:Z = false

.field private static blacklist isRETBR:Z = false

.field private static blacklist isRETEU:Z = false

.field private static blacklist isRETLA:Z = false

.field private static blacklist isRETRU:Z = false

.field static final blacklist persist_key_prefix:Ljava/lang/String; = "persist."

.field static final blacklist persist_key_prefix_regex:Ljava/lang/String; = "persist\\."

.field static final blacklist ro_key_prefix:Ljava/lang/String; = "ro."

.field static final blacklist ro_key_prefix_regex:Ljava/lang/String; = "ro\\."


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 35

    .line 12
    sget-boolean v0, Lcom/journey/system/JourneyDebugFeature;->DEBUG_CARRIER:Z

    sput-boolean v0, Lcom/moto/feature/Carrier;->DEBUG_CARRIER:Z

    .line 16
    sget-boolean v0, Lcom/moto/feature/Carrier;->DEBUG_CARRIER:Z

    if-eqz v0, :cond_b

    sget-object v0, Lcom/journey/system/JourneyDebugFeature;->CARRIER_ID:Ljava/lang/String;

    goto :goto_13

    :cond_b
    const-string v0, "ro.carrier"

    const-string v1, "unknown"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_13
    sput-object v0, Lcom/moto/feature/Carrier;->CURRENT_CARRIER:Ljava/lang/String;

    .line 19
    const-string v0, "altmx;attmx;tigca;retla;reteu;retgb;3gb;o2de;o2gb;dteu;yoigo;oraeu;altice;bouyfr;windit;timit;teleu;retru;retkr;retth;openmx;tescogb;playpl;pluspl;tefes"

    sput-object v0, Lcom/moto/feature/Carrier;->TABOOLA_DEFAULT_INSTALL_CARRIER:Ljava/lang/String;

    .line 20
    const-string v0, "retar;openpub;opencl;openpe;avaco;openla;retapac"

    sput-object v0, Lcom/moto/feature/Carrier;->TABOOLA_SUB_KNOWN_CARRIER:Ljava/lang/String;

    .line 23
    const-string v0, "reteu;retgb;retmea;retru;teleu;o2gb;o2de;tescogb;tescoie;tefes;bouyfr;eegb;yoigo;vfeu;3gb;3ie;timit;windit;telhu;oraeu;dteu;dtpl;pluspl;altice;vipeu;veoneu;retla;retcl;openmx;opencl;openla;openpe;retpe;attmx;tefar;tefbr;tefcl;tefco;tefla;tefmx;tefpe;tigca;tigco;perar;niipe;oibr;timbr;altmx;tefco;tefec;retapac;retid;retin;retjio;retjp;retkr;retsea;telstra;vfau;optus;amzin;jioin;airin;gt4gtw;trueth;smarthk;mobilpk;softbank;ymobile;lguplus,retsrilanka"

    sput-object v0, Lcom/moto/feature/Carrier;->DT_DEFAULT_INSTALL_CARRIER:Ljava/lang/String;

    .line 27
    const-string v0, "retbr;retar;openpub;avaco"

    sput-object v0, Lcom/moto/feature/Carrier;->DT_SUB_KNOWN_CARRIER:Ljava/lang/String;

    .line 33
    const-string v12, "retsrilanka"

    const-string v13, "amzin"

    const-string v1, "retapac"

    const-string v2, "retin"

    const-string v3, "retjio"

    const-string v4, "retjp"

    const-string v5, "vfau"

    const-string v6, "retanz"

    const-string v7, "retkr"

    const-string v8, "retth"

    const-string v9, "docomo"

    const-string v10, "retid"

    const-string v11, "retnp"

    filled-new-array/range {v1 .. v13}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/moto/feature/Carrier;->APAC_Region:[Ljava/lang/String;

    .line 53
    const-string v20, "bouyfr"

    const-string v21, "retru"

    const-string v1, "retgb"

    const-string v2, "o2gb"

    const-string v3, "3gb"

    const-string v4, "reteu"

    const-string v5, "timit"

    const-string v6, "pluspl"

    const-string v7, "teleu"

    const-string v8, "oraeu"

    const-string v9, "windit"

    const-string v10, "demogb"

    const-string v11, "vfeu"

    const-string v12, "eegb"

    const-string v13, "playpl"

    const-string v14, "tescogb"

    const-string v15, "tefes"

    const-string v16, "o2de"

    const-string v17, "dteu"

    const-string v18, "yoigo"

    const-string v19, "altice"

    filled-new-array/range {v1 .. v21}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/moto/feature/Carrier;->EMEA_Region:[Ljava/lang/String;

    .line 80
    const-string v33, "niipe"

    const-string v34, "womco"

    const-string v1, "retbr"

    const-string v2, "openmx"

    const-string v3, "amxmx"

    const-string v4, "attmx"

    const-string v5, "altmx"

    const-string v6, "retar"

    const-string v7, "openla"

    const-string v8, "openpub"

    const-string v9, "tigca"

    const-string v10, "amxla"

    const-string v11, "opencl"

    const-string v12, "amxcl"

    const-string v13, "amxpe"

    const-string v14, "openpe"

    const-string v15, "amxco"

    const-string v16, "retla"

    const-string v17, "amxbr"

    const-string v18, "timbr"

    const-string v19, "tefbr"

    const-string v20, "tefmx"

    const-string v21, "amxar"

    const-string v22, "avaco"

    const-string v23, "refartest"

    const-string v24, "refbrtest"

    const-string v25, "reflatest"

    const-string v26, "tefco"

    const-string v27, "tefcotest"

    const-string v28, "tefec"

    const-string v29, "tefectest"

    const-string v30, "tigco"

    const-string v31, "womcl"

    const-string v32, "entcl"

    filled-new-array/range {v1 .. v34}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/moto/feature/Carrier;->LATAM_Region:[Ljava/lang/String;

    .line 117
    const-string v0, "retru"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/moto/feature/Carrier;->MEA_Region:[Ljava/lang/String;

    .line 121
    const-string v1, "timbr"

    const-string v2, "tefbr"

    const-string v3, "retbr"

    const-string v4, "amxbr"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/moto/feature/Carrier;->CHANNELID_CHANGES_Region:[Ljava/lang/String;

    .line 131
    const-string v1, "reteu"

    const-string v2, "retgb"

    filled-new-array {v1, v2, v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/moto/feature/Carrier;->RETAIL_Region:[Ljava/lang/String;

    .line 140
    const-string v0, "teleu"

    const-string v1, "retmea"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/moto/feature/Carrier;->OVERCHARGE_Region:[Ljava/lang/String;

    .line 318
    const-string v0, "amxpe"

    const-string v1, "amxmx"

    const-string v2, "amxcl"

    const-string v3, "amxco"

    const-string v4, "amxla"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/moto/feature/Carrier;->CLARO_CARRIER_PHONEPROTECT_NEED:[Ljava/lang/String;

    .line 376
    invoke-static {}, Lcom/moto/feature/Carrier;->isAPAC_Region()Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/Carrier;->isAPAC:Z

    .line 377
    invoke-static {}, Lcom/moto/feature/Carrier;->isEMEA_Region()Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/Carrier;->isEMEA:Z

    .line 378
    invoke-static {}, Lcom/moto/feature/Carrier;->isLATAM_Region()Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/Carrier;->isLATAM:Z

    .line 380
    invoke-static {}, Lcom/moto/feature/Carrier;->isRETAIL_Region()Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/Carrier;->isRETAIL:Z

    .line 383
    invoke-static {}, Lcom/moto/feature/Carrier;->isRETLA_Channel()Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/Carrier;->isRETLA:Z

    .line 386
    invoke-static {}, Lcom/moto/feature/Carrier;->isAMXMX_Channel()Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/Carrier;->isAMXMX:Z

    .line 389
    invoke-static {}, Lcom/moto/feature/Carrier;->isRETEU_Channel()Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/Carrier;->isRETEU:Z

    .line 392
    invoke-static {}, Lcom/moto/feature/Carrier;->isOVERCHARGE_Region()Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/Carrier;->isOVERCHARGE:Z

    .line 396
    invoke-static {}, Lcom/moto/feature/Carrier;->isAMXLA_Channel()Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/Carrier;->isAMXLA:Z

    .line 399
    invoke-static {}, Lcom/moto/feature/Carrier;->isRETRU_Channel()Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/Carrier;->isRETRU:Z

    .line 402
    invoke-static {}, Lcom/moto/feature/Carrier;->isRETBR_Channel()Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/Carrier;->isRETBR:Z

    .line 405
    invoke-static {}, Lcom/moto/feature/Carrier;->isATTMX_Channel()Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/Carrier;->isATTMX:Z

    .line 473
    const-string v8, "amxpe"

    const-string v9, "retla"

    const-string v1, "amxar"

    const-string v2, "retar"

    const-string v3, "amxbr"

    const-string v4, "amxcl"

    const-string v5, "amxco"

    const-string v6, "amxla"

    const-string v7, "amxmx"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/moto/feature/Carrier;->AMX_Region:[Ljava/lang/String;

    .line 495
    const-string v0, "pluspl"

    const-string v1, "playpl"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/moto/feature/Carrier;->EMEA_Region_PL:[Ljava/lang/String;

    .line 561
    const-string v5, "timbr"

    const-string v6, "tefbr"

    const-string v1, "retin"

    const-string v2, "retjio"

    const-string v3, "retbr"

    const-string v4, "amxbr"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/moto/feature/Carrier;->Glance_Region:[Ljava/lang/String;

    .line 586
    const-string v5, "avaco"

    const-string v6, "openpe"

    const-string v1, "openmx"

    const-string v2, "altmx"

    const-string v3, "tefmx"

    const-string v4, "attmx"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/moto/feature/Carrier;->PayJoy_Region:[Ljava/lang/String;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static blacklist getBoolean(Ljava/lang/String;Z)Z
    .registers 9
    .param p0, "key"    # Ljava/lang/String;
    .param p1, "default_value"    # Z

    .line 522
    const/4 v0, 0x0

    .line 523
    .local v0, "ro_key":Ljava/lang/String;
    const/4 v1, 0x0

    .line 524
    .local v1, "persist_key":Ljava/lang/String;
    const/4 v2, 0x0

    .line 526
    .local v2, "return_value":Z
    const-string v3, "ro."

    invoke-virtual {p0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    const-string v5, "persist\\."

    const-string v6, "ro\\."

    if-eqz v4, :cond_15

    .line 528
    move-object v0, p0

    .line 529
    invoke-virtual {p0, v6, v5}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_45

    .line 530
    :cond_15
    const-string v4, "persist."

    invoke-virtual {p0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_23

    .line 532
    move-object v1, p0

    .line 533
    invoke-virtual {p0, v5, v6}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_45

    .line 536
    :cond_23
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 537
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 542
    :goto_45
    :try_start_45
    invoke-static {v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_55

    .line 544
    invoke-static {v0, p1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    move v2, v3

    goto :goto_5a

    .line 547
    :cond_55
    invoke-static {v1, p1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3
    :try_end_59
    .catch Ljava/lang/Exception; {:try_start_45 .. :try_end_59} :catch_5b

    move v2, v3

    .line 552
    :goto_5a
    goto :goto_75

    .line 549
    :catch_5b
    move-exception v3

    .line 550
    .local v3, "e":Ljava/lang/Exception;
    move v2, p1

    .line 551
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getBoolean "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "MotoCarrier"

    invoke-static {v5, v4, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 556
    .end local v3    # "e":Ljava/lang/Exception;
    :goto_75
    return v2
.end method

.method public static blacklist getCarrier()Ljava/lang/String;
    .registers 3

    .line 211
    invoke-static {}, Lcom/moto/feature/Carrier;->getSubChannelId()Ljava/lang/String;

    move-result-object v0

    .line 212
    .local v0, "subChannelId":Ljava/lang/String;
    invoke-static {v0}, Lcom/moto/feature/Carrier;->isValidChannelId(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 213
    return-object v0

    .line 216
    :cond_b
    invoke-static {}, Lcom/moto/feature/Carrier;->getChannelId()Ljava/lang/String;

    move-result-object v1

    .line 217
    .local v1, "channelId":Ljava/lang/String;
    invoke-static {v1}, Lcom/moto/feature/Carrier;->isValidChannelId(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_16

    .line 218
    return-object v1

    .line 221
    :cond_16
    sget-object v2, Lcom/moto/feature/Carrier;->CURRENT_CARRIER:Ljava/lang/String;

    return-object v2
.end method

.method public static blacklist getChannelId()Ljava/lang/String;
    .registers 2

    .line 236
    const-string v0, "persist.sys.channel_id"

    const-string v1, "unknown"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist getChannelIdOrRoCarrier()Ljava/lang/String;
    .registers 2

    .line 226
    invoke-static {}, Lcom/moto/feature/Carrier;->getChannelId()Ljava/lang/String;

    move-result-object v0

    .line 227
    .local v0, "channelId":Ljava/lang/String;
    invoke-static {v0}, Lcom/moto/feature/Carrier;->isValidChannelId(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 228
    return-object v0

    .line 231
    :cond_b
    sget-object v1, Lcom/moto/feature/Carrier;->CURRENT_CARRIER:Ljava/lang/String;

    return-object v1
.end method

.method public static blacklist getRegion()Ljava/lang/String;
    .registers 1

    .line 310
    invoke-static {}, Lcom/moto/feature/Carrier;->isAPAC_Region()Z

    move-result v0

    if-eqz v0, :cond_9

    const-string v0, "apac"

    return-object v0

    .line 311
    :cond_9
    invoke-static {}, Lcom/moto/feature/Carrier;->isEMEA_Region()Z

    move-result v0

    if-eqz v0, :cond_12

    const-string v0, "emea"

    return-object v0

    .line 312
    :cond_12
    invoke-static {}, Lcom/moto/feature/Carrier;->isLATAM_Region()Z

    move-result v0

    if-eqz v0, :cond_1b

    const-string v0, "latam"

    return-object v0

    .line 313
    :cond_1b
    invoke-static {}, Lcom/moto/feature/Carrier;->isOVERCHARGE()Z

    move-result v0

    if-eqz v0, :cond_24

    const-string v0, "overcharge"

    return-object v0

    .line 314
    :cond_24
    const-string v0, "unknown"

    return-object v0
.end method

.method public static blacklist getSubChannelId()Ljava/lang/String;
    .registers 2

    .line 240
    const-string v0, "persist.sys.sub_channel_id"

    const-string v1, "unknown"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist isAMXLA()Z
    .registers 1

    .line 447
    sget-boolean v0, Lcom/moto/feature/Carrier;->isAMXLA:Z

    return v0
.end method

.method private static blacklist isAMXLA_Channel()Z
    .registers 2

    .line 358
    const-string v0, "amxla"

    sget-object v1, Lcom/moto/feature/Carrier;->CURRENT_CARRIER:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public static blacklist isAMXMX()Z
    .registers 1

    .line 432
    sget-boolean v0, Lcom/moto/feature/Carrier;->isAMXMX:Z

    return v0
.end method

.method private static blacklist isAMXMX_Channel()Z
    .registers 2

    .line 342
    const-string v0, "amxmx"

    sget-object v1, Lcom/moto/feature/Carrier;->CURRENT_CARRIER:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public static blacklist isAMXRegion()Z
    .registers 6

    .line 486
    sget-object v0, Lcom/moto/feature/Carrier;->AMX_Region:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-ge v3, v1, :cond_16

    aget-object v4, v0, v3

    .line 487
    .local v4, "channel":Ljava/lang/String;
    sget-object v5, Lcom/moto/feature/Carrier;->CURRENT_CARRIER:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_13

    .line 488
    const/4 v0, 0x1

    return v0

    .line 486
    .end local v4    # "channel":Ljava/lang/String;
    :cond_13
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 491
    :cond_16
    return v2
.end method

.method public static blacklist isAPAC()Z
    .registers 1

    .line 408
    sget-boolean v0, Lcom/moto/feature/Carrier;->isAPAC:Z

    return v0
.end method

.method private static blacklist isAPAC_Region()Z
    .registers 6

    .line 262
    sget-object v0, Lcom/moto/feature/Carrier;->APAC_Region:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-ge v3, v1, :cond_16

    aget-object v4, v0, v3

    .line 263
    .local v4, "channel":Ljava/lang/String;
    sget-object v5, Lcom/moto/feature/Carrier;->CURRENT_CARRIER:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_13

    .line 264
    const/4 v0, 0x1

    return v0

    .line 262
    .end local v4    # "channel":Ljava/lang/String;
    :cond_13
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 267
    :cond_16
    return v2
.end method

.method public static blacklist isATTMX()Z
    .registers 1

    .line 437
    sget-boolean v0, Lcom/moto/feature/Carrier;->isATTMX:Z

    return v0
.end method

.method private static blacklist isATTMX_Channel()Z
    .registers 2

    .line 363
    const-string v0, "attmx"

    sget-object v1, Lcom/moto/feature/Carrier;->CURRENT_CARRIER:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public static blacklist isEMEA()Z
    .registers 1

    .line 412
    sget-boolean v0, Lcom/moto/feature/Carrier;->isEMEA:Z

    return v0
.end method

.method public static blacklist isEMEAPL()Z
    .registers 6

    .line 501
    sget-object v0, Lcom/moto/feature/Carrier;->EMEA_Region_PL:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-ge v3, v1, :cond_16

    aget-object v4, v0, v3

    .line 502
    .local v4, "channel":Ljava/lang/String;
    sget-object v5, Lcom/moto/feature/Carrier;->CURRENT_CARRIER:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_13

    .line 503
    const/4 v0, 0x1

    return v0

    .line 501
    .end local v4    # "channel":Ljava/lang/String;
    :cond_13
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 506
    :cond_16
    return v2
.end method

.method private static blacklist isEMEA_Region()Z
    .registers 6

    .line 271
    sget-object v0, Lcom/moto/feature/Carrier;->EMEA_Region:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-ge v3, v1, :cond_16

    aget-object v4, v0, v3

    .line 272
    .local v4, "channel":Ljava/lang/String;
    sget-object v5, Lcom/moto/feature/Carrier;->CURRENT_CARRIER:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_13

    .line 273
    const/4 v0, 0x1

    return v0

    .line 271
    .end local v4    # "channel":Ljava/lang/String;
    :cond_13
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 276
    :cond_16
    return v2
.end method

.method public static blacklist isGlanceRegion()Z
    .registers 6

    .line 573
    sget-object v0, Lcom/moto/feature/Carrier;->Glance_Region:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-ge v3, v1, :cond_16

    aget-object v4, v0, v3

    .line 574
    .local v4, "channel":Ljava/lang/String;
    sget-object v5, Lcom/moto/feature/Carrier;->CURRENT_CARRIER:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_13

    .line 575
    const/4 v0, 0x1

    return v0

    .line 573
    .end local v4    # "channel":Ljava/lang/String;
    :cond_13
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 578
    :cond_16
    return v2
.end method

.method public static blacklist isLATAM()Z
    .registers 1

    .line 422
    sget-boolean v0, Lcom/moto/feature/Carrier;->isLATAM:Z

    return v0
.end method

.method public static blacklist isLATAM_Region()Z
    .registers 6

    .line 280
    sget-object v0, Lcom/moto/feature/Carrier;->LATAM_Region:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-ge v3, v1, :cond_16

    aget-object v4, v0, v3

    .line 281
    .local v4, "channel":Ljava/lang/String;
    sget-object v5, Lcom/moto/feature/Carrier;->CURRENT_CARRIER:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_13

    .line 282
    const/4 v0, 0x1

    return v0

    .line 280
    .end local v4    # "channel":Ljava/lang/String;
    :cond_13
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 285
    :cond_16
    return v2
.end method

.method public static blacklist isLenovoVersion()Z
    .registers 2

    .line 467
    const-string v0, "ro.pt.lenovo_version"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/moto/feature/Carrier;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public static blacklist isMEA_Region()Z
    .registers 6

    .line 289
    sget-object v0, Lcom/moto/feature/Carrier;->MEA_Region:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-ge v3, v1, :cond_16

    aget-object v4, v0, v3

    .line 290
    .local v4, "channel":Ljava/lang/String;
    sget-object v5, Lcom/moto/feature/Carrier;->CURRENT_CARRIER:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_13

    .line 291
    const/4 v0, 0x1

    return v0

    .line 289
    .end local v4    # "channel":Ljava/lang/String;
    :cond_13
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 294
    :cond_16
    return v2
.end method

.method public static blacklist isOVERCHARGE()Z
    .registers 1

    .line 417
    sget-boolean v0, Lcom/moto/feature/Carrier;->isOVERCHARGE:Z

    return v0
.end method

.method private static blacklist isOVERCHARGE_Channel()Z
    .registers 2

    .line 352
    const-string v0, "overcharge"

    sget-object v1, Lcom/moto/feature/Carrier;->CURRENT_CARRIER:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public static blacklist isOVERCHARGE_Region()Z
    .registers 6

    .line 170
    sget-object v0, Lcom/moto/feature/Carrier;->OVERCHARGE_Region:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-ge v3, v1, :cond_18

    aget-object v4, v0, v3

    .line 171
    .local v4, "channel":Ljava/lang/String;
    invoke-static {}, Lcom/moto/feature/Carrier;->getCarrier()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_15

    .line 172
    const/4 v0, 0x1

    return v0

    .line 170
    .end local v4    # "channel":Ljava/lang/String;
    :cond_15
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 175
    :cond_18
    return v2
.end method

.method public static blacklist isPayJoy_Region()Z
    .registers 6

    .line 596
    sget-object v0, Lcom/moto/feature/Carrier;->PayJoy_Region:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-ge v3, v1, :cond_18

    aget-object v4, v0, v3

    .line 597
    .local v4, "channel":Ljava/lang/String;
    invoke-static {}, Lcom/moto/feature/Carrier;->getCarrier()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_15

    .line 598
    const/4 v0, 0x1

    return v0

    .line 596
    .end local v4    # "channel":Ljava/lang/String;
    :cond_15
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 601
    :cond_18
    return v2
.end method

.method public static blacklist isPhoneProtectCarrier()Z
    .registers 6

    .line 327
    sget-object v0, Lcom/moto/feature/Carrier;->CLARO_CARRIER_PHONEPROTECT_NEED:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-ge v3, v1, :cond_16

    aget-object v4, v0, v3

    .line 328
    .local v4, "channel":Ljava/lang/String;
    sget-object v5, Lcom/moto/feature/Carrier;->CURRENT_CARRIER:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_13

    .line 329
    const/4 v0, 0x1

    return v0

    .line 327
    .end local v4    # "channel":Ljava/lang/String;
    :cond_13
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 332
    :cond_16
    return v2
.end method

.method public static blacklist isRETAIL()Z
    .registers 1

    .line 462
    sget-boolean v0, Lcom/moto/feature/Carrier;->isRETAIL:Z

    return v0
.end method

.method private static blacklist isRETAIL_Region()Z
    .registers 6

    .line 299
    sget-object v0, Lcom/moto/feature/Carrier;->RETAIL_Region:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-ge v3, v1, :cond_16

    aget-object v4, v0, v3

    .line 300
    .local v4, "channel":Ljava/lang/String;
    sget-object v5, Lcom/moto/feature/Carrier;->CURRENT_CARRIER:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_13

    .line 301
    const/4 v0, 0x1

    return v0

    .line 299
    .end local v4    # "channel":Ljava/lang/String;
    :cond_13
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 304
    :cond_16
    return v2
.end method

.method public static blacklist isRETBR()Z
    .registers 1

    .line 457
    sget-boolean v0, Lcom/moto/feature/Carrier;->isRETBR:Z

    return v0
.end method

.method private static blacklist isRETBR_Channel()Z
    .registers 2

    .line 373
    const-string v0, "retbr"

    sget-object v1, Lcom/moto/feature/Carrier;->CURRENT_CARRIER:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public static blacklist isRETEU()Z
    .registers 1

    .line 442
    sget-boolean v0, Lcom/moto/feature/Carrier;->isRETEU:Z

    return v0
.end method

.method private static blacklist isRETEU_Channel()Z
    .registers 2

    .line 347
    const-string v0, "reteu"

    sget-object v1, Lcom/moto/feature/Carrier;->CURRENT_CARRIER:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public static blacklist isRETLA()Z
    .registers 1

    .line 427
    sget-boolean v0, Lcom/moto/feature/Carrier;->isRETLA:Z

    return v0
.end method

.method private static blacklist isRETLA_Channel()Z
    .registers 2

    .line 337
    const-string v0, "retla"

    sget-object v1, Lcom/moto/feature/Carrier;->CURRENT_CARRIER:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public static blacklist isRETRU()Z
    .registers 1

    .line 452
    sget-boolean v0, Lcom/moto/feature/Carrier;->isRETRU:Z

    return v0
.end method

.method private static blacklist isRETRU_Channel()Z
    .registers 2

    .line 368
    const-string v0, "retru"

    sget-object v1, Lcom/moto/feature/Carrier;->CURRENT_CARRIER:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public static blacklist isUnknown()Z
    .registers 2

    .line 512
    sget-object v0, Lcom/moto/feature/Carrier;->CURRENT_CARRIER:Ljava/lang/String;

    const-string v1, "unknown"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static blacklist isValidChannelId(Ljava/lang/String;)Z
    .registers 2
    .param p0, "channelId"    # Ljava/lang/String;

    .line 206
    if-eqz p0, :cond_1a

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1a

    .line 207
    const-string v0, "unknown"

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a

    const-string v0, "none"

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a

    const/4 v0, 0x1

    goto :goto_1b

    :cond_1a
    const/4 v0, 0x0

    .line 206
    :goto_1b
    return v0
.end method

.method public static blacklist setChannelId(Ljava/lang/String;)V
    .registers 2
    .param p0, "channelId"    # Ljava/lang/String;

    .line 244
    const-string v0, "persist.sys.channel_id"

    invoke-static {v0, p0}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 246
    const-string v0, "persist.app.settings.channel_id"

    invoke-static {v0, p0}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 247
    const-string v0, "persist.sys.vendor.carrier"

    invoke-static {v0, p0}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 248
    return-void
.end method

.method public static blacklist setSubChannelId(Ljava/lang/String;)V
    .registers 2
    .param p0, "subChannelId"    # Ljava/lang/String;

    .line 251
    const-string v0, "persist.sys.sub_channel_id"

    invoke-static {v0, p0}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 253
    const-string v0, "persist.app.settings.sub_channel_id"

    invoke-static {v0, p0}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 255
    const-string v0, "persist.sys.sub_channel_id_unknown"

    invoke-static {v0, p0}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 257
    const-string v0, "persist.sys.vendor.subchannel"

    invoke-static {v0, p0}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 258
    return-void
.end method
