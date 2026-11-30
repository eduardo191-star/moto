.class public final Lcom/mediatek/bt/BluetoothAppAcceptList;
.super Ljava/lang/Object;
.source "BluetoothAppAcceptList.java"


# static fields
.field private static final blacklist DBG:Z = true

.field private static final blacklist ENABLE_FAKE_HFP_EVENT_PROPERTY:Ljava/lang/String; = "persist.bluetooth.enable_fake_hfp_broadcast"

.field private static final blacklist SUPPORT_BT_VOIP_ACCEPT_LIST:Ljava/lang/String; = "persist.bluetooth.support_voip_accept_list"

.field private static final blacklist TAG:Ljava/lang/String; = "BluetoothAppAcceptList"

.field private static final blacklist VF_FIRST_API_LEVEL_PROPERTY:Ljava/lang/String; = "ro.board.first_api_level"

.field private static blacklist mEnabled:Z

.field private static blacklist mSupported:Z

.field private static blacklist sAppAcceptList:Lcom/mediatek/bt/BluetoothAppAcceptList;


# instance fields
.field private blacklist acceptList:[Ljava/lang/String;

.field private blacklist connection:Landroid/content/ServiceConnection;

.field private blacklist mBound:Z

.field private blacklist mService:Lcom/mediatek/bt/IBtAppAcceptList;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fputmBound(Lcom/mediatek/bt/BluetoothAppAcceptList;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mediatek/bt/BluetoothAppAcceptList;->mBound:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmService(Lcom/mediatek/bt/BluetoothAppAcceptList;Lcom/mediatek/bt/IBtAppAcceptList;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/bt/BluetoothAppAcceptList;->mService:Lcom/mediatek/bt/IBtAppAcceptList;

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 80
    const/4 v0, 0x1

    sput-boolean v0, Lcom/mediatek/bt/BluetoothAppAcceptList;->mEnabled:Z

    .line 82
    sput-boolean v0, Lcom/mediatek/bt/BluetoothAppAcceptList;->mSupported:Z

    .line 88
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/bt/BluetoothAppAcceptList;->sAppAcceptList:Lcom/mediatek/bt/BluetoothAppAcceptList;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 30

    .line 64
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 90
    const/4 v1, 0x0

    iput-object v1, v0, Lcom/mediatek/bt/BluetoothAppAcceptList;->mService:Lcom/mediatek/bt/IBtAppAcceptList;

    .line 91
    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/mediatek/bt/BluetoothAppAcceptList;->mBound:Z

    .line 93
    const-string v27, "com.android.bluetooth"

    const-string v28, "com.mediatek.engineermode"

    const-string v2, "com.tencent.mm"

    const-string v3, "com.tencent.mobileqq"

    const-string v4, "com.skype.raider"

    const-string v5, "com.skype.rover"

    const-string v6, "com.zhiliaoapp.musically"

    const-string v7, "com.ss.android.ugc.aweme"

    const-string v8, "com.ss.android.ugc.aweme.lite"

    const-string v9, "com.taobao.idlefish"

    const-string v10, "com.microsoft.teams"

    const-string v11, "im.yixin"

    const-string v12, "com.immomo.momo"

    const-string v13, "com.tencent.wemeet.app"

    const-string v14, "com.systec.umeeting"

    const-string v15, "com.cisco.wx2.android"

    const-string v16, "com.cisco.webex.meetings"

    const-string v17, "com.alibaba.android.rimet"

    const-string v18, "com.smile.gifmaker"

    const-string v19, "com.ss.android.lark"

    const-string v20, "com.xingin.xhs"

    const-string v21, "com.whatsapp"

    const-string v22, "com.instagram.android"

    const-string v23, "com.tencent.tmgp.sgame"

    const-string v24, "com.tencent.tmgp.pubgmhd"

    const-string v25, "com.autonavi.minimap"

    const-string v26, "com.baidu.BaiduMap"

    filled-new-array/range {v2 .. v28}, [Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mediatek/bt/BluetoothAppAcceptList;->acceptList:[Ljava/lang/String;

    .line 151
    new-instance v1, Lcom/mediatek/bt/BluetoothAppAcceptList$1;

    invoke-direct {v1, v0}, Lcom/mediatek/bt/BluetoothAppAcceptList$1;-><init>(Lcom/mediatek/bt/BluetoothAppAcceptList;)V

    iput-object v1, v0, Lcom/mediatek/bt/BluetoothAppAcceptList;->connection:Landroid/content/ServiceConnection;

    return-void
.end method

.method public static blacklist getDefaultAppAcceptList()Lcom/mediatek/bt/BluetoothAppAcceptList;
    .registers 3

    .line 137
    sget-object v0, Lcom/mediatek/bt/BluetoothAppAcceptList;->sAppAcceptList:Lcom/mediatek/bt/BluetoothAppAcceptList;

    if-nez v0, :cond_5e

    .line 138
    new-instance v0, Lcom/mediatek/bt/BluetoothAppAcceptList;

    invoke-direct {v0}, Lcom/mediatek/bt/BluetoothAppAcceptList;-><init>()V

    sput-object v0, Lcom/mediatek/bt/BluetoothAppAcceptList;->sAppAcceptList:Lcom/mediatek/bt/BluetoothAppAcceptList;

    .line 140
    const-string v0, "persist.bluetooth.enable_fake_hfp_broadcast"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/bt/BluetoothAppAcceptList;->mEnabled:Z

    .line 141
    const-string v0, "persist.bluetooth.support_voip_accept_list"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/bt/BluetoothAppAcceptList;->mSupported:Z

    .line 143
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getDefaultAppAcceptList: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/mediatek/bt/BluetoothAppAcceptList;->sAppAcceptList:Lcom/mediatek/bt/BluetoothAppAcceptList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothAppAcceptList"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "enabled="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/mediatek/bt/BluetoothAppAcceptList;->isEnabled()Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ";supported="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/mediatek/bt/BluetoothAppAcceptList;->isSupported()Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 147
    :cond_5e
    sget-object v0, Lcom/mediatek/bt/BluetoothAppAcceptList;->sAppAcceptList:Lcom/mediatek/bt/BluetoothAppAcceptList;

    return-object v0
.end method

.method private blacklist getInstallerPackageName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "packageName"    # Ljava/lang/String;

    .line 188
    nop

    .line 189
    :try_start_1
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/content/pm/PackageManager;->getInstallSourceInfo(Ljava/lang/String;)Landroid/content/pm/InstallSourceInfo;

    move-result-object v0

    .line 191
    .local v0, "source":Landroid/content/pm/InstallSourceInfo;
    invoke-virtual {v0}, Landroid/content/pm/InstallSourceInfo;->getInstallingPackageName()Ljava/lang/String;

    move-result-object v1

    .line 195
    .local v1, "installerPkName":Ljava/lang/String;
    invoke-virtual {v0}, Landroid/content/pm/InstallSourceInfo;->getOriginatingPackageName()Ljava/lang/String;

    move-result-object v2

    .line 196
    .local v2, "originatingPkName":Ljava/lang/String;
    invoke-virtual {v0}, Landroid/content/pm/InstallSourceInfo;->getInitiatingPackageName()Ljava/lang/String;

    move-result-object v3

    .line 201
    .local v3, "initiatingPkName":Ljava/lang/String;
    if-eqz v2, :cond_2b

    if-eqz v3, :cond_2b

    .line 202
    nop

    .line 203
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v3, v5}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v4

    .line 204
    .local v4, "ai":Landroid/content/pm/ApplicationInfo;
    iget v5, v4, Landroid/content/pm/ApplicationInfo;->flags:I
    :try_end_25
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_25} :catch_2d

    and-int/lit8 v5, v5, 0x1

    if-eqz v5, :cond_2a

    .line 205
    move-object v1, v2

    .line 207
    .end local v4    # "ai":Landroid/content/pm/ApplicationInfo;
    :cond_2a
    goto :goto_2c

    .line 208
    :cond_2b
    move-object v1, p2

    .line 213
    .end local v0    # "source":Landroid/content/pm/InstallSourceInfo;
    .end local v2    # "originatingPkName":Ljava/lang/String;
    .end local v3    # "initiatingPkName":Ljava/lang/String;
    :goto_2c
    goto :goto_2f

    .line 210
    .end local v1    # "installerPkName":Ljava/lang/String;
    :catch_2d
    move-exception v0

    .line 212
    .local v0, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    const/4 v1, 0x0

    .line 214
    .end local v0    # "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    .restart local v1    # "installerPkName":Ljava/lang/String;
    :goto_2f
    return-object v1
.end method

.method static blacklist getTempAllowlistBroadcastOptions()Landroid/os/Bundle;
    .registers 9

    .line 324
    const-wide/16 v0, 0x2710

    .line 325
    .local v0, "duration":J
    invoke-static {}, Landroid/app/BroadcastOptions;->makeBasic()Landroid/app/BroadcastOptions;

    move-result-object v8

    .line 326
    .local v8, "bOptions":Landroid/app/BroadcastOptions;
    const/16 v6, 0xcb

    const-string v7, ""

    const-wide/16 v3, 0x2710

    const/4 v5, 0x0

    move-object v2, v8

    invoke-virtual/range {v2 .. v7}, Landroid/app/BroadcastOptions;->setTemporaryAppAllowlist(JIILjava/lang/String;)V

    .line 329
    invoke-virtual {v8}, Landroid/app/BroadcastOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v2

    return-object v2
.end method

.method public static blacklist isEnabled()Z
    .registers 1

    .line 300
    sget-boolean v0, Lcom/mediatek/bt/BluetoothAppAcceptList;->mEnabled:Z

    return v0
.end method

.method public static blacklist isSupported()Z
    .registers 2

    .line 307
    const/4 v0, 0x0

    .line 308
    .local v0, "supportd":Z
    invoke-static {}, Lcom/mediatek/bt/BluetoothAppAcceptList;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_9

    .line 309
    sget-boolean v0, Lcom/mediatek/bt/BluetoothAppAcceptList;->mSupported:Z

    .line 311
    :cond_9
    return v0
.end method


# virtual methods
.method public blacklist checkAppName(Ljava/lang/String;)Z
    .registers 5
    .param p1, "packageName"    # Ljava/lang/String;

    .line 283
    invoke-virtual {p0}, Lcom/mediatek/bt/BluetoothAppAcceptList;->getAppAcceptList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    .line 284
    .local v0, "bExist":Z
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "BT Events = checkAppName: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BluetoothAppAcceptList"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 285
    return v0
.end method

.method public blacklist dump(Ljava/lang/StringBuilder;)V
    .registers 4
    .param p1, "sb"    # Ljava/lang/StringBuilder;

    .line 315
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\n\tEnable mode: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "persist.bluetooth.enable_fake_hfp_broadcast"

    invoke-static {v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 316
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\n\tSupport mode: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "persist.bluetooth.support_voip_accept_list"

    invoke-static {v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 319
    return-void
.end method

.method public blacklist getAppAcceptList()Ljava/util/List;
    .registers 2

    .line 292
    iget-object v0, p0, Lcom/mediatek/bt/BluetoothAppAcceptList;->acceptList:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public blacklist sendBroadcast(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 221
    sget-object v0, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    .line 222
    invoke-static {}, Lcom/mediatek/bt/BluetoothAppAcceptList;->getTempAllowlistBroadcastOptions()Landroid/os/Bundle;

    move-result-object v1

    .line 221
    const-string v2, "android.permission.BLUETOOTH_CONNECT"

    invoke-virtual {p1, p2, v0, v2, v1}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;Landroid/os/Bundle;)V

    .line 223
    return-void
.end method

.method public blacklist sendBroadcast(Landroid/content/Context;Landroid/content/Intent;Ljava/lang/String;)V
    .registers 11
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;
    .param p3, "receiverPermission"    # Ljava/lang/String;

    .line 255
    invoke-static {}, Lcom/mediatek/bt/BluetoothAppAcceptList;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_55

    .line 256
    invoke-static {}, Lcom/mediatek/bt/BluetoothAppAcceptList;->isSupported()Z

    move-result v0

    if-eqz v0, :cond_4c

    .line 257
    const-string v0, "BT Events = sendBroadcast: start"

    const-string v1, "BluetoothAppAcceptList"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 258
    iget-object v0, p0, Lcom/mediatek/bt/BluetoothAppAcceptList;->acceptList:[Ljava/lang/String;

    array-length v2, v0

    const/4 v3, 0x0

    :goto_17
    if-ge v3, v2, :cond_46

    aget-object v4, v0, v3

    .line 259
    .local v4, "app":Ljava/lang/String;
    invoke-direct {p0, p1, v4}, Lcom/mediatek/bt/BluetoothAppAcceptList;->getInstallerPackageName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_43

    .line 261
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "BT Events = sendBroadcast: app="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 263
    invoke-virtual {p2, v4}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 264
    sget-object v5, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    .line 265
    invoke-static {}, Lcom/mediatek/bt/BluetoothAppAcceptList;->getTempAllowlistBroadcastOptions()Landroid/os/Bundle;

    move-result-object v6

    .line 264
    invoke-virtual {p1, p2, v5, p3, v6}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;Landroid/os/Bundle;)V

    .line 258
    .end local v4    # "app":Ljava/lang/String;
    :cond_43
    add-int/lit8 v3, v3, 0x1

    goto :goto_17

    .line 269
    :cond_46
    const-string v0, "BT Events = sendBroadcast: end"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_55

    .line 273
    :cond_4c
    sget-object v0, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    .line 274
    invoke-static {}, Lcom/mediatek/bt/BluetoothAppAcceptList;->getTempAllowlistBroadcastOptions()Landroid/os/Bundle;

    move-result-object v1

    .line 273
    invoke-virtual {p1, p2, v0, p3, v1}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;Landroid/os/Bundle;)V

    .line 277
    :cond_55
    :goto_55
    return-void
.end method

.method public blacklist sendStickyBroadcast(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 10
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 229
    invoke-static {}, Lcom/mediatek/bt/BluetoothAppAcceptList;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_4d

    .line 230
    invoke-static {}, Lcom/mediatek/bt/BluetoothAppAcceptList;->isSupported()Z

    move-result v0

    if-eqz v0, :cond_48

    .line 231
    const-string v0, "BT Events = sendStickyBroadcast: start"

    const-string v1, "BluetoothAppAcceptList"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 232
    iget-object v0, p0, Lcom/mediatek/bt/BluetoothAppAcceptList;->acceptList:[Ljava/lang/String;

    array-length v2, v0

    const/4 v3, 0x0

    :goto_17
    if-ge v3, v2, :cond_42

    aget-object v4, v0, v3

    .line 233
    .local v4, "app":Ljava/lang/String;
    invoke-direct {p0, p1, v4}, Lcom/mediatek/bt/BluetoothAppAcceptList;->getInstallerPackageName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_3f

    .line 235
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "BT Events = sendStickyBroadcast: app="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 237
    invoke-virtual {p2, v4}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 238
    sget-object v5, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {p1, p2, v5}, Landroid/content/Context;->sendStickyBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 232
    .end local v4    # "app":Ljava/lang/String;
    :cond_3f
    add-int/lit8 v3, v3, 0x1

    goto :goto_17

    .line 241
    :cond_42
    const-string v0, "BT Events = sendStickyBroadcast: end"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4d

    .line 245
    :cond_48
    sget-object v0, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->sendStickyBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 248
    :cond_4d
    :goto_4d
    return-void
.end method
