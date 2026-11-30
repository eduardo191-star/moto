.class public Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;
.super Ljava/lang/Object;
.source "MtkSpnOverride.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride$VirtualSpnByImsi;
    }
.end annotation


# static fields
.field private static final blacklist ALLOWED_PATH_CHARACTERS_PATTERN:Ljava/util/regex/Pattern;

.field private static blacklist CarrierVirtualSpnMapByEfGid1:Ljava/util/HashMap; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static blacklist CarrierVirtualSpnMapByEfPnn:Ljava/util/HashMap; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static blacklist CarrierVirtualSpnMapByEfSpn:Ljava/util/HashMap; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final blacklist LOG_TAG:Ljava/lang/String; = "SpnOverride"

.field static final blacklist LOG_TAG_EX:Ljava/lang/String; = "MtkSpnOverride"

.field protected static final blacklist OEM_SPN_OVERRIDE_PATH:Ljava/lang/String; = "telephony/spn-conf.xml"

.field protected static final blacklist PARTNER_SPN_OVERRIDE_PATH:Ljava/lang/String; = "etc/spn-conf.xml"

.field private static final blacklist PARTNER_VIRTUAL_SPN_BY_EF_GID1_OVERRIDE_PATH:Ljava/lang/String; = "etc/virtual-spn-conf-by-efgid1.xml"

.field private static final blacklist PARTNER_VIRTUAL_SPN_BY_EF_PNN_OVERRIDE_PATH:Ljava/lang/String; = "etc/virtual-spn-conf-by-efpnn.xml"

.field private static final blacklist PARTNER_VIRTUAL_SPN_BY_EF_SPN_OVERRIDE_PATH:Ljava/lang/String; = "etc/virtual-spn-conf-by-efspn.xml"

.field private static final blacklist PARTNER_VIRTUAL_SPN_BY_IMSI_OVERRIDE_PATH:Ljava/lang/String; = "etc/virtual-spn-conf-by-imsi.xml"

.field static final blacklist sInstSync:Ljava/lang/Object;

.field private static blacklist sInstance:Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;


# instance fields
.field private blacklist CarrierVirtualSpnMapByImsi:Ljava/util/ArrayList;

.field protected blacklist mCarrierSpnMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 75
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->sInstSync:Ljava/lang/Object;

    .line 99
    nop

    .line 100
    const-string v0, "^[a-zA-Z0-9/_\\-\\.]+$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->ALLOWED_PATH_CHARACTERS_PATTERN:Ljava/util/regex/Pattern;

    .line 99
    return-void
.end method

.method constructor blacklist <init>()V
    .registers 2

    .line 121
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 122
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->mCarrierSpnMap:Ljava/util/HashMap;

    .line 123
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->loadSpnOverrides()V

    .line 128
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->CarrierVirtualSpnMapByEfSpn:Ljava/util/HashMap;

    .line 129
    invoke-static {}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->loadVirtualSpnOverridesByEfSpn()V

    .line 132
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->CarrierVirtualSpnMapByImsi:Ljava/util/ArrayList;

    .line 133
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->loadVirtualSpnOverridesByImsi()V

    .line 136
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->CarrierVirtualSpnMapByEfPnn:Ljava/util/HashMap;

    .line 137
    invoke-static {}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->loadVirtualSpnOverridesByEfPnn()V

    .line 140
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->CarrierVirtualSpnMapByEfGid1:Ljava/util/HashMap;

    .line 141
    invoke-static {}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->loadVirtualSpnOverridesByEfGid1()V

    .line 143
    return-void
.end method

.method public static blacklist getInstance()Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;
    .registers 2

    .line 113
    sget-object v0, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->sInstSync:Ljava/lang/Object;

    monitor-enter v0

    .line 114
    :try_start_3
    sget-object v1, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->sInstance:Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;

    if-nez v1, :cond_e

    .line 115
    new-instance v1, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;

    invoke-direct {v1}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;-><init>()V

    sput-object v1, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->sInstance:Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;

    .line 117
    :cond_e
    sget-object v1, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->sInstance:Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;

    monitor-exit v0

    return-object v1

    .line 118
    :catchall_12
    move-exception v1

    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_12

    throw v1
.end method

.method private blacklist getSpnByNumeric(Ljava/lang/String;ZLandroid/content/Context;ZZI)Ljava/lang/String;
    .registers 37
    .param p1, "numeric"    # Ljava/lang/String;
    .param p2, "desireLongName"    # Z
    .param p3, "context"    # Landroid/content/Context;
    .param p4, "getCtSpn"    # Z
    .param p5, "getDefaultSpn"    # Z
    .param p6, "subId"    # I

    .line 623
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    const/4 v3, 0x0

    .line 624
    .local v3, "operName":Ljava/lang/String;
    invoke-static/range {p6 .. p6}, Landroid/telephony/SubscriptionManager;->getPhoneId(I)I

    move-result v4

    invoke-static {v4}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v4

    .line 625
    .local v4, "phone":Lcom/android/internal/telephony/Phone;
    const-string v5, ""

    .line 626
    .local v5, "imsi":Ljava/lang/String;
    const-string v6, "MtkSpnOverride"

    if-eqz v4, :cond_2f

    .line 627
    invoke-virtual {v4}, Lcom/android/internal/telephony/Phone;->getSubscriberId()Ljava/lang/String;

    move-result-object v5

    .line 628
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "getSpnByNumeric, imsi: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 631
    :cond_2f
    const-string v7, "99999"

    const-string v8, "46697"

    const-string v9, "46692"

    const-string v10, "46689"

    const-string v11, "46605"

    const-string v12, "46601"

    const-string v13, "46015"

    const-string v14, "46011"

    const-string v15, "46003"

    move-object/from16 v16, v3

    .end local v3    # "operName":Ljava/lang/String;
    .local v16, "operName":Ljava/lang/String;
    const-string v3, "46030"

    move-object/from16 v17, v4

    .end local v4    # "phone":Lcom/android/internal/telephony/Phone;
    .local v17, "phone":Lcom/android/internal/telephony/Phone;
    const-string v4, "45407"

    move-object/from16 v18, v6

    const-string v6, "46009"

    move-object/from16 v19, v7

    const-string v7, "46001"

    move-object/from16 v20, v8

    const-string v8, "46008"

    move-object/from16 v21, v9

    const-string v9, "46007"

    move-object/from16 v22, v10

    const-string v10, "46004"

    move-object/from16 v23, v11

    const-string v11, "46002"

    const-string v0, "46000"

    if-eqz p2, :cond_1c6

    .line 633
    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b7

    invoke-virtual {v1, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b7

    .line 634
    invoke-virtual {v1, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b4

    invoke-virtual {v1, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b4

    .line 635
    invoke-virtual {v1, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_87

    move-object/from16 v0, p0

    goto/16 :goto_1b9

    .line 637
    :cond_87
    invoke-virtual {v1, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a5

    invoke-virtual {v1, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a5

    .line 638
    invoke-virtual {v1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a2

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a3

    move-object/from16 v0, p0

    goto/16 :goto_1a7

    .line 640
    :cond_a3
    invoke-virtual {v1, v15}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_193

    invoke-virtual {v1, v14}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_193

    if-eqz p4, :cond_b5

    move-object/from16 v0, p0

    goto/16 :goto_195

    .line 642
    :cond_b5
    invoke-virtual {v1, v13}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ca

    .line 643
    const v0, 0x805002b

    invoke-virtual {v2, v0}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v0, p0

    .end local v16    # "operName":Ljava/lang/String;
    .restart local v3    # "operName":Ljava/lang/String;
    goto/16 :goto_333

    .line 644
    .end local v3    # "operName":Ljava/lang/String;
    .restart local v16    # "operName":Ljava/lang/String;
    :cond_ca
    invoke-virtual {v1, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e5

    move-object/from16 v0, p0

    invoke-direct {v0, v5}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->isAPTImsi(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_e7

    .line 645
    const v3, 0x805001f

    invoke-virtual {v2, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .end local v16    # "operName":Ljava/lang/String;
    .restart local v3    # "operName":Ljava/lang/String;
    goto/16 :goto_333

    .line 644
    .end local v3    # "operName":Ljava/lang/String;
    .restart local v16    # "operName":Ljava/lang/String;
    :cond_e5
    move-object/from16 v0, p0

    .line 646
    :cond_e7
    move-object/from16 v3, v23

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_fc

    .line 647
    const v3, 0x805002d

    invoke-virtual {v2, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .end local v16    # "operName":Ljava/lang/String;
    .restart local v3    # "operName":Ljava/lang/String;
    goto/16 :goto_333

    .line 648
    .end local v3    # "operName":Ljava/lang/String;
    .restart local v16    # "operName":Ljava/lang/String;
    :cond_fc
    move-object/from16 v3, v22

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_111

    .line 649
    const v3, 0x8050032

    invoke-virtual {v2, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .end local v16    # "operName":Ljava/lang/String;
    .restart local v3    # "operName":Ljava/lang/String;
    goto/16 :goto_333

    .line 650
    .end local v3    # "operName":Ljava/lang/String;
    .restart local v16    # "operName":Ljava/lang/String;
    :cond_111
    move-object/from16 v3, v21

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_126

    .line 651
    const v3, 0x8050020

    invoke-virtual {v2, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .end local v16    # "operName":Ljava/lang/String;
    .restart local v3    # "operName":Ljava/lang/String;
    goto/16 :goto_333

    .line 652
    .end local v3    # "operName":Ljava/lang/String;
    .restart local v16    # "operName":Ljava/lang/String;
    :cond_126
    move-object/from16 v3, v20

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_13b

    .line 653
    const v3, 0x8050021

    invoke-virtual {v2, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .end local v16    # "operName":Ljava/lang/String;
    .restart local v3    # "operName":Ljava/lang/String;
    goto/16 :goto_333

    .line 654
    .end local v3    # "operName":Ljava/lang/String;
    .restart local v16    # "operName":Ljava/lang/String;
    :cond_13b
    const-string v3, "99998"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_150

    .line 655
    const v3, 0x8050022

    invoke-virtual {v2, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .end local v16    # "operName":Ljava/lang/String;
    .restart local v3    # "operName":Ljava/lang/String;
    goto/16 :goto_333

    .line 656
    .end local v3    # "operName":Ljava/lang/String;
    .restart local v16    # "operName":Ljava/lang/String;
    :cond_150
    move-object/from16 v3, v19

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_165

    .line 657
    const v3, 0x8050023

    invoke-virtual {v2, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .end local v16    # "operName":Ljava/lang/String;
    .restart local v3    # "operName":Ljava/lang/String;
    goto/16 :goto_333

    .line 661
    .end local v3    # "operName":Ljava/lang/String;
    .restart local v16    # "operName":Ljava/lang/String;
    :cond_165
    if-eqz p5, :cond_179

    invoke-virtual/range {p0 .. p1}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->containsCarrier(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_179

    invoke-direct {v0, v5}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->isAPTImsi(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_179

    .line 662
    invoke-virtual/range {p0 .. p1}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->getSpn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .end local v16    # "operName":Ljava/lang/String;
    .restart local v3    # "operName":Ljava/lang/String;
    goto/16 :goto_333

    .line 664
    .end local v3    # "operName":Ljava/lang/String;
    .restart local v16    # "operName":Ljava/lang/String;
    :cond_179
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Can\'t find long operator name for "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v4, v18

    invoke-static {v4, v3}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_331

    .line 640
    :cond_193
    move-object/from16 v0, p0

    .line 641
    :goto_195
    const v3, 0x8050063

    invoke-virtual {v2, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .end local v16    # "operName":Ljava/lang/String;
    .restart local v3    # "operName":Ljava/lang/String;
    goto/16 :goto_333

    .line 638
    .end local v3    # "operName":Ljava/lang/String;
    .restart local v16    # "operName":Ljava/lang/String;
    :cond_1a2
    move-object/from16 v0, p0

    goto :goto_1a7

    .line 637
    :cond_1a5
    move-object/from16 v0, p0

    .line 639
    :goto_1a7
    const v3, 0x805001e

    invoke-virtual {v2, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .end local v16    # "operName":Ljava/lang/String;
    .restart local v3    # "operName":Ljava/lang/String;
    goto/16 :goto_333

    .line 634
    .end local v3    # "operName":Ljava/lang/String;
    .restart local v16    # "operName":Ljava/lang/String;
    :cond_1b4
    move-object/from16 v0, p0

    goto :goto_1b9

    .line 633
    :cond_1b7
    move-object/from16 v0, p0

    .line 636
    :goto_1b9
    const v3, 0x805001d

    invoke-virtual {v2, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .end local v16    # "operName":Ljava/lang/String;
    .restart local v3    # "operName":Ljava/lang/String;
    goto/16 :goto_333

    .line 668
    .end local v3    # "operName":Ljava/lang/String;
    .restart local v16    # "operName":Ljava/lang/String;
    :cond_1c6
    move-object/from16 v29, v18

    move-object/from16 v24, v19

    move-object/from16 v25, v20

    move-object/from16 v26, v21

    move-object/from16 v27, v22

    move-object/from16 v28, v23

    if-nez p2, :cond_32f

    .line 671
    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_321

    invoke-virtual {v1, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_321

    .line 672
    invoke-virtual {v1, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_31e

    invoke-virtual {v1, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_31e

    .line 673
    invoke-virtual {v1, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f6

    move-object/from16 v0, p0

    goto/16 :goto_323

    .line 675
    :cond_1f6
    invoke-virtual {v1, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_310

    invoke-virtual {v1, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_310

    .line 676
    invoke-virtual {v1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_30d

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_212

    move-object/from16 v0, p0

    goto/16 :goto_312

    .line 678
    :cond_212
    invoke-virtual {v1, v15}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2ff

    invoke-virtual {v1, v14}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2ff

    if-eqz p4, :cond_224

    move-object/from16 v0, p0

    goto/16 :goto_301

    .line 680
    :cond_224
    invoke-virtual {v1, v13}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_239

    .line 681
    const v0, 0x805002c

    invoke-virtual {v2, v0}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v0, p0

    .end local v16    # "operName":Ljava/lang/String;
    .restart local v3    # "operName":Ljava/lang/String;
    goto/16 :goto_333

    .line 682
    .end local v3    # "operName":Ljava/lang/String;
    .restart local v16    # "operName":Ljava/lang/String;
    :cond_239
    invoke-virtual {v1, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_254

    move-object/from16 v0, p0

    invoke-direct {v0, v5}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->isAPTImsi(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_256

    .line 683
    const v3, 0x8050026

    invoke-virtual {v2, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .end local v16    # "operName":Ljava/lang/String;
    .restart local v3    # "operName":Ljava/lang/String;
    goto/16 :goto_333

    .line 682
    .end local v3    # "operName":Ljava/lang/String;
    .restart local v16    # "operName":Ljava/lang/String;
    :cond_254
    move-object/from16 v0, p0

    .line 684
    :cond_256
    move-object/from16 v3, v28

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_26b

    .line 685
    const v3, 0x805002e

    invoke-virtual {v2, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .end local v16    # "operName":Ljava/lang/String;
    .restart local v3    # "operName":Ljava/lang/String;
    goto/16 :goto_333

    .line 686
    .end local v3    # "operName":Ljava/lang/String;
    .restart local v16    # "operName":Ljava/lang/String;
    :cond_26b
    move-object/from16 v3, v27

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_280

    .line 687
    const v3, 0x8050033

    invoke-virtual {v2, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .end local v16    # "operName":Ljava/lang/String;
    .restart local v3    # "operName":Ljava/lang/String;
    goto/16 :goto_333

    .line 688
    .end local v3    # "operName":Ljava/lang/String;
    .restart local v16    # "operName":Ljava/lang/String;
    :cond_280
    move-object/from16 v3, v26

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_295

    .line 689
    const v3, 0x8050027

    invoke-virtual {v2, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .end local v16    # "operName":Ljava/lang/String;
    .restart local v3    # "operName":Ljava/lang/String;
    goto/16 :goto_333

    .line 690
    .end local v3    # "operName":Ljava/lang/String;
    .restart local v16    # "operName":Ljava/lang/String;
    :cond_295
    move-object/from16 v3, v25

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2aa

    .line 691
    const v3, 0x8050028

    invoke-virtual {v2, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .end local v16    # "operName":Ljava/lang/String;
    .restart local v3    # "operName":Ljava/lang/String;
    goto/16 :goto_333

    .line 692
    .end local v3    # "operName":Ljava/lang/String;
    .restart local v16    # "operName":Ljava/lang/String;
    :cond_2aa
    const-string v3, "99997"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2bf

    .line 693
    const v3, 0x8050029

    invoke-virtual {v2, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .end local v16    # "operName":Ljava/lang/String;
    .restart local v3    # "operName":Ljava/lang/String;
    goto/16 :goto_333

    .line 694
    .end local v3    # "operName":Ljava/lang/String;
    .restart local v16    # "operName":Ljava/lang/String;
    :cond_2bf
    move-object/from16 v3, v24

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2d3

    .line 695
    const v3, 0x805002a

    invoke-virtual {v2, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .end local v16    # "operName":Ljava/lang/String;
    .restart local v3    # "operName":Ljava/lang/String;
    goto :goto_333

    .line 699
    .end local v3    # "operName":Ljava/lang/String;
    .restart local v16    # "operName":Ljava/lang/String;
    :cond_2d3
    if-eqz p5, :cond_2e6

    invoke-virtual/range {p0 .. p1}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->containsCarrier(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2e6

    invoke-direct {v0, v5}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->isAPTImsi(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2e6

    .line 700
    invoke-virtual/range {p0 .. p1}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->getSpn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .end local v16    # "operName":Ljava/lang/String;
    .restart local v3    # "operName":Ljava/lang/String;
    goto :goto_333

    .line 702
    .end local v3    # "operName":Ljava/lang/String;
    .restart local v16    # "operName":Ljava/lang/String;
    :cond_2e6
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Can\'t find short operator name for "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v4, v29

    invoke-static {v4, v3}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_331

    .line 678
    :cond_2ff
    move-object/from16 v0, p0

    .line 679
    :goto_301
    const v3, 0x8050064

    invoke-virtual {v2, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .end local v16    # "operName":Ljava/lang/String;
    .restart local v3    # "operName":Ljava/lang/String;
    goto :goto_333

    .line 676
    .end local v3    # "operName":Ljava/lang/String;
    .restart local v16    # "operName":Ljava/lang/String;
    :cond_30d
    move-object/from16 v0, p0

    goto :goto_312

    .line 675
    :cond_310
    move-object/from16 v0, p0

    .line 677
    :goto_312
    const v3, 0x8050025

    invoke-virtual {v2, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .end local v16    # "operName":Ljava/lang/String;
    .restart local v3    # "operName":Ljava/lang/String;
    goto :goto_333

    .line 672
    .end local v3    # "operName":Ljava/lang/String;
    .restart local v16    # "operName":Ljava/lang/String;
    :cond_31e
    move-object/from16 v0, p0

    goto :goto_323

    .line 671
    :cond_321
    move-object/from16 v0, p0

    .line 674
    :goto_323
    const v3, 0x8050024

    invoke-virtual {v2, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .end local v16    # "operName":Ljava/lang/String;
    .restart local v3    # "operName":Ljava/lang/String;
    goto :goto_333

    .line 668
    .end local v3    # "operName":Ljava/lang/String;
    .restart local v16    # "operName":Ljava/lang/String;
    :cond_32f
    move-object/from16 v0, p0

    .line 706
    :goto_331
    move-object/from16 v3, v16

    .end local v16    # "operName":Ljava/lang/String;
    .restart local v3    # "operName":Ljava/lang/String;
    :goto_333
    return-object v3
.end method

.method private blacklist imsiMatches(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 8
    .param p1, "imsiPatterns"    # Ljava/lang/String;
    .param p2, "imsiSIM"    # Ljava/lang/String;

    .line 397
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    .line 399
    .local v0, "len":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mvno match imsi = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 400
    const/4 v2, 0x0

    if-nez p2, :cond_15

    const-string v3, ""

    goto :goto_23

    :cond_15
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x6

    if-lt v3, v4, :cond_21

    invoke-virtual {p2, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    goto :goto_23

    :cond_21
    const-string v3, "xx"

    :goto_23
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "pattern = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 399
    const-string v3, "MtkSpnOverride"

    invoke-static {v3, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 402
    if-lez v0, :cond_44

    if-nez p2, :cond_3f

    goto :goto_44

    .line 403
    :cond_3f
    invoke-virtual {p2, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    return v1

    .line 402
    :cond_44
    :goto_44
    return v2
.end method

.method private blacklist isAPTImsi(Ljava/lang/String;)Z
    .registers 5
    .param p1, "imsi"    # Ljava/lang/String;

    .line 782
    const/4 v0, 0x0

    .line 783
    .local v0, "isAPTImsi":Z
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_18

    const-string v1, "4660116090"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_17

    const-string v1, "4660116091"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_18

    .line 784
    :cond_17
    const/4 v0, 0x1

    .line 786
    :cond_18
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isAPTImsi: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MtkSpnOverride"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 787
    return v0
.end method

.method private blacklist isForceGetCtSpnFromRes(ILjava/lang/String;Landroid/content/Context;Ljava/lang/String;)Z
    .registers 12
    .param p1, "subId"    # I
    .param p2, "numeric"    # Ljava/lang/String;
    .param p3, "context"    # Landroid/content/Context;
    .param p4, "mvnoOperName"    # Ljava/lang/String;

    .line 582
    const/4 v0, 0x0

    .line 583
    .local v0, "getFromResource":Z
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->getPhoneId(I)I

    move-result v1

    invoke-static {v1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v1

    .line 584
    .local v1, "phone":Lcom/android/internal/telephony/Phone;
    const v2, 0x805003e

    invoke-virtual {p3, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    .line 585
    .local v2, "ctName":Ljava/lang/String;
    invoke-static {p3}, Landroid/telephony/TelephonyManager;->from(Landroid/content/Context;)Landroid/telephony/TelephonyManager;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/telephony/TelephonyManager;->getSimOperatorName(I)Ljava/lang/String;

    move-result-object v3

    .line 586
    .local v3, "simCarrierName":Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ctName:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", simCarrierName:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", subId:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "MtkSpnOverride"

    invoke-static {v5, v4}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 588
    if-eqz v2, :cond_5c

    invoke-virtual {v2, p4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_56

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5c

    .line 589
    :cond_56
    const-string v4, "Get from resource."

    invoke-static {v5, v4}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 590
    const/4 v0, 0x1

    .line 593
    :cond_5c
    const-string v4, "20404"

    invoke-virtual {v4, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6c

    const-string v4, "45403"

    invoke-virtual {v4, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_81

    .line 594
    :cond_6c
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v4

    const/4 v6, 0x2

    if-ne v4, v6, :cond_81

    if-eqz v2, :cond_81

    .line 595
    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_81

    .line 596
    const-string v4, "Special handle for roaming case!"

    invoke-static {v5, v4}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 597
    const/4 v0, 0x1

    .line 600
    :cond_81
    return v0
.end method

.method private static blacklist isValidPath(Ljava/lang/String;)Z
    .registers 2
    .param p0, "path"    # Ljava/lang/String;

    .line 531
    sget-object v0, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->ALLOWED_PATH_CHARACTERS_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    return v0
.end method

.method private static blacklist loadVirtualSpnOverridesByEfGid1()V
    .registers 10

    .line 470
    const-string v0, "Exception in virtual-spn-conf-by-efgid1 parser "

    const-string v1, "loadVirtualSpnOverridesByEfGid1"

    const-string v2, "MtkSpnOverride"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 471
    const-string v1, "etc/virtual-spn-conf-by-efgid1.xml"

    invoke-static {v1}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->isValidPath(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_17

    .line 472
    const-string v0, "Invalid file path: etc/virtual-spn-conf-by-efgid1.xml"

    invoke-static {v2, v0}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 474
    return-void

    .line 477
    :cond_17
    new-instance v3, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getVendorDirectory()Ljava/io/File;

    move-result-object v4

    invoke-direct {v3, v4, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 481
    .local v3, "spnFile":Ljava/io/File;
    :try_start_20
    new-instance v4, Ljava/io/FileReader;

    invoke-direct {v4, v3}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V
    :try_end_25
    .catch Ljava/io/FileNotFoundException; {:try_start_20 .. :try_end_25} :catch_f6

    move-object v1, v4

    .line 487
    .local v1, "spnReader":Ljava/io/FileReader;
    nop

    .line 490
    :try_start_27
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v4

    .line 491
    .local v4, "parser":Lorg/xmlpull/v1/XmlPullParser;
    invoke-interface {v4, v1}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/Reader;)V

    .line 493
    const-string v5, "virtualSpnOverridesByEfGid1"

    invoke-static {v4, v5}, Lcom/android/internal/util/XmlUtils;->beginDocument(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V

    .line 496
    :goto_33
    invoke-static {v4}, Lcom/android/internal/util/XmlUtils;->nextElement(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 498
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v5

    .line 499
    .local v5, "name":Ljava/lang/String;
    const-string v6, "virtualSpnOverride"

    invoke-virtual {v6, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_40
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_27 .. :try_end_40} :catch_b7
    .catch Ljava/io/IOException; {:try_start_27 .. :try_end_40} :catch_96
    .catchall {:try_start_27 .. :try_end_40} :catchall_94

    if-nez v6, :cond_60

    .line 500
    nop

    .line 514
    .end local v4    # "parser":Lorg/xmlpull/v1/XmlPullParser;
    .end local v5    # "name":Ljava/lang/String;
    nop

    .line 515
    :try_start_44
    invoke-virtual {v1}, Ljava/io/FileReader;->close()V
    :try_end_47
    .catch Ljava/io/IOException; {:try_start_44 .. :try_end_47} :catch_49

    .line 519
    :goto_47
    goto/16 :goto_da

    .line 517
    :catch_49
    move-exception v4

    .line 518
    .local v4, "e":Ljava/io/IOException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    :goto_4f
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 520
    .end local v4    # "e":Ljava/io/IOException;
    goto/16 :goto_da

    .line 503
    .local v4, "parser":Lorg/xmlpull/v1/XmlPullParser;
    .restart local v5    # "name":Ljava/lang/String;
    :cond_60
    :try_start_60
    const-string v6, "mccmncgid1"

    const/4 v7, 0x0

    invoke-interface {v4, v7, v6}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 504
    .local v6, "mccmncgid1":Ljava/lang/String;
    const-string v8, "name"

    invoke-interface {v4, v7, v8}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 505
    .local v7, "spn":Ljava/lang/String;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "test mccmncgid1 = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", name = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v2, v8}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 506
    sget-object v8, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->CarrierVirtualSpnMapByEfGid1:Ljava/util/HashMap;

    invoke-virtual {v8, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_92
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_60 .. :try_end_92} :catch_b7
    .catch Ljava/io/IOException; {:try_start_60 .. :try_end_92} :catch_96
    .catchall {:try_start_60 .. :try_end_92} :catchall_94

    .line 507
    nop

    .end local v5    # "name":Ljava/lang/String;
    .end local v6    # "mccmncgid1":Ljava/lang/String;
    .end local v7    # "spn":Ljava/lang/String;
    goto :goto_33

    .line 513
    .end local v4    # "parser":Lorg/xmlpull/v1/XmlPullParser;
    :catchall_94
    move-exception v4

    goto :goto_db

    .line 510
    :catch_96
    move-exception v4

    .line 511
    .local v4, "e":Ljava/io/IOException;
    :try_start_97
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_ab
    .catchall {:try_start_97 .. :try_end_ab} :catchall_94

    .line 514
    .end local v4    # "e":Ljava/io/IOException;
    nop

    .line 515
    :try_start_ac
    invoke-virtual {v1}, Ljava/io/FileReader;->close()V
    :try_end_af
    .catch Ljava/io/IOException; {:try_start_ac .. :try_end_af} :catch_b0

    goto :goto_47

    .line 517
    :catch_b0
    move-exception v4

    .line 518
    .restart local v4    # "e":Ljava/io/IOException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    goto :goto_4f

    .line 508
    .end local v4    # "e":Ljava/io/IOException;
    :catch_b7
    move-exception v4

    .line 509
    .local v4, "e":Lorg/xmlpull/v1/XmlPullParserException;
    :try_start_b8
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_cc
    .catchall {:try_start_b8 .. :try_end_cc} :catchall_94

    .line 514
    .end local v4    # "e":Lorg/xmlpull/v1/XmlPullParserException;
    nop

    .line 515
    :try_start_cd
    invoke-virtual {v1}, Ljava/io/FileReader;->close()V
    :try_end_d0
    .catch Ljava/io/IOException; {:try_start_cd .. :try_end_d0} :catch_d2

    goto/16 :goto_47

    .line 517
    :catch_d2
    move-exception v4

    .line 518
    .local v4, "e":Ljava/io/IOException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    goto/16 :goto_4f

    .line 521
    .end local v4    # "e":Ljava/io/IOException;
    :goto_da
    return-void

    .line 514
    :goto_db
    nop

    .line 515
    :try_start_dc
    invoke-virtual {v1}, Ljava/io/FileReader;->close()V
    :try_end_df
    .catch Ljava/io/IOException; {:try_start_dc .. :try_end_df} :catch_e0

    .line 519
    goto :goto_f5

    .line 517
    :catch_e0
    move-exception v5

    .line 518
    .local v5, "e":Ljava/io/IOException;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 520
    .end local v5    # "e":Ljava/io/IOException;
    :goto_f5
    throw v4

    .line 482
    .end local v1    # "spnReader":Ljava/io/FileReader;
    :catch_f6
    move-exception v0

    .line 483
    .local v0, "e":Ljava/io/FileNotFoundException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Can\'t open "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 484
    invoke-static {}, Landroid/os/Environment;->getVendorDirectory()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 483
    invoke-static {v2, v1}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 486
    return-void
.end method

.method private static blacklist loadVirtualSpnOverridesByEfPnn()V
    .registers 10

    .line 408
    const-string v0, "Exception in virtual-spn-conf-by-efpnn parser "

    const-string v1, "loadVirtualSpnOverridesByEfPnn"

    const-string v2, "MtkSpnOverride"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 409
    const-string v1, "etc/virtual-spn-conf-by-efpnn.xml"

    invoke-static {v1}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->isValidPath(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_17

    .line 410
    const-string v0, "Invalid file path: etc/virtual-spn-conf-by-efpnn.xml"

    invoke-static {v2, v0}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 412
    return-void

    .line 415
    :cond_17
    new-instance v3, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getVendorDirectory()Ljava/io/File;

    move-result-object v4

    invoke-direct {v3, v4, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 419
    .local v3, "spnFile":Ljava/io/File;
    :try_start_20
    new-instance v4, Ljava/io/FileReader;

    invoke-direct {v4, v3}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V
    :try_end_25
    .catch Ljava/io/FileNotFoundException; {:try_start_20 .. :try_end_25} :catch_f6

    move-object v1, v4

    .line 425
    .local v1, "spnReader":Ljava/io/FileReader;
    nop

    .line 428
    :try_start_27
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v4

    .line 429
    .local v4, "parser":Lorg/xmlpull/v1/XmlPullParser;
    invoke-interface {v4, v1}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/Reader;)V

    .line 431
    const-string v5, "virtualSpnOverridesByEfPnn"

    invoke-static {v4, v5}, Lcom/android/internal/util/XmlUtils;->beginDocument(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V

    .line 434
    :goto_33
    invoke-static {v4}, Lcom/android/internal/util/XmlUtils;->nextElement(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 436
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v5

    .line 437
    .local v5, "name":Ljava/lang/String;
    const-string v6, "virtualSpnOverride"

    invoke-virtual {v6, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_40
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_27 .. :try_end_40} :catch_b7
    .catch Ljava/io/IOException; {:try_start_27 .. :try_end_40} :catch_96
    .catchall {:try_start_27 .. :try_end_40} :catchall_94

    if-nez v6, :cond_60

    .line 438
    nop

    .line 452
    .end local v4    # "parser":Lorg/xmlpull/v1/XmlPullParser;
    .end local v5    # "name":Ljava/lang/String;
    nop

    .line 453
    :try_start_44
    invoke-virtual {v1}, Ljava/io/FileReader;->close()V
    :try_end_47
    .catch Ljava/io/IOException; {:try_start_44 .. :try_end_47} :catch_49

    .line 457
    :goto_47
    goto/16 :goto_da

    .line 455
    :catch_49
    move-exception v4

    .line 456
    .local v4, "e":Ljava/io/IOException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    :goto_4f
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 458
    .end local v4    # "e":Ljava/io/IOException;
    goto/16 :goto_da

    .line 441
    .local v4, "parser":Lorg/xmlpull/v1/XmlPullParser;
    .restart local v5    # "name":Ljava/lang/String;
    :cond_60
    :try_start_60
    const-string v6, "mccmncpnn"

    const/4 v7, 0x0

    invoke-interface {v4, v7, v6}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 442
    .local v6, "mccmncpnn":Ljava/lang/String;
    const-string v8, "name"

    invoke-interface {v4, v7, v8}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 443
    .local v7, "spn":Ljava/lang/String;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "test mccmncpnn = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", name = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v2, v8}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 444
    sget-object v8, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->CarrierVirtualSpnMapByEfPnn:Ljava/util/HashMap;

    invoke-virtual {v8, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_92
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_60 .. :try_end_92} :catch_b7
    .catch Ljava/io/IOException; {:try_start_60 .. :try_end_92} :catch_96
    .catchall {:try_start_60 .. :try_end_92} :catchall_94

    .line 445
    nop

    .end local v5    # "name":Ljava/lang/String;
    .end local v6    # "mccmncpnn":Ljava/lang/String;
    .end local v7    # "spn":Ljava/lang/String;
    goto :goto_33

    .line 451
    .end local v4    # "parser":Lorg/xmlpull/v1/XmlPullParser;
    :catchall_94
    move-exception v4

    goto :goto_db

    .line 448
    :catch_96
    move-exception v4

    .line 449
    .local v4, "e":Ljava/io/IOException;
    :try_start_97
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_ab
    .catchall {:try_start_97 .. :try_end_ab} :catchall_94

    .line 452
    .end local v4    # "e":Ljava/io/IOException;
    nop

    .line 453
    :try_start_ac
    invoke-virtual {v1}, Ljava/io/FileReader;->close()V
    :try_end_af
    .catch Ljava/io/IOException; {:try_start_ac .. :try_end_af} :catch_b0

    goto :goto_47

    .line 455
    :catch_b0
    move-exception v4

    .line 456
    .restart local v4    # "e":Ljava/io/IOException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    goto :goto_4f

    .line 446
    .end local v4    # "e":Ljava/io/IOException;
    :catch_b7
    move-exception v4

    .line 447
    .local v4, "e":Lorg/xmlpull/v1/XmlPullParserException;
    :try_start_b8
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_cc
    .catchall {:try_start_b8 .. :try_end_cc} :catchall_94

    .line 452
    .end local v4    # "e":Lorg/xmlpull/v1/XmlPullParserException;
    nop

    .line 453
    :try_start_cd
    invoke-virtual {v1}, Ljava/io/FileReader;->close()V
    :try_end_d0
    .catch Ljava/io/IOException; {:try_start_cd .. :try_end_d0} :catch_d2

    goto/16 :goto_47

    .line 455
    :catch_d2
    move-exception v4

    .line 456
    .local v4, "e":Ljava/io/IOException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    goto/16 :goto_4f

    .line 459
    .end local v4    # "e":Ljava/io/IOException;
    :goto_da
    return-void

    .line 452
    :goto_db
    nop

    .line 453
    :try_start_dc
    invoke-virtual {v1}, Ljava/io/FileReader;->close()V
    :try_end_df
    .catch Ljava/io/IOException; {:try_start_dc .. :try_end_df} :catch_e0

    .line 457
    goto :goto_f5

    .line 455
    :catch_e0
    move-exception v5

    .line 456
    .local v5, "e":Ljava/io/IOException;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 458
    .end local v5    # "e":Ljava/io/IOException;
    :goto_f5
    throw v4

    .line 420
    .end local v1    # "spnReader":Ljava/io/FileReader;
    :catch_f6
    move-exception v0

    .line 421
    .local v0, "e":Ljava/io/FileNotFoundException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Can\'t open "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 422
    invoke-static {}, Landroid/os/Environment;->getVendorDirectory()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 421
    invoke-static {v2, v1}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 424
    return-void
.end method

.method private static blacklist loadVirtualSpnOverridesByEfSpn()V
    .registers 10

    .line 239
    const-string v0, "Exception in virtual-spn-conf-by-efspn parser "

    const-string v1, "loadVirtualSpnOverridesByEfSpn"

    const-string v2, "MtkSpnOverride"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 240
    const-string v1, "etc/virtual-spn-conf-by-efspn.xml"

    invoke-static {v1}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->isValidPath(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_17

    .line 241
    const-string v0, "Invalid file path: etc/virtual-spn-conf-by-efspn.xml"

    invoke-static {v2, v0}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 243
    return-void

    .line 246
    :cond_17
    new-instance v3, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getVendorDirectory()Ljava/io/File;

    move-result-object v4

    invoke-direct {v3, v4, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 250
    .local v3, "spnFile":Ljava/io/File;
    :try_start_20
    new-instance v4, Ljava/io/FileReader;

    invoke-direct {v4, v3}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V
    :try_end_25
    .catch Ljava/io/FileNotFoundException; {:try_start_20 .. :try_end_25} :catch_f6

    move-object v1, v4

    .line 256
    .local v1, "spnReader":Ljava/io/FileReader;
    nop

    .line 259
    :try_start_27
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v4

    .line 260
    .local v4, "parser":Lorg/xmlpull/v1/XmlPullParser;
    invoke-interface {v4, v1}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/Reader;)V

    .line 262
    const-string v5, "virtualSpnOverridesByEfSpn"

    invoke-static {v4, v5}, Lcom/android/internal/util/XmlUtils;->beginDocument(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V

    .line 265
    :goto_33
    invoke-static {v4}, Lcom/android/internal/util/XmlUtils;->nextElement(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 267
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v5

    .line 268
    .local v5, "name":Ljava/lang/String;
    const-string v6, "virtualSpnOverride"

    invoke-virtual {v6, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_40
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_27 .. :try_end_40} :catch_b7
    .catch Ljava/io/IOException; {:try_start_27 .. :try_end_40} :catch_96
    .catchall {:try_start_27 .. :try_end_40} :catchall_94

    if-nez v6, :cond_60

    .line 269
    nop

    .line 283
    .end local v4    # "parser":Lorg/xmlpull/v1/XmlPullParser;
    .end local v5    # "name":Ljava/lang/String;
    nop

    .line 284
    :try_start_44
    invoke-virtual {v1}, Ljava/io/FileReader;->close()V
    :try_end_47
    .catch Ljava/io/IOException; {:try_start_44 .. :try_end_47} :catch_49

    .line 288
    :goto_47
    goto/16 :goto_da

    .line 286
    :catch_49
    move-exception v4

    .line 287
    .local v4, "e":Ljava/io/IOException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    :goto_4f
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 289
    .end local v4    # "e":Ljava/io/IOException;
    goto/16 :goto_da

    .line 272
    .local v4, "parser":Lorg/xmlpull/v1/XmlPullParser;
    .restart local v5    # "name":Ljava/lang/String;
    :cond_60
    :try_start_60
    const-string v6, "mccmncspn"

    const/4 v7, 0x0

    invoke-interface {v4, v7, v6}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 273
    .local v6, "mccmncspn":Ljava/lang/String;
    const-string v8, "name"

    invoke-interface {v4, v7, v8}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 274
    .local v7, "spn":Ljava/lang/String;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "test mccmncspn = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", name = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v2, v8}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 275
    sget-object v8, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->CarrierVirtualSpnMapByEfSpn:Ljava/util/HashMap;

    invoke-virtual {v8, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_92
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_60 .. :try_end_92} :catch_b7
    .catch Ljava/io/IOException; {:try_start_60 .. :try_end_92} :catch_96
    .catchall {:try_start_60 .. :try_end_92} :catchall_94

    .line 276
    nop

    .end local v5    # "name":Ljava/lang/String;
    .end local v6    # "mccmncspn":Ljava/lang/String;
    .end local v7    # "spn":Ljava/lang/String;
    goto :goto_33

    .line 282
    .end local v4    # "parser":Lorg/xmlpull/v1/XmlPullParser;
    :catchall_94
    move-exception v4

    goto :goto_db

    .line 279
    :catch_96
    move-exception v4

    .line 280
    .local v4, "e":Ljava/io/IOException;
    :try_start_97
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_ab
    .catchall {:try_start_97 .. :try_end_ab} :catchall_94

    .line 283
    .end local v4    # "e":Ljava/io/IOException;
    nop

    .line 284
    :try_start_ac
    invoke-virtual {v1}, Ljava/io/FileReader;->close()V
    :try_end_af
    .catch Ljava/io/IOException; {:try_start_ac .. :try_end_af} :catch_b0

    goto :goto_47

    .line 286
    :catch_b0
    move-exception v4

    .line 287
    .restart local v4    # "e":Ljava/io/IOException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    goto :goto_4f

    .line 277
    .end local v4    # "e":Ljava/io/IOException;
    :catch_b7
    move-exception v4

    .line 278
    .local v4, "e":Lorg/xmlpull/v1/XmlPullParserException;
    :try_start_b8
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_cc
    .catchall {:try_start_b8 .. :try_end_cc} :catchall_94

    .line 283
    .end local v4    # "e":Lorg/xmlpull/v1/XmlPullParserException;
    nop

    .line 284
    :try_start_cd
    invoke-virtual {v1}, Ljava/io/FileReader;->close()V
    :try_end_d0
    .catch Ljava/io/IOException; {:try_start_cd .. :try_end_d0} :catch_d2

    goto/16 :goto_47

    .line 286
    :catch_d2
    move-exception v4

    .line 287
    .local v4, "e":Ljava/io/IOException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    goto/16 :goto_4f

    .line 290
    .end local v4    # "e":Ljava/io/IOException;
    :goto_da
    return-void

    .line 283
    :goto_db
    nop

    .line 284
    :try_start_dc
    invoke-virtual {v1}, Ljava/io/FileReader;->close()V
    :try_end_df
    .catch Ljava/io/IOException; {:try_start_dc .. :try_end_df} :catch_e0

    .line 288
    goto :goto_f5

    .line 286
    :catch_e0
    move-exception v5

    .line 287
    .local v5, "e":Ljava/io/IOException;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 289
    .end local v5    # "e":Ljava/io/IOException;
    :goto_f5
    throw v4

    .line 251
    .end local v1    # "spnReader":Ljava/io/FileReader;
    :catch_f6
    move-exception v0

    .line 252
    .local v0, "e":Ljava/io/FileNotFoundException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Can\'t open "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 253
    invoke-static {}, Landroid/os/Environment;->getVendorDirectory()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 252
    invoke-static {v2, v1}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 255
    return-void
.end method

.method private blacklist loadVirtualSpnOverridesByImsi()V
    .registers 11

    .line 301
    const-string v0, "Exception in virtual-spn-conf-by-imsi parser "

    const-string v1, "loadVirtualSpnOverridesByImsi"

    const-string v2, "MtkSpnOverride"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 302
    const-string v1, "etc/virtual-spn-conf-by-imsi.xml"

    invoke-static {v1}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->isValidPath(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_17

    .line 303
    const-string v0, "Invalid file path: etc/virtual-spn-conf-by-imsi.xml"

    invoke-static {v2, v0}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 304
    return-void

    .line 307
    :cond_17
    new-instance v3, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getVendorDirectory()Ljava/io/File;

    move-result-object v4

    invoke-direct {v3, v4, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 311
    .local v3, "spnFile":Ljava/io/File;
    :try_start_20
    new-instance v4, Ljava/io/FileReader;

    invoke-direct {v4, v3}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V
    :try_end_25
    .catch Ljava/io/FileNotFoundException; {:try_start_20 .. :try_end_25} :catch_fb

    move-object v1, v4

    .line 317
    .local v1, "spnReader":Ljava/io/FileReader;
    nop

    .line 320
    :try_start_27
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v4

    .line 321
    .local v4, "parser":Lorg/xmlpull/v1/XmlPullParser;
    invoke-interface {v4, v1}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/Reader;)V

    .line 323
    const-string v5, "virtualSpnOverridesByImsi"

    invoke-static {v4, v5}, Lcom/android/internal/util/XmlUtils;->beginDocument(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V

    .line 326
    :goto_33
    invoke-static {v4}, Lcom/android/internal/util/XmlUtils;->nextElement(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 328
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v5

    .line 329
    .local v5, "name":Ljava/lang/String;
    const-string v6, "virtualSpnOverride"

    invoke-virtual {v6, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_40
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_27 .. :try_end_40} :catch_bc
    .catch Ljava/io/IOException; {:try_start_27 .. :try_end_40} :catch_9b
    .catchall {:try_start_27 .. :try_end_40} :catchall_99

    if-nez v6, :cond_60

    .line 330
    nop

    .line 344
    .end local v4    # "parser":Lorg/xmlpull/v1/XmlPullParser;
    .end local v5    # "name":Ljava/lang/String;
    nop

    .line 345
    :try_start_44
    invoke-virtual {v1}, Ljava/io/FileReader;->close()V
    :try_end_47
    .catch Ljava/io/IOException; {:try_start_44 .. :try_end_47} :catch_49

    .line 349
    :goto_47
    goto/16 :goto_df

    .line 347
    :catch_49
    move-exception v4

    .line 348
    .local v4, "e":Ljava/io/IOException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    :goto_4f
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 350
    .end local v4    # "e":Ljava/io/IOException;
    goto/16 :goto_df

    .line 333
    .local v4, "parser":Lorg/xmlpull/v1/XmlPullParser;
    .restart local v5    # "name":Ljava/lang/String;
    :cond_60
    :try_start_60
    const-string v6, "imsipattern"

    const/4 v7, 0x0

    invoke-interface {v4, v7, v6}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 334
    .local v6, "imsipattern":Ljava/lang/String;
    const-string v8, "name"

    invoke-interface {v4, v7, v8}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 335
    .local v7, "spn":Ljava/lang/String;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "test imsipattern = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", name = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v2, v8}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 336
    iget-object v8, p0, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->CarrierVirtualSpnMapByImsi:Ljava/util/ArrayList;

    new-instance v9, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride$VirtualSpnByImsi;

    invoke-direct {v9, p0, v6, v7}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride$VirtualSpnByImsi;-><init>(Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_97
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_60 .. :try_end_97} :catch_bc
    .catch Ljava/io/IOException; {:try_start_60 .. :try_end_97} :catch_9b
    .catchall {:try_start_60 .. :try_end_97} :catchall_99

    .line 337
    nop

    .end local v5    # "name":Ljava/lang/String;
    .end local v6    # "imsipattern":Ljava/lang/String;
    .end local v7    # "spn":Ljava/lang/String;
    goto :goto_33

    .line 343
    .end local v4    # "parser":Lorg/xmlpull/v1/XmlPullParser;
    :catchall_99
    move-exception v4

    goto :goto_e0

    .line 340
    :catch_9b
    move-exception v4

    .line 341
    .local v4, "e":Ljava/io/IOException;
    :try_start_9c
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_b0
    .catchall {:try_start_9c .. :try_end_b0} :catchall_99

    .line 344
    .end local v4    # "e":Ljava/io/IOException;
    nop

    .line 345
    :try_start_b1
    invoke-virtual {v1}, Ljava/io/FileReader;->close()V
    :try_end_b4
    .catch Ljava/io/IOException; {:try_start_b1 .. :try_end_b4} :catch_b5

    goto :goto_47

    .line 347
    :catch_b5
    move-exception v4

    .line 348
    .restart local v4    # "e":Ljava/io/IOException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    goto :goto_4f

    .line 338
    .end local v4    # "e":Ljava/io/IOException;
    :catch_bc
    move-exception v4

    .line 339
    .local v4, "e":Lorg/xmlpull/v1/XmlPullParserException;
    :try_start_bd
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_d1
    .catchall {:try_start_bd .. :try_end_d1} :catchall_99

    .line 344
    .end local v4    # "e":Lorg/xmlpull/v1/XmlPullParserException;
    nop

    .line 345
    :try_start_d2
    invoke-virtual {v1}, Ljava/io/FileReader;->close()V
    :try_end_d5
    .catch Ljava/io/IOException; {:try_start_d2 .. :try_end_d5} :catch_d7

    goto/16 :goto_47

    .line 347
    :catch_d7
    move-exception v4

    .line 348
    .local v4, "e":Ljava/io/IOException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    goto/16 :goto_4f

    .line 351
    .end local v4    # "e":Ljava/io/IOException;
    :goto_df
    return-void

    .line 344
    :goto_e0
    nop

    .line 345
    :try_start_e1
    invoke-virtual {v1}, Ljava/io/FileReader;->close()V
    :try_end_e4
    .catch Ljava/io/IOException; {:try_start_e1 .. :try_end_e4} :catch_e5

    .line 349
    goto :goto_fa

    .line 347
    :catch_e5
    move-exception v5

    .line 348
    .local v5, "e":Ljava/io/IOException;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 350
    .end local v5    # "e":Ljava/io/IOException;
    :goto_fa
    throw v4

    .line 312
    .end local v1    # "spnReader":Ljava/io/FileReader;
    :catch_fb
    move-exception v0

    .line 313
    .local v0, "e":Ljava/io/FileNotFoundException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Can\'t open "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 314
    invoke-static {}, Landroid/os/Environment;->getVendorDirectory()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 313
    invoke-static {v2, v1}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 316
    return-void
.end method


# virtual methods
.method public blacklist containsCarrier(Ljava/lang/String;)Z
    .registers 3
    .param p1, "carrier"    # Ljava/lang/String;

    .line 766
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->mCarrierSpnMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public blacklist containsCarrierEx(Ljava/lang/String;)Z
    .registers 3
    .param p1, "carrier"    # Ljava/lang/String;

    .line 777
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->containsCarrier(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public blacklist getSpn(Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .param p1, "carrier"    # Ljava/lang/String;

    .line 770
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->mCarrierSpnMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getSpnByEfGid1(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .param p1, "mccmnc"    # Ljava/lang/String;
    .param p2, "gid1"    # Ljava/lang/String;

    .line 524
    if-eqz p1, :cond_2b

    if-eqz p2, :cond_2b

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2b

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_2b

    .line 527
    :cond_11
    sget-object v0, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->CarrierVirtualSpnMapByEfGid1:Ljava/util/HashMap;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0

    .line 525
    :cond_2b
    :goto_2b
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist getSpnByEfPnn(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .param p1, "mccmnc"    # Ljava/lang/String;
    .param p2, "pnn"    # Ljava/lang/String;

    .line 462
    if-eqz p1, :cond_2b

    if-eqz p2, :cond_2b

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2b

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_2b

    .line 465
    :cond_11
    sget-object v0, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->CarrierVirtualSpnMapByEfPnn:Ljava/util/HashMap;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0

    .line 463
    :cond_2b
    :goto_2b
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist getSpnByEfSpn(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .param p1, "mccmnc"    # Ljava/lang/String;
    .param p2, "spn"    # Ljava/lang/String;

    .line 293
    if-eqz p1, :cond_2b

    if-eqz p2, :cond_2b

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2b

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_2b

    .line 296
    :cond_11
    sget-object v0, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->CarrierVirtualSpnMapByEfSpn:Ljava/util/HashMap;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0

    .line 294
    :cond_2b
    :goto_2b
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist getSpnByImsi(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 9
    .param p1, "mccmnc"    # Ljava/lang/String;
    .param p2, "imsi"    # Ljava/lang/String;

    .line 354
    const/4 v0, 0x0

    if-eqz p1, :cond_81

    if-eqz p2, :cond_81

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_81

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_12

    goto :goto_81

    .line 358
    :cond_12
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_13
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->CarrierVirtualSpnMapByImsi:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_80

    .line 359
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->CarrierVirtualSpnMapByImsi:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride$VirtualSpnByImsi;

    .line 360
    .local v2, "vsbi":Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride$VirtualSpnByImsi;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getSpnByImsi(): mccmnc = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", imsi = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 361
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x6

    if-lt v4, v5, :cond_45

    const/4 v4, 0x0

    invoke-virtual {p2, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    goto :goto_47

    :cond_45
    const-string v4, "xx"

    :goto_47
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", pattern = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v2, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride$VirtualSpnByImsi;->pattern:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 360
    const-string v4, "MtkSpnOverride"

    invoke-static {v4, v3}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 364
    iget-object v3, v2, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride$VirtualSpnByImsi;->pattern:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v3, v4}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->imsiMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_7d

    .line 365
    iget-object v0, v2, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride$VirtualSpnByImsi;->name:Ljava/lang/String;

    return-object v0

    .line 358
    :cond_7d
    add-int/lit8 v1, v1, 0x1

    goto :goto_13

    .line 368
    .end local v1    # "i":I
    .end local v2    # "vsbi":Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride$VirtualSpnByImsi;
    :cond_80
    return-object v0

    .line 355
    :cond_81
    :goto_81
    return-object v0
.end method

.method public blacklist getSpnByNumeric(Ljava/lang/String;ZLandroid/content/Context;I)Ljava/lang/String;
    .registers 12
    .param p1, "numeric"    # Ljava/lang/String;
    .param p2, "desireLongName"    # Z
    .param p3, "context"    # Landroid/content/Context;
    .param p4, "subId"    # I

    .line 618
    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->getSpnByNumeric(Ljava/lang/String;ZLandroid/content/Context;ZZI)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getSpnByPattern(ILjava/lang/String;)Ljava/lang/String;
    .registers 8
    .param p1, "subId"    # I
    .param p2, "numeric"    # Ljava/lang/String;

    .line 552
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->getPhoneId(I)I

    move-result v0

    invoke-static {v0}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 553
    .local v0, "phone":Lcom/android/internal/telephony/Phone;
    const/4 v1, 0x0

    .line 555
    .local v1, "mvnoOperName":Ljava/lang/String;
    move-object v2, v0

    check-cast v2, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    .line 556
    const-string v3, "spn"

    invoke-virtual {v2, v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getMvnoPattern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 555
    invoke-virtual {p0, p2, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->getSpnByEfSpn(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 557
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "the result of searching mvnoOperName by EF_SPN: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "MtkSpnOverride"

    invoke-static {v3, v2}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 559
    if-nez v1, :cond_4e

    .line 560
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getSubscriberId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, p2, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->getSpnByImsi(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 561
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "the result of searching mvnoOperName by IMSI: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 564
    :cond_4e
    if-nez v1, :cond_73

    .line 565
    move-object v2, v0

    check-cast v2, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    .line 566
    const-string v4, "pnn"

    invoke-virtual {v2, v4}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getMvnoPattern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 565
    invoke-virtual {p0, p2, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->getSpnByEfPnn(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 567
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "the result of searching mvnoOperName by EF_PNN: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 570
    :cond_73
    if-nez v1, :cond_98

    .line 571
    move-object v2, v0

    check-cast v2, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    .line 572
    const-string v4, "gid"

    invoke-virtual {v2, v4}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getMvnoPattern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 571
    invoke-virtual {p0, p2, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->getSpnByEfGid1(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 573
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "the result of searching mvnoOperName by EF_GID1: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 576
    :cond_98
    return-object v1
.end method

.method public blacklist isOperatorMvnoForImsi(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 9
    .param p1, "mccmnc"    # Ljava/lang/String;
    .param p2, "imsi"    # Ljava/lang/String;

    .line 372
    const/4 v0, 0x0

    if-eqz p1, :cond_81

    if-eqz p2, :cond_81

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_81

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_12

    goto :goto_81

    .line 377
    :cond_12
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_13
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->CarrierVirtualSpnMapByImsi:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_80

    .line 378
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->CarrierVirtualSpnMapByImsi:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride$VirtualSpnByImsi;

    .line 379
    .local v2, "vsbi":Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride$VirtualSpnByImsi;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isOperatorMvnoForImsi(): mccmnc = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", imsi = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 380
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x6

    if-lt v4, v5, :cond_45

    .line 381
    const/4 v4, 0x0

    invoke-virtual {p2, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    goto :goto_47

    :cond_45
    const-string v4, "xx"

    :goto_47
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", pattern = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v2, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride$VirtualSpnByImsi;->pattern:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 379
    const-string v4, "MtkSpnOverride"

    invoke-static {v4, v3}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 383
    iget-object v3, v2, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride$VirtualSpnByImsi;->pattern:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v3, v4}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->imsiMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_7d

    .line 384
    iget-object v0, v2, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride$VirtualSpnByImsi;->pattern:Ljava/lang/String;

    return-object v0

    .line 377
    :cond_7d
    add-int/lit8 v1, v1, 0x1

    goto :goto_13

    .line 387
    .end local v1    # "i":I
    .end local v2    # "vsbi":Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride$VirtualSpnByImsi;
    :cond_80
    return-object v0

    .line 373
    :cond_81
    :goto_81
    return-object v0
.end method

.method protected blacklist loadSpnOverrides()V
    .registers 11

    .line 148
    const-string v0, "Exception in spn-conf parser "

    const-string v1, "loadSpnOverrides"

    const-string v2, "MtkSpnOverride"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 149
    const/4 v1, 0x0

    .line 151
    .local v1, "spnFile":Ljava/io/File;
    const-string v3, "etc/spn-conf.xml"

    invoke-static {v3}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->isValidPath(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_18

    .line 152
    const-string v0, "Invalid file path: etc/spn-conf.xml"

    invoke-static {v2, v0}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    return-void

    .line 156
    :cond_18
    const-string v4, "telephony/spn-conf.xml"

    invoke-static {v4}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->isValidPath(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_26

    .line 157
    const-string v0, "Invalid file path: telephony/spn-conf.xml"

    invoke-static {v2, v0}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 158
    return-void

    .line 161
    :cond_26
    const-string v5, "persist.vendor.operator.optr"

    const-string v6, ""

    invoke-static {v5, v6}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "OP09"

    invoke-virtual {v6, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_58

    .line 162
    new-instance v5, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getVendorDirectory()Ljava/io/File;

    move-result-object v6

    const-string v7, "etc/spn-conf-op09.xml"

    invoke-direct {v5, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v1, v5

    .line 164
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_62

    .line 165
    const-string v5, "No spn-conf-op09.xml file"

    invoke-static {v2, v5}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 166
    new-instance v5, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getSystemExtDirectory()Ljava/io/File;

    move-result-object v6

    invoke-direct {v5, v6, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v1, v5

    goto :goto_62

    .line 170
    :cond_58
    new-instance v5, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getSystemExtDirectory()Ljava/io/File;

    move-result-object v6

    invoke-direct {v5, v6, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v1, v5

    .line 173
    :cond_62
    :goto_62
    new-instance v3, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getOemDirectory()Ljava/io/File;

    move-result-object v5

    invoke-direct {v3, v5, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 176
    .local v3, "oemSpnFile":Ljava/io/File;
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_a4

    .line 178
    invoke-virtual {v3}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    .line 179
    .local v4, "oemSpnTime":J
    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    .line 180
    .local v6, "sysSpnTime":J
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "SPN Timestamp: oemTime = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " sysTime = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v2, v8}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    cmp-long v8, v4, v6

    if-lez v8, :cond_a3

    .line 185
    const-string v8, "SPN in OEM image is newer than System image"

    invoke-static {v2, v8}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    move-object v1, v3

    .line 188
    .end local v4    # "oemSpnTime":J
    .end local v6    # "sysSpnTime":J
    :cond_a3
    goto :goto_c4

    .line 190
    :cond_a4
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "No SPN in OEM image = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " Load SPN from system image"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    :goto_c4
    :try_start_c4
    new-instance v4, Ljava/io/FileReader;

    invoke-direct {v4, v1}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V
    :try_end_c9
    .catch Ljava/io/FileNotFoundException; {:try_start_c4 .. :try_end_c9} :catch_175

    .line 199
    .local v4, "spnReader":Ljava/io/FileReader;
    nop

    .line 202
    :try_start_ca
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v5

    .line 203
    .local v5, "parser":Lorg/xmlpull/v1/XmlPullParser;
    invoke-interface {v5, v4}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/Reader;)V

    .line 205
    const-string v6, "spnOverrides"

    invoke-static {v5, v6}, Lcom/android/internal/util/XmlUtils;->beginDocument(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V

    .line 208
    :goto_d6
    invoke-static {v5}, Lcom/android/internal/util/XmlUtils;->nextElement(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 210
    invoke-interface {v5}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v6

    .line 211
    .local v6, "name":Ljava/lang/String;
    const-string v7, "spnOverride"

    invoke-virtual {v7, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7
    :try_end_e3
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_ca .. :try_end_e3} :catch_138
    .catch Ljava/io/IOException; {:try_start_ca .. :try_end_e3} :catch_117
    .catchall {:try_start_ca .. :try_end_e3} :catchall_115

    if-nez v7, :cond_101

    .line 212
    nop

    .line 226
    .end local v5    # "parser":Lorg/xmlpull/v1/XmlPullParser;
    .end local v6    # "name":Ljava/lang/String;
    nop

    .line 227
    :try_start_e7
    invoke-virtual {v4}, Ljava/io/FileReader;->close()V
    :try_end_ea
    .catch Ljava/io/IOException; {:try_start_e7 .. :try_end_ea} :catch_eb

    .line 231
    :goto_ea
    goto :goto_159

    .line 229
    :catch_eb
    move-exception v5

    .line 230
    .local v5, "e":Ljava/io/IOException;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    :goto_f1
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 232
    .end local v5    # "e":Ljava/io/IOException;
    goto :goto_159

    .line 215
    .local v5, "parser":Lorg/xmlpull/v1/XmlPullParser;
    .restart local v6    # "name":Ljava/lang/String;
    :cond_101
    :try_start_101
    const-string v7, "numeric"

    const/4 v8, 0x0

    invoke-interface {v5, v8, v7}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 216
    .local v7, "numeric":Ljava/lang/String;
    const-string v9, "spn"

    invoke-interface {v5, v8, v9}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 218
    .local v8, "data":Ljava/lang/String;
    iget-object v9, p0, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->mCarrierSpnMap:Ljava/util/HashMap;

    invoke-virtual {v9, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_113
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_101 .. :try_end_113} :catch_138
    .catch Ljava/io/IOException; {:try_start_101 .. :try_end_113} :catch_117
    .catchall {:try_start_101 .. :try_end_113} :catchall_115

    .line 219
    nop

    .end local v6    # "name":Ljava/lang/String;
    .end local v7    # "numeric":Ljava/lang/String;
    .end local v8    # "data":Ljava/lang/String;
    goto :goto_d6

    .line 225
    .end local v5    # "parser":Lorg/xmlpull/v1/XmlPullParser;
    :catchall_115
    move-exception v5

    goto :goto_15a

    .line 222
    :catch_117
    move-exception v5

    .line 223
    .local v5, "e":Ljava/io/IOException;
    :try_start_118
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_12c
    .catchall {:try_start_118 .. :try_end_12c} :catchall_115

    .line 226
    .end local v5    # "e":Ljava/io/IOException;
    nop

    .line 227
    :try_start_12d
    invoke-virtual {v4}, Ljava/io/FileReader;->close()V
    :try_end_130
    .catch Ljava/io/IOException; {:try_start_12d .. :try_end_130} :catch_131

    goto :goto_ea

    .line 229
    :catch_131
    move-exception v5

    .line 230
    .restart local v5    # "e":Ljava/io/IOException;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    goto :goto_f1

    .line 220
    .end local v5    # "e":Ljava/io/IOException;
    :catch_138
    move-exception v5

    .line 221
    .local v5, "e":Lorg/xmlpull/v1/XmlPullParserException;
    :try_start_139
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_14d
    .catchall {:try_start_139 .. :try_end_14d} :catchall_115

    .line 226
    .end local v5    # "e":Lorg/xmlpull/v1/XmlPullParserException;
    nop

    .line 227
    :try_start_14e
    invoke-virtual {v4}, Ljava/io/FileReader;->close()V
    :try_end_151
    .catch Ljava/io/IOException; {:try_start_14e .. :try_end_151} :catch_152

    goto :goto_ea

    .line 229
    :catch_152
    move-exception v5

    .line 230
    .local v5, "e":Ljava/io/IOException;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    goto :goto_f1

    .line 233
    .end local v5    # "e":Ljava/io/IOException;
    :goto_159
    return-void

    .line 226
    :goto_15a
    nop

    .line 227
    :try_start_15b
    invoke-virtual {v4}, Ljava/io/FileReader;->close()V
    :try_end_15e
    .catch Ljava/io/IOException; {:try_start_15b .. :try_end_15e} :catch_15f

    .line 231
    goto :goto_174

    .line 229
    :catch_15f
    move-exception v6

    .line 230
    .local v6, "e":Ljava/io/IOException;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 232
    .end local v6    # "e":Ljava/io/IOException;
    :goto_174
    throw v5

    .line 196
    .end local v4    # "spnReader":Ljava/io/FileReader;
    :catch_175
    move-exception v0

    .line 197
    .local v0, "e":Ljava/io/FileNotFoundException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Can not open "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 198
    return-void
.end method

.method public blacklist lookupOperatorName(ILjava/lang/String;ZLandroid/content/Context;)Ljava/lang/String;
    .registers 11
    .param p1, "subId"    # I
    .param p2, "numeric"    # Ljava/lang/String;
    .param p3, "desireLongName"    # Z
    .param p4, "context"    # Landroid/content/Context;

    .line 752
    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    move-object v5, p2

    invoke-virtual/range {v0 .. v5}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->lookupOperatorName(ILjava/lang/String;ZLandroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public blacklist lookupOperatorName(ILjava/lang/String;ZLandroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 16
    .param p1, "subId"    # I
    .param p2, "numeric"    # Ljava/lang/String;
    .param p3, "desireLongName"    # Z
    .param p4, "context"    # Landroid/content/Context;
    .param p5, "defaultName"    # Ljava/lang/String;

    .line 722
    const/4 v0, 0x0

    .line 725
    .local v0, "operName":Ljava/lang/String;
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->getPhoneId(I)I

    move-result v1

    invoke-static {v1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v1

    .line 726
    .local v1, "phone":Lcom/android/internal/telephony/Phone;
    if-nez v1, :cond_13

    .line 727
    const-string v2, "MtkSpnOverride"

    const-string v3, "lookupOperatorName getPhone null"

    invoke-static {v2, v3}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 728
    return-object p5

    .line 732
    :cond_13
    invoke-virtual {p0, p1, p2}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->getSpnByPattern(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 735
    invoke-direct {p0, p1, p2, p4, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->isForceGetCtSpnFromRes(ILjava/lang/String;Landroid/content/Context;Ljava/lang/String;)Z

    move-result v9

    .line 738
    .local v9, "getCtSpn":Z
    if-eqz v0, :cond_1f

    if-eqz v9, :cond_2a

    .line 739
    :cond_1f
    const/4 v7, 0x1

    move-object v2, p0

    move-object v3, p2

    move v4, p3

    move-object v5, p4

    move v6, v9

    move v8, p1

    invoke-direct/range {v2 .. v8}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->getSpnByNumeric(Ljava/lang/String;ZLandroid/content/Context;ZZI)Ljava/lang/String;

    move-result-object v0

    .line 743
    :cond_2a
    if-nez v0, :cond_2e

    move-object v2, p5

    goto :goto_2f

    :cond_2e
    move-object v2, v0

    :goto_2f
    return-object v2
.end method

.method public blacklist lookupOperatorNameForDisplayName(ILjava/lang/String;ZLandroid/content/Context;)Ljava/lang/String;
    .registers 11
    .param p1, "subId"    # I
    .param p2, "numeric"    # Ljava/lang/String;
    .param p3, "desireLongName"    # Z
    .param p4, "context"    # Landroid/content/Context;

    .line 761
    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->lookupOperatorName(ILjava/lang/String;ZLandroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
