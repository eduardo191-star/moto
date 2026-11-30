.class public Lcom/android/server/sar/ModemSarUtils;
.super Ljava/lang/Object;
.source "ModemSarUtils.java"


# static fields
.field private static final ATCMD_ATTR:Ljava/lang/String; = "AT"

.field private static final CATEGORY_ATTR:Ljava/lang/String; = "Category"

.field private static final HAWAII_P:Ljava/lang/String; = "fogo"

.field private static final RF_DOWN_TO_RESTORE:Ljava/lang/String; = "AT+ERFTX=4"

.field private static final ROOT_ATCMD_CONF:Ljava/lang/String; = "ATCMD"

.field private static final TABLE_PATH_RF1:Ljava/lang/String; = "/system/etc/atcmd-table-rf1.xml"

.field private static final TABLE_PATH_RF1_FACTORY:Ljava/lang/String; = "/system/etc/atcmd-table-rf1-factory.xml"

.field private static final TABLE_PATH_RF2:Ljava/lang/String; = "/system/etc/atcmd-table-rf2.xml"

.field private static final TABLE_PATH_RF3:Ljava/lang/String; = "/system/etc/atcmd-table-rf3.xml"

.field private static final TABLE_PATH_SKU10:Ljava/lang/String; = "/system/etc/atcmd-table-sku10-noNFC.xml"

.field private static final TABLE_PATH_SKU10_lite_lite:Ljava/lang/String; = "/system/etc/atcmd-table-sku10.xml"

.field private static final TABLE_PATH_SKU11_lite_lite:Ljava/lang/String; = "/system/etc/atcmd-table-sku11.xml"

.field private static final TABLE_PATH_SKU6:Ljava/lang/String; = "/system/etc/atcmd-table-sku6.xml"

.field private static final TABLE_PATH_SKU7:Ljava/lang/String; = "/system/etc/atcmd-table-sku7.xml"

.field private static final TABLE_PATH_SKU9:Ljava/lang/String; = "/system/etc/atcmd-table-sku9-noNFC.xml"

.field private static final TAG:Ljava/lang/String; = "ModemSarUtils"

.field private static sInstance:Lcom/android/server/sar/ModemSarUtils;


# instance fields
.field private final DEBUG:Z

.field private final IS_FACTORY_PROP:Z

.field private final mContext:Landroid/content/Context;

.field private final mDebugParser:Z

.field private mInit:Z

.field private final mProductHawaiiPl:Ljava/lang/String;

.field private final mSkuProperty:Ljava/lang/String;

.field private final mTable:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private final mTelephonyManager:Landroid/telephony/TelephonyManager;

.field private final mTestSku:Ljava/lang/String;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    const-string/jumbo v0, "ro.odm.factory_mode"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/sar/ModemSarUtils;->IS_FACTORY_PROP:Z

    .line 43
    const-string/jumbo v0, "ro.compile.product"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/sar/ModemSarUtils;->mProductHawaiiPl:Ljava/lang/String;

    .line 44
    const-string/jumbo v0, "persist.jcf.ft.sar.sku"

    const-string v2, ""

    invoke-static {v0, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/sar/ModemSarUtils;->mTestSku:Ljava/lang/String;

    .line 45
    const-string/jumbo v0, "ro.boot.hardware.sku"

    invoke-static {v0, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/sar/ModemSarUtils;->mSkuProperty:Ljava/lang/String;

    .line 46
    const-string/jumbo v0, "persist.jcf.ft.sar.debug"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/sar/ModemSarUtils;->DEBUG:Z

    .line 47
    iput-boolean v1, p0, Lcom/android/server/sar/ModemSarUtils;->mInit:Z

    .line 48
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/sar/ModemSarUtils;->mTable:Ljava/util/Map;

    .line 52
    const-string v0, "ModemSarUtils"

    const/4 v2, 0x3

    invoke-static {v0, v2}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_4e

    const-string/jumbo v0, "persist.jcf.ft.sar.sensor.debug"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_4f

    :cond_4e
    const/4 v1, 0x1

    :cond_4f
    iput-boolean v1, p0, Lcom/android/server/sar/ModemSarUtils;->mDebugParser:Z

    .line 69
    iput-object p1, p0, Lcom/android/server/sar/ModemSarUtils;->mContext:Landroid/content/Context;

    .line 70
    iget-object v0, p0, Lcom/android/server/sar/ModemSarUtils;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    iput-object v0, p0, Lcom/android/server/sar/ModemSarUtils;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 71
    return-void
.end method

.method private getFilePathBySku()Ljava/lang/String;
    .registers 5

    .line 168
    invoke-virtual {p0}, Lcom/android/server/sar/ModemSarUtils;->getSoftwareSku()Ljava/lang/String;

    move-result-object v0

    .line 169
    .local v0, "sku":Ljava/lang/String;
    iget-boolean v1, p0, Lcom/android/server/sar/ModemSarUtils;->DEBUG:Z

    if-eqz v1, :cond_28

    .line 170
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getFilePathBySku sku "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", mTestSku "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/sar/ModemSarUtils;->mTestSku:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ModemSarUtils"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 172
    :cond_28
    invoke-virtual {p0}, Lcom/android/server/sar/ModemSarUtils;->isFogo4G()Z

    move-result v1

    const-string v2, "/system/etc/atcmd-table-sku6.xml"

    if-eqz v1, :cond_a6

    .line 173
    iget-boolean v1, p0, Lcom/android/server/sar/ModemSarUtils;->IS_FACTORY_PROP:Z

    if-eqz v1, :cond_37

    .line 174
    const-string v1, "/system/etc/atcmd-table-rf1-factory.xml"

    return-object v1

    .line 176
    :cond_37
    const-string v1, "XT2423-1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    const-string v3, "/system/etc/atcmd-table-rf1.xml"

    nop

    if-nez v1, :cond_a5

    .line 177
    const-string v1, "XT2423-6"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    nop

    if-nez v1, :cond_a5

    .line 178
    const-string v1, "XT2425-1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    nop

    if-nez v1, :cond_a5

    .line 179
    const-string v1, "XT2425-5"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5d

    goto :goto_a5

    .line 181
    :cond_5d
    const-string v1, "XT2423-3"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    nop

    if-nez v1, :cond_a2

    .line 182
    const-string v1, "XT2425-4"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6f

    goto :goto_a2

    .line 184
    :cond_6f
    const-string v1, "XT2423-2"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    nop

    if-nez v1, :cond_9f

    .line 185
    const-string v1, "XT2423-5"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    nop

    if-nez v1, :cond_9f

    .line 186
    const-string v1, "XT2425-3"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8a

    goto :goto_9f

    .line 188
    :cond_8a
    const-string v1, "XT2423-4"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_93

    .line 189
    return-object v2

    .line 190
    :cond_93
    const-string v1, "XT2425-2"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9e

    .line 191
    const-string v1, "/system/etc/atcmd-table-sku9-noNFC.xml"

    return-object v1

    .line 195
    :cond_9e
    return-object v3

    .line 187
    :cond_9f
    :goto_9f
    const-string v1, "/system/etc/atcmd-table-rf3.xml"

    return-object v1

    .line 183
    :cond_a2
    :goto_a2
    const-string v1, "/system/etc/atcmd-table-rf2.xml"

    return-object v1

    .line 180
    :cond_a5
    :goto_a5
    return-object v3

    .line 197
    :cond_a6
    const-string v1, "RF2"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_af

    .line 198
    return-object v2

    .line 199
    :cond_af
    const-string v1, "RF3"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_ba

    .line 200
    const-string v1, "/system/etc/atcmd-table-sku7.xml"

    return-object v1

    .line 201
    :cond_ba
    const-string v1, "RF2-SKU11"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c5

    .line 202
    const-string v1, "/system/etc/atcmd-table-sku11.xml"

    return-object v1

    .line 203
    :cond_c5
    const-string v1, "RF2-SKU10"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d0

    .line 204
    const-string v1, "/system/etc/atcmd-table-sku10.xml"

    return-object v1

    .line 206
    :cond_d0
    return-object v2
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/android/server/sar/ModemSarUtils;
    .registers 2
    .param p0, "context"    # Landroid/content/Context;

    .line 62
    sget-object v0, Lcom/android/server/sar/ModemSarUtils;->sInstance:Lcom/android/server/sar/ModemSarUtils;

    if-nez v0, :cond_b

    .line 63
    new-instance v0, Lcom/android/server/sar/ModemSarUtils;

    invoke-direct {v0, p0}, Lcom/android/server/sar/ModemSarUtils;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/android/server/sar/ModemSarUtils;->sInstance:Lcom/android/server/sar/ModemSarUtils;

    .line 65
    :cond_b
    sget-object v0, Lcom/android/server/sar/ModemSarUtils;->sInstance:Lcom/android/server/sar/ModemSarUtils;

    return-object v0
.end method

.method private sendAtCmd(Ljava/lang/String;)V
    .registers 2
    .param p1, "cmd"    # Ljava/lang/String;

    .line 98
    nop

    .line 99
    nop

    .line 103
    return-void
.end method

.method private static sendBroadcastToApp(Landroid/content/Context;I)V
    .registers 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "table"    # I

    .line 90
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.action.grip_table_sar"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 91
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.android.settings"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 92
    const-string/jumbo v1, "table"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 93
    sget-object v1, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 94
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "sendBroadcastToApp setTable table:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ModemSarUtils"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    return-void
.end method


# virtual methods
.method public getSoftwareSku()Ljava/lang/String;
    .registers 2

    .line 164
    iget-object v0, p0, Lcom/android/server/sar/ModemSarUtils;->mTestSku:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/android/server/sar/ModemSarUtils;->mSkuProperty:Ljava/lang/String;

    goto :goto_d

    :cond_b
    iget-object v0, p0, Lcom/android/server/sar/ModemSarUtils;->mTestSku:Ljava/lang/String;

    :goto_d
    return-object v0
.end method

.method public initTable()V
    .registers 16

    .line 106
    iget-boolean v0, p0, Lcom/android/server/sar/ModemSarUtils;->mInit:Z

    if-nez v0, :cond_c7

    .line 107
    const-string v0, "ModemSarUtils"

    const-string/jumbo v1, "initTable"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    const/4 v2, 0x1

    :try_start_d
    new-instance v3, Ljava/io/File;

    invoke-direct {p0}, Lcom/android/server/sar/ModemSarUtils;->getFilePathBySku()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 110
    .local v3, "file":Ljava/io/File;
    new-instance v4, Ljava/io/FileReader;

    invoke-direct {v4, v3}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    .line 111
    .local v4, "fr":Ljava/io/FileReader;
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v5

    .line 112
    .local v5, "parser":Lorg/xmlpull/v1/XmlPullParser;
    invoke-interface {v5, v4}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/Reader;)V

    .line 114
    invoke-interface {v5}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v6
    :try_end_26
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_26} :catch_5c
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_d .. :try_end_26} :catch_5c

    .line 115
    .local v6, "eventType":I
    const/4 v7, 0x0

    .line 116
    .local v7, "category":Ljava/lang/String;
    const/4 v8, 0x0

    .line 117
    .local v8, "atCmd":Ljava/lang/String;
    :goto_28
    if-eq v6, v2, :cond_bd

    .line 118
    const-string v9, "ATCMD"

    packed-switch v6, :pswitch_data_c8

    goto/16 :goto_b6

    .line 135
    :pswitch_31
    :try_start_31
    invoke-interface {v5}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_b6

    .line 136
    if-eqz v7, :cond_b6

    const-string/jumbo v9, "table"

    invoke-virtual {v7, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_b6

    .line 137
    iget-object v9, p0, Lcom/android/server/sar/ModemSarUtils;->mTable:Ljava/util/Map;

    invoke-interface {v9, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    .line 138
    .local v9, "atCmdList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-nez v9, :cond_5e

    .line 139
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    move-object v9, v10

    .line 140
    iget-object v10, p0, Lcom/android/server/sar/ModemSarUtils;->mTable:Ljava/util/Map;

    invoke-interface {v10, v7, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5e

    .line 152
    .end local v3    # "file":Ljava/io/File;
    .end local v4    # "fr":Ljava/io/FileReader;
    .end local v5    # "parser":Lorg/xmlpull/v1/XmlPullParser;
    .end local v6    # "eventType":I
    .end local v7    # "category":Ljava/lang/String;
    .end local v8    # "atCmd":Ljava/lang/String;
    .end local v9    # "atCmdList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :catch_5c
    move-exception v3

    goto :goto_c1

    .line 142
    .restart local v3    # "file":Ljava/io/File;
    .restart local v4    # "fr":Ljava/io/FileReader;
    .restart local v5    # "parser":Lorg/xmlpull/v1/XmlPullParser;
    .restart local v6    # "eventType":I
    .restart local v7    # "category":Ljava/lang/String;
    .restart local v8    # "atCmd":Ljava/lang/String;
    .restart local v9    # "atCmdList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_5e
    :goto_5e
    if-eqz v8, :cond_b6

    .line 143
    invoke-interface {v9, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b6

    .line 120
    .end local v9    # "atCmdList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :pswitch_64
    invoke-interface {v5}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_b6

    .line 121
    invoke-interface {v5}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v9

    .line 122
    .local v9, "attrNum":I
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_73
    if-ge v10, v9, :cond_b4

    .line 123
    invoke-interface {v5, v10}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v11

    .line 124
    .local v11, "name":Ljava/lang/String;
    invoke-interface {v5, v10}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v12

    .line 125
    .local v12, "value":Ljava/lang/String;
    iget-boolean v13, p0, Lcom/android/server/sar/ModemSarUtils;->mDebugParser:Z

    if-eqz v13, :cond_9e

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v14, "name:"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, " value:"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v0, v13}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 126
    :cond_9e
    const-string v13, "Category"

    invoke-virtual {v11, v13}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_a8

    .line 127
    move-object v7, v12

    goto :goto_b1

    .line 128
    :cond_a8
    const-string v13, "AT"

    invoke-virtual {v11, v13}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_b1

    .line 129
    move-object v8, v12

    .line 122
    .end local v11    # "name":Ljava/lang/String;
    .end local v12    # "value":Ljava/lang/String;
    :cond_b1
    :goto_b1
    add-int/lit8 v10, v10, 0x1

    goto :goto_73

    :cond_b4
    nop

    .line 132
    .end local v9    # "attrNum":I
    .end local v10    # "i":I
    nop

    .line 149
    :cond_b6
    :goto_b6
    invoke-interface {v5}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v9

    move v6, v9

    goto/16 :goto_28

    .line 151
    :cond_bd
    invoke-virtual {v4}, Ljava/io/FileReader;->close()V
    :try_end_c0
    .catch Ljava/io/IOException; {:try_start_31 .. :try_end_c0} :catch_5c
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_31 .. :try_end_c0} :catch_5c

    .line 154
    .end local v3    # "file":Ljava/io/File;
    .end local v4    # "fr":Ljava/io/FileReader;
    .end local v5    # "parser":Lorg/xmlpull/v1/XmlPullParser;
    .end local v6    # "eventType":I
    .end local v7    # "category":Ljava/lang/String;
    .end local v8    # "atCmd":Ljava/lang/String;
    goto :goto_c5

    .line 152
    :goto_c1
    nop

    .line 153
    .local v3, "e":Ljava/lang/Exception;
    invoke-static {v0, v1, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 155
    .end local v3    # "e":Ljava/lang/Exception;
    :goto_c5
    iput-boolean v2, p0, Lcom/android/server/sar/ModemSarUtils;->mInit:Z

    .line 157
    :cond_c7
    return-void

    :pswitch_data_c8
    .packed-switch 0x2
        :pswitch_64
        :pswitch_31
    .end packed-switch
.end method

.method public isFogo4G()Z
    .registers 3

    .line 211
    iget-object v0, p0, Lcom/android/server/sar/ModemSarUtils;->mProductHawaiiPl:Ljava/lang/String;

    const-string v1, "fogo"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 212
    const/4 v0, 0x1

    return v0
.end method

.method public restoreRf()V
    .registers 2

    .line 160
    const-string v0, "AT+ERFTX=4"

    invoke-direct {p0, v0}, Lcom/android/server/sar/ModemSarUtils;->sendAtCmd(Ljava/lang/String;)V

    .line 161
    return-void
.end method

.method public setTable(I)V
    .registers 5
    .param p1, "table"    # I

    .line 74
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "setTable table:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ModemSarUtils"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    iget-boolean v0, p0, Lcom/android/server/sar/ModemSarUtils;->IS_FACTORY_PROP:Z

    if-nez v0, :cond_21

    .line 76
    iget-object v0, p0, Lcom/android/server/sar/ModemSarUtils;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/android/server/sar/ModemSarUtils;->sendBroadcastToApp(Landroid/content/Context;I)V

    goto :goto_37

    .line 78
    :cond_21
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "factory mode :"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/sar/ModemSarUtils;->IS_FACTORY_PROP:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    :goto_37
    iget-object v0, p0, Lcom/android/server/sar/ModemSarUtils;->mTable:Ljava/util/Map;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "table"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 81
    .local v0, "cmdList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz v0, :cond_70

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_70

    .line 82
    const-string v1, "AT+ERFTX=4"

    invoke-direct {p0, v1}, Lcom/android/server/sar/ModemSarUtils;->sendAtCmd(Ljava/lang/String;)V

    .line 83
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_62
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    nop

    if-eqz v2, :cond_70

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 85
    goto :goto_62

    .line 87
    :cond_70
    return-void
.end method
