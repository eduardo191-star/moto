.class public Lcom/android/server/wifi/WifiDialogManager;
.super Ljava/lang/Object;
.source "WifiDialogManager.java"


# static fields
.field static final WIFI_DIALOG_ACTIVITY_CLASSNAME:Ljava/lang/String; = "com.android.wifi.dialog.WifiDialogActivity"


# instance fields
.field private final mActiveDialogHandles:Landroid/util/SparseArray;

.field private final mActiveDialogIds:Ljava/util/Set;

.field private final mActiveLegacySimpleDialogs:Landroid/util/ArraySet;

.field private final mBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private final mContext:Landroid/net/wifi/WifiContext;

.field private final mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

.field private mNextDialogId:I

.field private mVerboseLoggingEnabled:Z

.field private final mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;


# direct methods
.method static bridge synthetic -$$Nest$fgetmActiveDialogHandles(Lcom/android/server/wifi/WifiDialogManager;)Landroid/util/SparseArray;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiDialogManager;->mActiveDialogHandles:Landroid/util/SparseArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmActiveDialogIds(Lcom/android/server/wifi/WifiDialogManager;)Ljava/util/Set;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiDialogManager;->mActiveDialogIds:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmActiveLegacySimpleDialogs(Lcom/android/server/wifi/WifiDialogManager;)Landroid/util/ArraySet;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiDialogManager;->mActiveLegacySimpleDialogs:Landroid/util/ArraySet;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/wifi/WifiDialogManager;)Landroid/net/wifi/WifiContext;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiDialogManager;->mContext:Landroid/net/wifi/WifiContext;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFrameworkFacade(Lcom/android/server/wifi/WifiDialogManager;)Lcom/android/server/wifi/FrameworkFacade;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiDialogManager;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiDialogManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiDialogManager;->mVerboseLoggingEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiThreadRunner(Lcom/android/server/wifi/WifiDialogManager;)Lcom/android/server/wifi/WifiThreadRunner;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiDialogManager;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetBaseLaunchIntent(Lcom/android/server/wifi/WifiDialogManager;I)Landroid/content/Intent;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiDialogManager;->getBaseLaunchIntent(I)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetDismissIntent(Lcom/android/server/wifi/WifiDialogManager;I)Landroid/content/Intent;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiDialogManager;->getDismissIntent(I)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetNextDialogId(Lcom/android/server/wifi/WifiDialogManager;)I
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiDialogManager;->getNextDialogId()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mhandleScreenStateChanged(Lcom/android/server/wifi/WifiDialogManager;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiDialogManager;->handleScreenStateChanged(Z)V

    return-void
.end method

.method public constructor <init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiThreadRunner;Lcom/android/server/wifi/FrameworkFacade;Lcom/android/server/wifi/WifiInjector;)V
    .registers 7

    .line 136
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 76
    iput v0, p0, Lcom/android/server/wifi/WifiDialogManager;->mNextDialogId:I

    .line 77
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiDialogManager;->mActiveDialogIds:Ljava/util/Set;

    .line 78
    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiDialogManager;->mActiveDialogHandles:Landroid/util/SparseArray;

    .line 80
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiDialogManager;->mActiveLegacySimpleDialogs:Landroid/util/ArraySet;

    .line 87
    new-instance v1, Lcom/android/server/wifi/WifiDialogManager$1;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/WifiDialogManager$1;-><init>(Lcom/android/server/wifi/WifiDialogManager;)V

    iput-object v1, p0, Lcom/android/server/wifi/WifiDialogManager;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 137
    iput-object p1, p0, Lcom/android/server/wifi/WifiDialogManager;->mContext:Landroid/net/wifi/WifiContext;

    .line 138
    iput-object p2, p0, Lcom/android/server/wifi/WifiDialogManager;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    .line 139
    iput-object p3, p0, Lcom/android/server/wifi/WifiDialogManager;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    .line 140
    new-instance p2, Landroid/content/IntentFilter;

    invoke-direct {p2}, Landroid/content/IntentFilter;-><init>()V

    .line 141
    const-string p3, "android.intent.action.USER_PRESENT"

    invoke-virtual {p2, p3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 142
    const-string p3, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    invoke-virtual {p2, p3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 144
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result p3

    if-eqz p3, :cond_3e

    const/4 v0, 0x2

    .line 156
    :cond_3e
    invoke-virtual {p1, v1, p2, v0}, Landroid/net/wifi/WifiContext;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 158
    invoke-virtual {p4}, Lcom/android/server/wifi/WifiInjector;->getWifiDeviceStateChangeManager()Lcom/android/server/wifi/WifiDeviceStateChangeManager;

    move-result-object p1

    new-instance p2, Lcom/android/server/wifi/WifiDialogManager$2;

    invoke-direct {p2, p0}, Lcom/android/server/wifi/WifiDialogManager$2;-><init>(Lcom/android/server/wifi/WifiDialogManager;)V

    .line 159
    invoke-virtual {p1, p2}, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->registerStateChangeCallback(Lcom/android/server/wifi/WifiDeviceStateChangeManager$StateChangeCallback;)V

    return-void
.end method

.method private getBaseLaunchIntent(I)Landroid/content/Intent;
    .registers 4

    .line 203
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.net.wifi.action.LAUNCH_DIALOG"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.net.wifi.extra.DIALOG_TYPE"

    .line 204
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    const/high16 v0, 0x10000000

    .line 205
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p1

    .line 206
    iget-object p0, p0, Lcom/android/server/wifi/WifiDialogManager;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getWifiDialogApkPkgName()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_24

    .line 208
    const-string p0, "WifiDialogManager"

    const-string p1, "Could not get WifiDialog APK package name!"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0

    .line 211
    :cond_24
    const-string v0, "com.android.wifi.dialog.WifiDialogActivity"

    invoke-virtual {p1, p0, v0}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    return-object p1
.end method

.method private getDismissIntent(I)Landroid/content/Intent;
    .registers 4

    .line 216
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.net.wifi.action.DISMISS_DIALOG"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 217
    const-string v1, "android.net.wifi.extra.DIALOG_ID"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 218
    iget-object p0, p0, Lcom/android/server/wifi/WifiDialogManager;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getWifiDialogApkPkgName()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1d

    .line 220
    const-string p0, "WifiDialogManager"

    const-string p1, "Could not get WifiDialog APK package name!"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0

    .line 223
    :cond_1d
    const-string p1, "com.android.wifi.dialog.WifiDialogActivity"

    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    return-object v0
.end method

.method private getNextDialogId()I
    .registers 3

    .line 196
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager;->mActiveDialogIds:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_d

    iget v0, p0, Lcom/android/server/wifi/WifiDialogManager;->mNextDialogId:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_10

    :cond_d
    const/4 v0, 0x0

    .line 197
    iput v0, p0, Lcom/android/server/wifi/WifiDialogManager;->mNextDialogId:I

    .line 199
    :cond_10
    iget v0, p0, Lcom/android/server/wifi/WifiDialogManager;->mNextDialogId:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/android/server/wifi/WifiDialogManager;->mNextDialogId:I

    return v0
.end method

.method private handleScreenStateChanged(Z)V
    .registers 3

    if-nez p1, :cond_25

    .line 173
    iget-boolean p1, p0, Lcom/android/server/wifi/WifiDialogManager;->mVerboseLoggingEnabled:Z

    if-eqz p1, :cond_d

    .line 174
    const-string p1, "WifiDialogManager"

    const-string v0, "onScreenStateChanged: screen off"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    :cond_d
    iget-object p0, p0, Lcom/android/server/wifi/WifiDialogManager;->mActiveLegacySimpleDialogs:Landroid/util/ArraySet;

    invoke-virtual {p0}, Landroid/util/ArraySet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_13
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_25

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;

    const/16 v0, 0x7f6

    .line 181
    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->changeWindowType(I)V

    goto :goto_13

    :cond_25
    return-void
.end method


# virtual methods
.method public createLegacySimpleDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;Lcom/android/server/wifi/WifiThreadRunner;)Lcom/android/server/wifi/WifiDialogManager$DialogHandle;
    .registers 19

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v6, p3

    move-object v7, p4

    move-object/from16 v8, p5

    move-object/from16 v9, p6

    move-object/from16 v10, p7

    .line 815
    invoke-virtual/range {v0 .. v10}, Lcom/android/server/wifi/WifiDialogManager;->createLegacySimpleDialogWithUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;Lcom/android/server/wifi/WifiThreadRunner;)Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    move-result-object p0

    return-object p0
.end method

.method public createLegacySimpleDialogWithUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;Lcom/android/server/wifi/WifiThreadRunner;)Lcom/android/server/wifi/WifiDialogManager$DialogHandle;
    .registers 24

    .line 860
    new-instance v0, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    new-instance v1, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    move-object/from16 v11, p9

    move-object/from16 v12, p10

    invoke-direct/range {v1 .. v12}, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;-><init>(Lcom/android/server/wifi/WifiDialogManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;Lcom/android/server/wifi/WifiThreadRunner;)V

    const/4 p1, 0x0

    invoke-direct {v0, p0, v1, p1}, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;-><init>(Lcom/android/server/wifi/WifiDialogManager;Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;Lcom/android/server/wifi/WifiDialogManager-IA;)V

    return-object v0
.end method

.method public createP2pInvitationReceivedDialog(Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;IILcom/android/server/wifi/WifiDialogManager$P2pInvitationReceivedDialogCallback;Lcom/android/server/wifi/WifiThreadRunner;)Lcom/android/server/wifi/WifiDialogManager$DialogHandle;
    .registers 22

    .line 1011
    new-instance v0, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    new-instance v1, Lcom/android/server/wifi/WifiDialogManager$P2pInvitationReceivedDialogHandle;

    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move-object/from16 v10, p8

    move-object/from16 v11, p9

    invoke-direct/range {v1 .. v11}, Lcom/android/server/wifi/WifiDialogManager$P2pInvitationReceivedDialogHandle;-><init>(Lcom/android/server/wifi/WifiDialogManager;Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;IILcom/android/server/wifi/WifiDialogManager$P2pInvitationReceivedDialogCallback;Lcom/android/server/wifi/WifiThreadRunner;)V

    const/4 p1, 0x0

    invoke-direct {v0, p0, v1, p1}, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;-><init>(Lcom/android/server/wifi/WifiDialogManager;Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;Lcom/android/server/wifi/WifiDialogManager-IA;)V

    return-object v0
.end method

.method public createP2pInvitationSentDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/android/server/wifi/WifiDialogManager$DialogHandle;
    .registers 12

    .line 1100
    new-instance v0, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    new-instance v1, Lcom/android/server/wifi/WifiDialogManager$P2pInvitationSentDialogHandle;

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/android/server/wifi/WifiDialogManager$P2pInvitationSentDialogHandle;-><init>(Lcom/android/server/wifi/WifiDialogManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/4 p0, 0x0

    invoke-direct {v0, v2, v1, p0}, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;-><init>(Lcom/android/server/wifi/WifiDialogManager;Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;Lcom/android/server/wifi/WifiDialogManager-IA;)V

    return-object v0
.end method

.method public createSimpleDialogBuilder()Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;
    .registers 2

    .line 553
    new-instance v0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;-><init>(Lcom/android/server/wifi/WifiDialogManager;)V

    return-object v0
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 192
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiDialogManager;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public replyToP2pInvitationReceivedDialog(IZLjava/lang/String;)V
    .registers 7

    .line 1037
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiDialogManager;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiDialogManager"

    if-eqz v0, :cond_27

    .line 1038
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Response received for P2P Invitation Received dialog. id="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " accepted="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " pin="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1043
    :cond_27
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager;->mActiveDialogHandles:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;

    if-nez v0, :cond_47

    .line 1045
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiDialogManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_65

    .line 1046
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "No matching dialog handle for P2P Invitation Received dialog id="

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1051
    :cond_47
    instance-of v2, v0, Lcom/android/server/wifi/WifiDialogManager$P2pInvitationReceivedDialogHandle;

    if-nez v2, :cond_66

    .line 1052
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiDialogManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_65

    .line 1053
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Dialog handle with id "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " is not for a P2P Invitation Received dialog."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_65
    return-void

    :cond_66
    if-eqz p2, :cond_6e

    .line 1059
    check-cast v0, Lcom/android/server/wifi/WifiDialogManager$P2pInvitationReceivedDialogHandle;

    invoke-virtual {v0, p3}, Lcom/android/server/wifi/WifiDialogManager$P2pInvitationReceivedDialogHandle;->notifyOnAccepted(Ljava/lang/String;)V

    return-void

    .line 1061
    :cond_6e
    check-cast v0, Lcom/android/server/wifi/WifiDialogManager$P2pInvitationReceivedDialogHandle;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiDialogManager$P2pInvitationReceivedDialogHandle;->notifyOnDeclined()V

    return-void
.end method

.method public replyToSimpleDialog(II)V
    .registers 6

    .line 881
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiDialogManager;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiDialogManager"

    if-eqz v0, :cond_1f

    .line 882
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Response received for simple dialog. id="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " reply="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 884
    :cond_1f
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager;->mActiveDialogHandles:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;

    if-nez v0, :cond_3f

    .line 886
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiDialogManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_7e

    .line 887
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "No matching dialog handle for simple dialog id="

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 891
    :cond_3f
    instance-of v2, v0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogHandle;

    if-nez v2, :cond_5e

    .line 892
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiDialogManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_7e

    .line 893
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Dialog handle with id "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " is not for a simple dialog."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_5e
    if-eqz p2, :cond_91

    const/4 p1, 0x1

    if-eq p2, p1, :cond_8b

    const/4 p1, 0x2

    if-eq p2, p1, :cond_85

    const/4 p1, 0x3

    if-eq p2, p1, :cond_7f

    .line 911
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiDialogManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_7e

    .line 912
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Received invalid reply="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7e
    return-void

    .line 908
    :cond_7f
    check-cast v0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogHandle;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogHandle;->notifyOnCancelled()V

    return-void

    .line 905
    :cond_85
    check-cast v0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogHandle;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogHandle;->notifyOnNeutralButtonClicked()V

    return-void

    .line 902
    :cond_8b
    check-cast v0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogHandle;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogHandle;->notifyOnNegativeButtonClicked()V

    return-void

    .line 899
    :cond_91
    check-cast v0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogHandle;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogHandle;->notifyOnPositiveButtonClicked()V

    return-void
.end method
