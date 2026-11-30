.class public Lcom/mediatek/omadm/FotaApnSettings;
.super Ljava/lang/Object;
.source "FotaApnSettings.java"


# static fields
.field private static final APNPROJ:[Ljava/lang/String;

.field private static final FIELD_PORT:I = 0xd

.field private static final FIELD_PROXY:I = 0xc

.field private static final FIELD_SERVER:I = 0xe

.field private static final FIELD_TYPE:I = 0x0

.field private static final mAdmApnType:Ljava/lang/String; = "fota"


# instance fields
.field private final mProxyAddr:Ljava/lang/String;

.field private final mProxyPort:I

.field private final mSrvUrl:Ljava/lang/String;

.field private final mText:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 17

    .line 67
    const-string v15, "user"

    const-string v16, "password"

    const-string v0, "type"

    const-string v1, "mmsc"

    const-string v2, "mmsproxy"

    const-string v3, "mmsport"

    const-string v4, "name"

    const-string v5, "apn"

    const-string v6, "bearer_bitmask"

    const-string v7, "protocol"

    const-string v8, "roaming_protocol"

    const-string v9, "authtype"

    const-string v10, "mvno_type"

    const-string v11, "mvno_match_data"

    const-string v12, "proxy"

    const-string v13, "port"

    const-string v14, "server"

    filled-new-array/range {v0 .. v16}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/omadm/FotaApnSettings;->APNPROJ:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .registers 5
    .param p1, "srvUrl"    # Ljava/lang/String;
    .param p2, "proxyAddr"    # Ljava/lang/String;
    .param p3, "proxyPort"    # I
    .param p4, "debugText"    # Ljava/lang/String;

    .line 201
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 202
    iput-object p1, p0, Lcom/mediatek/omadm/FotaApnSettings;->mSrvUrl:Ljava/lang/String;

    .line 203
    iput-object p2, p0, Lcom/mediatek/omadm/FotaApnSettings;->mProxyAddr:Ljava/lang/String;

    .line 204
    iput p3, p0, Lcom/mediatek/omadm/FotaApnSettings;->mProxyPort:I

    .line 205
    iput-object p4, p0, Lcom/mediatek/omadm/FotaApnSettings;->mText:Ljava/lang/String;

    .line 206
    return-void
.end method

.method private static checkApnType(Ljava/lang/String;)Z
    .registers 7
    .param p0, "types"    # Ljava/lang/String;

    .line 109
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    .line 110
    return v1

    .line 113
    :cond_8
    const-string v0, ","

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    move v3, v1

    :goto_10
    if-ge v3, v2, :cond_25

    aget-object v4, v0, v3

    .line 114
    .local v4, "type":Ljava/lang/String;
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 115
    const-string v5, "fota"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_22

    .line 116
    const/4 v0, 0x1

    return v0

    .line 113
    .end local v4    # "type":Ljava/lang/String;
    :cond_22
    add-int/lit8 v3, v3, 0x1

    goto :goto_10

    .line 120
    :cond_25
    return v1
.end method

.method private static getText(Landroid/database/Cursor;)Ljava/lang/String;
    .registers 7
    .param p0, "cursor"    # Landroid/database/Cursor;

    .line 88
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 89
    .local v0, "str":Ljava/lang/StringBuilder;
    const-string v1, "APN ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 91
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_b
    invoke-interface {p0}, Landroid/database/Cursor;->getColumnCount()I

    move-result v2

    if-ge v1, v2, :cond_37

    .line 92
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnName(I)Ljava/lang/String;

    move-result-object v2

    .line 93
    .local v2, "name":Ljava/lang/String;
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 95
    .local v3, "val":Ljava/lang/String;
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_20

    .line 96
    goto :goto_34

    .line 98
    :cond_20
    if-lez v1, :cond_27

    .line 99
    const/16 v4, 0x20

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 101
    :cond_27
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0x3d

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 91
    .end local v2    # "name":Ljava/lang/String;
    .end local v3    # "val":Ljava/lang/String;
    :goto_34
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 104
    .end local v1    # "i":I
    :cond_37
    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 105
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static load(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;Z)Lcom/mediatek/omadm/FotaApnSettings;
    .registers 15
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "apnName"    # Ljava/lang/String;
    .param p2, "subId"    # I
    .param p3, "logTag"    # Ljava/lang/String;
    .param p4, "chCurr"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/mediatek/omadm/FotaException;
        }
    .end annotation

    .line 130
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Load APN name = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 133
    .local v0, "selBuilder":Ljava/lang/StringBuilder;
    const/4 v1, 0x0

    .line 135
    .local v1, "selArgs":[Ljava/lang/String;
    if-eqz p4, :cond_29

    .line 136
    const-string v2, "current"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " IS NOT NULL"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 139
    :cond_29
    invoke-static {p1}, Lcom/mediatek/omadm/FotaApnSettings;->valueNullCheck(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 140
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4e

    .line 141
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_3e

    .line 142
    const-string v2, " AND "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 144
    :cond_3e
    const-string v2, "apn"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "=?"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 145
    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object v2

    move-object v1, v2

    .line 148
    :cond_4e
    const/4 v9, 0x0

    .line 150
    .local v9, "cur":Landroid/database/Cursor;
    nop

    .line 152
    :try_start_50
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    sget-object v2, Landroid/provider/Telephony$Carriers;->CONTENT_URI:Landroid/net/Uri;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "/subId/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 153
    invoke-static {v2, v4}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    sget-object v5, Lcom/mediatek/omadm/FotaApnSettings;->APNPROJ:[Ljava/lang/String;

    .line 155
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 150
    const/4 v8, 0x0

    move-object v2, p0

    move-object v7, v1

    invoke-static/range {v2 .. v8}, Landroid/database/sqlite/SqliteWrapper;->query(Landroid/content/Context;Landroid/content/ContentResolver;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    move-object v9, v2

    .line 159
    if-eqz v9, :cond_121

    .line 160
    const/4 v2, 0x0

    .line 161
    .local v2, "ser_url":Ljava/lang/String;
    const/4 v3, 0x0

    .line 162
    .local v3, "proxy_addr":Ljava/lang/String;
    const/16 v4, 0x50

    .line 164
    .local v4, "proxy_port":I
    :cond_81
    invoke-interface {v9}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5

    if-eqz v5, :cond_121

    .line 165
    const/4 v5, 0x0

    invoke-interface {v9, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/mediatek/omadm/FotaApnSettings;->checkApnType(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_81

    .line 166
    const/16 v5, 0xe

    invoke-interface {v9, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/mediatek/omadm/FotaApnSettings;->valueNullCheck(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move-object v2, v5

    .line 167
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_c8

    .line 168
    invoke-static {v2}, Lcom/android/net/module/util/Inet4AddressUtils;->trimAddressZeros(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5
    :try_end_a7
    .catchall {:try_start_50 .. :try_end_a7} :catchall_12e

    move-object v2, v5

    .line 170
    :try_start_a8
    new-instance v5, Ljava/net/URI;

    invoke-direct {v5, v2}, Ljava/net/URI;-><init>(Ljava/lang/String;)V
    :try_end_ad
    .catch Ljava/net/URISyntaxException; {:try_start_a8 .. :try_end_ad} :catch_ae
    .catchall {:try_start_a8 .. :try_end_ad} :catchall_12e

    .line 173
    goto :goto_c8

    .line 171
    :catch_ae
    move-exception v5

    .line 172
    .local v5, "e":Ljava/net/URISyntaxException;
    :try_start_af
    new-instance v6, Lcom/mediatek/omadm/FotaException;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Invalid Server url "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Lcom/mediatek/omadm/FotaException;-><init>(Ljava/lang/String;)V

    .end local v0    # "selBuilder":Ljava/lang/StringBuilder;
    .end local v1    # "selArgs":[Ljava/lang/String;
    .end local v9    # "cur":Landroid/database/Cursor;
    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "apnName":Ljava/lang/String;
    .end local p2    # "subId":I
    .end local p3    # "logTag":Ljava/lang/String;
    .end local p4    # "chCurr":Z
    throw v6

    .line 175
    .end local v5    # "e":Ljava/net/URISyntaxException;
    .restart local v0    # "selBuilder":Ljava/lang/StringBuilder;
    .restart local v1    # "selArgs":[Ljava/lang/String;
    .restart local v9    # "cur":Landroid/database/Cursor;
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "apnName":Ljava/lang/String;
    .restart local p2    # "subId":I
    .restart local p3    # "logTag":Ljava/lang/String;
    .restart local p4    # "chCurr":Z
    :cond_c8
    :goto_c8
    const/16 v5, 0xc

    invoke-interface {v9, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/mediatek/omadm/FotaApnSettings;->valueNullCheck(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move-object v3, v5

    .line 176
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_112

    .line 177
    invoke-static {v3}, Lcom/android/net/module/util/Inet4AddressUtils;->trimAddressZeros(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move-object v3, v5

    .line 178
    nop

    .line 179
    const/16 v5, 0xd

    invoke-interface {v9, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/mediatek/omadm/FotaApnSettings;->valueNullCheck(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 180
    .local v5, "portString":Ljava/lang/String;
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6
    :try_end_ed
    .catchall {:try_start_af .. :try_end_ed} :catchall_12e

    if-nez v6, :cond_112

    .line 182
    :try_start_ef
    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6
    :try_end_f3
    .catch Ljava/lang/NumberFormatException; {:try_start_ef .. :try_end_f3} :catch_f5
    .catchall {:try_start_ef .. :try_end_f3} :catchall_12e

    move v4, v6

    .line 185
    goto :goto_112

    .line 183
    :catch_f5
    move-exception v6

    .line 184
    .local v6, "e":Ljava/lang/NumberFormatException;
    :try_start_f6
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Invalid port "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ", use 80"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {p3, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    .end local v5    # "portString":Ljava/lang/String;
    .end local v6    # "e":Ljava/lang/NumberFormatException;
    :cond_112
    :goto_112
    new-instance v5, Lcom/mediatek/omadm/FotaApnSettings;

    invoke-static {v9}, Lcom/mediatek/omadm/FotaApnSettings;->getText(Landroid/database/Cursor;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v2, v3, v4, v6}, Lcom/mediatek/omadm/FotaApnSettings;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    :try_end_11b
    .catchall {:try_start_f6 .. :try_end_11b} :catchall_12e

    .line 194
    if-eqz v9, :cond_120

    .line 195
    invoke-interface {v9}, Landroid/database/Cursor;->close()V

    .line 188
    :cond_120
    return-object v5

    .line 194
    .end local v2    # "ser_url":Ljava/lang/String;
    .end local v3    # "proxy_addr":Ljava/lang/String;
    .end local v4    # "proxy_port":I
    :cond_121
    if-eqz v9, :cond_126

    .line 195
    invoke-interface {v9}, Landroid/database/Cursor;->close()V

    .line 198
    :cond_126
    new-instance v2, Lcom/mediatek/omadm/FotaException;

    const-string v3, "Can not find valid APN"

    invoke-direct {v2, v3}, Lcom/mediatek/omadm/FotaException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 194
    :catchall_12e
    move-exception v2

    if-eqz v9, :cond_134

    .line 195
    invoke-interface {v9}, Landroid/database/Cursor;->close()V

    .line 197
    :cond_134
    throw v2
.end method

.method private static valueNullCheck(Ljava/lang/String;)Ljava/lang/String;
    .registers 2
    .param p0, "value"    # Ljava/lang/String;

    .line 124
    if-eqz p0, :cond_7

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 2

    .line 209
    iget-object v0, p0, Lcom/mediatek/omadm/FotaApnSettings;->mText:Ljava/lang/String;

    return-object v0
.end method
