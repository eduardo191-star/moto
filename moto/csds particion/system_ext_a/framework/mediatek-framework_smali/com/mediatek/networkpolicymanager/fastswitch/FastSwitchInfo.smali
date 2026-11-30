.class public Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
.super Ljava/lang/Object;
.source "FastSwitchInfo.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final blacklist ACTION_NF_BASE:I = 0xc8

.field public static final blacklist ACTION_NF_SCR_STA:I = 0xc9

.field public static final blacklist ACTION_REPORT_BASE:I = 0x64

.field public static final blacklist ACTION_REPORT_FLQ:I = 0x68

.field public static final blacklist ACTION_REPORT_GEN:I = 0x6a

.field public static final blacklist ACTION_REPORT_LLQ:I = 0x67

.field public static final blacklist ACTION_REPORT_MS:I = 0x66

.field public static final blacklist ACTION_REPORT_NUM:I = 0x6

.field public static final blacklist ACTION_REPORT_SS:I = 0x69

.field public static final blacklist ACTION_REPORT_STA:I = 0x65

.field public static final blacklist ACTION_REQ_BASE:I = 0x0

.field public static final blacklist ACTION_REQ_FEA_OPS:I = 0x15

.field public static final blacklist ACTION_REQ_GEN_ACT:I = 0x14

.field public static final blacklist ACTION_REQ_GET_FLQ:I = 0x11

.field public static final blacklist ACTION_REQ_GET_LLQ:I = 0x10

.field public static final blacklist ACTION_REQ_GET_MS:I = 0x9

.field public static final blacklist ACTION_REQ_GET_NSC:I = 0x13

.field public static final blacklist ACTION_REQ_GET_SS:I = 0x12

.field public static final blacklist ACTION_REQ_GET_STA:I = 0x7

.field public static final blacklist ACTION_REQ_NUM:I = 0x15

.field public static final blacklist ACTION_REQ_PAU_MNR:I = 0x4

.field public static final blacklist ACTION_REQ_REM_ALL_LIN:I = 0xf

.field public static final blacklist ACTION_REQ_REM_ALL_UID:I = 0xc

.field public static final blacklist ACTION_REQ_REM_LIN:I = 0xe

.field public static final blacklist ACTION_REQ_REM_LTR:I = 0x2

.field public static final blacklist ACTION_REQ_REM_UID:I = 0xb

.field public static final blacklist ACTION_REQ_RES_MNR:I = 0x5

.field public static final blacklist ACTION_REQ_SET_LIN:I = 0xd

.field public static final blacklist ACTION_REQ_SET_LTR:I = 0x1

.field public static final blacklist ACTION_REQ_SET_MS:I = 0x8

.field public static final blacklist ACTION_REQ_SET_UID:I = 0xa

.field public static final blacklist ACTION_REQ_STP_MNR:I = 0x6

.field public static final blacklist ACTION_REQ_STR_MNR:I = 0x3

.field public static final blacklist ACTION_SUB_REPORT_BASE:I = 0x0

.field public static final blacklist ACTION_SUB_REPORT_L2RTT_IE_THR:I = 0x3

.field public static final blacklist ACTION_SUB_REPORT_L2RTT_IE_THR_SVR:I = 0x4

.field public static final blacklist ACTION_SUB_REPORT_L2RTT_THR:I = 0x1

.field public static final blacklist ACTION_SUB_REPORT_L2RTT_THR_SVR:I = 0x2

.field public static final blacklist ACTION_SUB_REPORT_L4RTT_THR:I = 0x5

.field public static final blacklist ACTION_SUB_REPORT_L4RTT_THR_SRV:I = 0x6

.field public static final blacklist ACTION_SUB_REPORT_REC_THR:I = 0xb

.field public static final blacklist ACTION_SUB_REPORT_REC_THR_SRV:I = 0xc

.field public static final blacklist ACTION_SUB_REPORT_RSSI_LWEI_THR:I = 0x9

.field public static final blacklist ACTION_SUB_REPORT_RSSI_LWEI_THR_SRV:I = 0xa

.field public static final blacklist ACTION_SUB_REPORT_RSSI_THR:I = 0x7

.field public static final blacklist ACTION_SUB_REPORT_RSSI_THR_SRV:I = 0x8

.field public static final blacklist ACTION_SUB_REP_DBG_BASE:I = 0x1f4

.field public static final blacklist ACTION_SUB_REP_DBG_FS_INFO:I = 0x1f5

.field public static final blacklist ACTION_SUB_REP_DBG_FS_INFO_SRV:I = 0x1f6

.field public static final blacklist ACTION_SUB_REQ_BASE:I = 0x0

.field public static final blacklist ACTION_SUB_REQ_DBG_BASE:I = 0x1f4

.field public static final blacklist ACTION_SUB_REQ_DBG_GET_FS:I = 0x1f6

.field public static final blacklist ACTION_SUB_REQ_DBG_GET_FS_SVR:I = 0x1f7

.field public static final blacklist ACTION_SUB_REQ_DBG_SET_FS:I = 0x1f5

.field public static final blacklist ACTION_SUB_REQ_GET_L2RTT_IE_THR:I = 0x5

.field public static final blacklist ACTION_SUB_REQ_GET_L2RTT_IE_THR_SVR:I = 0x6

.field public static final blacklist ACTION_SUB_REQ_GET_L2RTT_THR:I = 0x2

.field public static final blacklist ACTION_SUB_REQ_GET_L2RTT_THR_SVR:I = 0x3

.field public static final blacklist ACTION_SUB_REQ_GET_L4RTT_THR:I = 0x8

.field public static final blacklist ACTION_SUB_REQ_GET_L4RTT_THR_SVR:I = 0x9

.field public static final blacklist ACTION_SUB_REQ_GET_REC_THR:I = 0x11

.field public static final blacklist ACTION_SUB_REQ_GET_REC_THR_SVR:I = 0x12

.field public static final blacklist ACTION_SUB_REQ_GET_RSSI_LWEI_THR:I = 0xe

.field public static final blacklist ACTION_SUB_REQ_GET_RSSI_LWEI_THR_SVR:I = 0xf

.field public static final blacklist ACTION_SUB_REQ_GET_RSSI_THR:I = 0xb

.field public static final blacklist ACTION_SUB_REQ_GET_RSSI_THR_SVR:I = 0xc

.field public static final blacklist ACTION_SUB_REQ_SET_L2RTT_IE_THR:I = 0x4

.field public static final blacklist ACTION_SUB_REQ_SET_L2RTT_THR:I = 0x1

.field public static final blacklist ACTION_SUB_REQ_SET_L4RTT_THR:I = 0x7

.field public static final blacklist ACTION_SUB_REQ_SET_REC_THR:I = 0x10

.field public static final blacklist ACTION_SUB_REQ_SET_RSSI_LWEI_THR:I = 0xd

.field public static final blacklist ACTION_SUB_REQ_SET_RSSI_THR:I = 0xa

.field public static final blacklist BK_APK_CAP:Ljava/lang/String; = "apkcapability"

.field public static final blacklist BK_APK_PID:Ljava/lang/String; = "apkpid"

.field public static final blacklist BK_APK_UID:Ljava/lang/String; = "apkuid"

.field public static final blacklist BK_ERR_REASON:Ljava/lang/String; = "errorreason"

.field public static final blacklist BK_FEATURE_CTRL:Ljava/lang/String; = "featurecontroller"

.field public static final blacklist BK_IF_INDEX:Ljava/lang/String; = "interfaceindex"

.field public static final blacklist BK_IF_NAME:Ljava/lang/String; = "interfacename"

.field public static final blacklist BK_NW_TYPE:Ljava/lang/String; = "networktype"

.field public static final blacklist BK_PARM_ACT_EXT:Ljava/lang/String; = "parmactext"

.field public static final blacklist BK_PARM_DEBUG:Ljava/lang/String; = "parmdebug"

.field public static final blacklist BK_PARM_L2RTT_IE_THR:Ljava/lang/String; = "parml2rttiethr"

.field public static final blacklist BK_PARM_L2RTT_THR:Ljava/lang/String; = "parml2rttthr"

.field public static final blacklist BK_PARM_L4RTT_THR:Ljava/lang/String; = "parml4rttthr"

.field public static final blacklist BK_PARM_REC_THR:Ljava/lang/String; = "parmreconfirmthr"

.field public static final blacklist BK_PARM_RSSI_LWEI_THR:Ljava/lang/String; = "parmrssilweithr"

.field public static final blacklist BK_PARM_RSSI_THR:Ljava/lang/String; = "parmrssithr"

.field public static final blacklist BK_PF_CAP:Ljava/lang/String; = "platformcapability"

.field public static final blacklist BK_REQ_SOURCE:Ljava/lang/String; = "requestsource"

.field public static final blacklist BK_SCR_STA:Ljava/lang/String; = "screenstate"

.field public static final blacklist BK_TIMEOUT_INMS:Ljava/lang/String; = "TIMEOUTINMS"

.field public static final blacklist BV_PARM_DEF:Ljava/lang/String; = "JXNDEF"

.field public static final blacklist BV_PARM_QRY:Ljava/lang/String; = "JXNQRY"

.field public static final blacklist BV_PARM_SVR:Ljava/lang/String; = "JXNSVR"

.field public static final blacklist BV_REQ_SOURCE_F:Ljava/lang/String; = "fwservice"

.field public static final blacklist BV_REQ_SOURCE_P:Ljava/lang/String; = "platform"

.field public static final blacklist BV_REQ_SOURCE_PP:Ljava/lang/String; = "platformprotect"

.field public static final blacklist BV_REQ_SOURCE_S:Ljava/lang/String; = "sdk"

.field public static final blacklist BV_REQ_SOURCE_SP:Ljava/lang/String; = "sdkprotect"

.field public static final blacklist BV_SCR_STA_OFF:Ljava/lang/String; = "screenoff"

.field public static final blacklist BV_SCR_STA_ON:Ljava/lang/String; = "screenon"

.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;",
            ">;"
        }
    .end annotation
.end field

.field public static final blacklist FASTSWITCH_VERSION_1:I = 0x1

.field public static final blacklist FASTSWITCH_VERSION_BASE:I = 0x0

.field public static final blacklist LINKQUALITY_LEVEL_BASE:I = 0x0

.field public static final blacklist LINKQUALITY_LEVEL_GOOD:I = 0x5

.field public static final blacklist LINKQUALITY_LEVEL_GREAT:I = 0x6

.field public static final blacklist LINKQUALITY_LEVEL_MODERATE:I = 0x4

.field public static final blacklist LINKQUALITY_LEVEL_NUM:I = 0x6

.field public static final blacklist LINKQUALITY_LEVEL_POOR:I = 0x3

.field public static final blacklist LINKQUALITY_LEVEL_UNKNOWN:I = 0x1

.field public static final blacklist LINKQUALITY_LEVEL_WORSE:I = 0x2

.field public static final blacklist MAP_BKS_SUBACT:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final blacklist MAP_SUBACT_SUBREP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final blacklist MONITOR_STATE_BASE:I = 0x0

.field public static final blacklist MONITOR_STATE_IDLE:I = 0x4

.field public static final blacklist MONITOR_STATE_NOTSTART:I = 0x2

.field public static final blacklist MONITOR_STATE_NUM:I = 0x4

.field public static final blacklist MONITOR_STATE_RUNNING:I = 0x3

.field public static final blacklist MONITOR_STATE_UNKNOWN:I = 0x1

.field public static final blacklist NETWORK_TYPE_BASE:I = 0x1

.field public static final blacklist NETWORK_TYPE_BLUETOOTH:I = 0x8

.field public static final blacklist NETWORK_TYPE_ETHERNET:I = 0x10

.field public static final blacklist NETWORK_TYPE_MAX:I = 0x20

.field public static final blacklist NETWORK_TYPE_MOBILE:I = 0x2

.field public static final blacklist NETWORK_TYPE_UNKNOWN:I = 0x1

.field public static final blacklist NETWORK_TYPE_WIFI:I = 0x4

.field public static final blacklist SENSITIVITY_LEVEL_BASE:I = 0x0

.field public static final blacklist SENSITIVITY_LEVEL_HIGH:I = 0x4

.field public static final blacklist SENSITIVITY_LEVEL_LOW:I = 0x2

.field public static final blacklist SENSITIVITY_LEVEL_MEDIUM:I = 0x3

.field public static final blacklist SENSITIVITY_LEVEL_NUM:I = 0x4

.field public static final blacklist SENSITIVITY_LEVEL_UNKNOWN:I = 0x1

.field public static final blacklist SIGNAL_STRENGTH_BASE:I = 0x0

.field public static final blacklist SIGNAL_STRENGTH_GOOD:I = 0x5

.field public static final blacklist SIGNAL_STRENGTH_GREAT:I = 0x6

.field public static final blacklist SIGNAL_STRENGTH_MODERATE:I = 0x4

.field public static final blacklist SIGNAL_STRENGTH_NONE_OR_UNKNOWN:I = 0x1

.field public static final blacklist SIGNAL_STRENGTH_NUM:I = 0x6

.field public static final blacklist SIGNAL_STRENGTH_POOR:I = 0x3

.field public static final blacklist SIGNAL_STRENGTH_WORSE:I = 0x2


# instance fields
.field private blacklist mAction:I

.field private blacklist mBundle:Landroid/os/Bundle;

.field private blacklist mDstIp:Ljava/lang/String;

.field private blacklist mDstPort:I

.field private blacklist mFullLinkQuality:I

.field private blacklist mLocalLinkQuality:I

.field private blacklist mMonitorSensitivity:I

.field private blacklist mMonitorState:I

.field private blacklist mNetworkType:I

.field private blacklist mProto:I

.field private blacklist mSignalStrength:I

.field private blacklist mSrcIp:Ljava/lang/String;

.field private blacklist mSrcPort:I

.field private blacklist mUid:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 16

    .line 486
    const/16 v0, 0x8

    new-array v1, v0, [Ljava/util/Map$Entry;

    .line 487
    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "parmactext"

    invoke-static {v4, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    aput-object v3, v1, v2

    .line 488
    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "parml2rttthr"

    invoke-static {v5, v4}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v4

    aput-object v4, v1, v3

    .line 489
    const/4 v4, 0x4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const-string v6, "parml2rttiethr"

    invoke-static {v6, v5}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v5

    const/4 v6, 0x2

    aput-object v5, v1, v6

    .line 490
    const/4 v5, 0x7

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const-string v8, "parml4rttthr"

    invoke-static {v8, v7}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v7

    const/4 v8, 0x3

    aput-object v7, v1, v8

    .line 491
    const/16 v7, 0xa

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-string v10, "parmrssithr"

    invoke-static {v10, v9}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v9

    aput-object v9, v1, v4

    .line 492
    const/16 v9, 0xd

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const-string v11, "parmrssilweithr"

    invoke-static {v11, v10}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v10

    const/4 v11, 0x5

    aput-object v10, v1, v11

    .line 493
    const/16 v10, 0x10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const-string v12, "parmreconfirmthr"

    invoke-static {v12, v10}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v10

    const/4 v12, 0x6

    aput-object v10, v1, v12

    .line 494
    const/16 v10, 0x1f5

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const-string v14, "parmdebug"

    invoke-static {v14, v13}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v13

    aput-object v13, v1, v5

    .line 486
    invoke-static {v1}, Ljava/util/Map;->ofEntries([Ljava/util/Map$Entry;)Ljava/util/Map;

    move-result-object v1

    sput-object v1, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->MAP_BKS_SUBACT:Ljava/util/Map;

    .line 497
    const/16 v1, 0xe

    new-array v13, v1, [Ljava/util/Map$Entry;

    .line 498
    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v14

    .line 499
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v15

    .line 498
    invoke-static {v14, v15}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v14

    aput-object v14, v13, v2

    .line 500
    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    .line 501
    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v14

    .line 500
    invoke-static {v2, v14}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v2

    aput-object v2, v13, v3

    .line 502
    invoke-static {v11}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    .line 503
    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    .line 502
    invoke-static {v2, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v2

    aput-object v2, v13, v6

    .line 504
    invoke-static {v12}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    .line 505
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    .line 504
    invoke-static {v2, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v2

    aput-object v2, v13, v8

    .line 506
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    .line 507
    invoke-static {v11}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    .line 506
    invoke-static {v2, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v2

    aput-object v2, v13, v4

    .line 508
    const/16 v2, 0x9

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    .line 509
    invoke-static {v12}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    .line 508
    invoke-static {v3, v4}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    aput-object v3, v13, v11

    .line 510
    const/16 v3, 0xb

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    .line 511
    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    .line 510
    invoke-static {v4, v6}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v4

    aput-object v4, v13, v12

    .line 512
    const/16 v4, 0xc

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    .line 513
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    .line 512
    invoke-static {v6, v8}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v6

    aput-object v6, v13, v5

    .line 514
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    .line 515
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    .line 514
    invoke-static {v1, v5}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v1

    aput-object v1, v13, v0

    .line 516
    const/16 v0, 0xf

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 517
    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    .line 516
    invoke-static {v0, v1}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v0

    aput-object v0, v13, v2

    .line 518
    const/16 v0, 0x11

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 519
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    .line 518
    invoke-static {v0, v1}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v0

    aput-object v0, v13, v7

    .line 520
    const/16 v0, 0x12

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 521
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    .line 520
    invoke-static {v0, v1}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v0

    aput-object v0, v13, v3

    .line 522
    const/16 v0, 0x1f6

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    .line 523
    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    .line 522
    invoke-static {v1, v2}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v1

    aput-object v1, v13, v4

    .line 524
    const/16 v1, 0x1f7

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    .line 525
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 524
    invoke-static {v1, v0}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v0

    aput-object v0, v13, v9

    .line 497
    invoke-static {v13}, Ljava/util/Map;->ofEntries([Ljava/util/Map$Entry;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->MAP_SUBACT_SUBREP:Ljava/util/Map;

    .line 845
    new-instance v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo$1;

    invoke-direct {v0}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo$1;-><init>()V

    sput-object v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>(IIIIIIILandroid/os/Bundle;ILjava/lang/String;Ljava/lang/String;III)V
    .registers 30
    .param p1, "type"    # I
    .param p2, "act"    # I
    .param p3, "ss"    # I
    .param p4, "ms"    # I
    .param p5, "llq"    # I
    .param p6, "flq"    # I
    .param p7, "sta"    # I
    .param p8, "b"    # Landroid/os/Bundle;
    .param p9, "uid"    # I
    .param p10, "srcIp"    # Ljava/lang/String;
    .param p11, "dstIp"    # Ljava/lang/String;
    .param p12, "srcPort"    # I
    .param p13, "dstPort"    # I
    .param p14, "proto"    # I

    .line 720
    move-object v0, p0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 534
    const/4 v1, -0x1

    iput v1, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mNetworkType:I

    .line 542
    iput v1, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mAction:I

    .line 550
    iput v1, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mSignalStrength:I

    .line 558
    iput v1, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mMonitorSensitivity:I

    .line 569
    iput v1, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mLocalLinkQuality:I

    .line 570
    iput v1, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mFullLinkQuality:I

    .line 578
    iput v1, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mMonitorState:I

    .line 597
    const/4 v2, 0x0

    iput-object v2, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mBundle:Landroid/os/Bundle;

    .line 608
    iput v1, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mUid:I

    .line 614
    iput-object v2, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mSrcIp:Ljava/lang/String;

    .line 615
    iput-object v2, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mDstIp:Ljava/lang/String;

    .line 620
    iput v1, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mSrcPort:I

    .line 621
    iput v1, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mDstPort:I

    .line 626
    iput v1, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mProto:I

    .line 721
    move/from16 v1, p1

    iput v1, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mNetworkType:I

    .line 722
    move/from16 v2, p2

    iput v2, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mAction:I

    .line 723
    move/from16 v3, p3

    iput v3, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mSignalStrength:I

    .line 724
    move/from16 v4, p4

    iput v4, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mMonitorSensitivity:I

    .line 725
    move/from16 v5, p5

    iput v5, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mLocalLinkQuality:I

    .line 726
    move/from16 v6, p6

    iput v6, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mFullLinkQuality:I

    .line 727
    move/from16 v7, p7

    iput v7, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mMonitorState:I

    .line 728
    move-object/from16 v8, p8

    iput-object v8, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mBundle:Landroid/os/Bundle;

    .line 729
    move/from16 v9, p9

    iput v9, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mUid:I

    .line 730
    move-object/from16 v10, p10

    iput-object v10, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mSrcIp:Ljava/lang/String;

    .line 731
    move-object/from16 v11, p11

    iput-object v11, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mDstIp:Ljava/lang/String;

    .line 732
    move/from16 v12, p12

    iput v12, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mSrcPort:I

    .line 733
    move/from16 v13, p13

    iput v13, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mDstPort:I

    .line 734
    move/from16 v14, p14

    iput v14, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mProto:I

    .line 735
    return-void
.end method

.method public constructor blacklist <init>(IIILandroid/os/Bundle;)V
    .registers 20
    .param p1, "type"    # I
    .param p2, "action"    # I
    .param p3, "p"    # I
    .param p4, "b"    # Landroid/os/Bundle;

    .line 677
    const/4 v13, -0x1

    const/4 v14, -0x1

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, -0x1

    move-object v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p3

    move/from16 v5, p3

    move/from16 v6, p3

    move/from16 v7, p3

    move-object/from16 v8, p4

    move/from16 v9, p3

    invoke-direct/range {v0 .. v14}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;-><init>(IIIIIIILandroid/os/Bundle;ILjava/lang/String;Ljava/lang/String;III)V

    .line 678
    return-void
.end method

.method public constructor blacklist <init>(IILandroid/os/Bundle;)V
    .registers 19
    .param p1, "type"    # I
    .param p2, "action"    # I
    .param p3, "b"    # Landroid/os/Bundle;

    .line 653
    const/4 v13, -0x1

    const/4 v14, -0x1

    const/4 v3, -0x1

    const/4 v4, -0x1

    const/4 v5, -0x1

    const/4 v6, -0x1

    const/4 v7, -0x1

    const/4 v9, -0x1

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, -0x1

    move-object v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v8, p3

    invoke-direct/range {v0 .. v14}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;-><init>(IIIIIIILandroid/os/Bundle;ILjava/lang/String;Ljava/lang/String;III)V

    .line 654
    return-void
.end method

.method public constructor blacklist <init>(IILjava/lang/String;Ljava/lang/String;IIILandroid/os/Bundle;)V
    .registers 24
    .param p1, "type"    # I
    .param p2, "action"    # I
    .param p3, "srcIp"    # Ljava/lang/String;
    .param p4, "dstIp"    # Ljava/lang/String;
    .param p5, "srcPort"    # I
    .param p6, "dstPort"    # I
    .param p7, "proto"    # I
    .param p8, "b"    # Landroid/os/Bundle;

    .line 699
    const/4 v7, -0x1

    const/4 v9, -0x1

    const/4 v3, -0x1

    const/4 v4, -0x1

    const/4 v5, -0x1

    const/4 v6, -0x1

    move-object v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v8, p8

    move-object/from16 v10, p3

    move-object/from16 v11, p4

    move/from16 v12, p5

    move/from16 v13, p6

    move/from16 v14, p7

    invoke-direct/range {v0 .. v14}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;-><init>(IIIIIIILandroid/os/Bundle;ILjava/lang/String;Ljava/lang/String;III)V

    .line 700
    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 737
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 534
    const/4 v0, -0x1

    iput v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mNetworkType:I

    .line 542
    iput v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mAction:I

    .line 550
    iput v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mSignalStrength:I

    .line 558
    iput v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mMonitorSensitivity:I

    .line 569
    iput v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mLocalLinkQuality:I

    .line 570
    iput v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mFullLinkQuality:I

    .line 578
    iput v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mMonitorState:I

    .line 597
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mBundle:Landroid/os/Bundle;

    .line 608
    iput v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mUid:I

    .line 614
    iput-object v1, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mSrcIp:Ljava/lang/String;

    .line 615
    iput-object v1, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mDstIp:Ljava/lang/String;

    .line 620
    iput v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mSrcPort:I

    .line 621
    iput v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mDstPort:I

    .line 626
    iput v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mProto:I

    .line 738
    invoke-direct {p0, p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->readFromParcel(Landroid/os/Parcel;)V

    .line 739
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public constructor blacklist <init>(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V
    .registers 18
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 633
    move-object/from16 v0, p1

    iget v2, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mNetworkType:I

    iget v3, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mAction:I

    iget v4, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mSignalStrength:I

    iget v5, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mMonitorSensitivity:I

    iget v6, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mLocalLinkQuality:I

    iget v7, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mFullLinkQuality:I

    iget v8, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mMonitorState:I

    iget-object v9, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mBundle:Landroid/os/Bundle;

    iget v10, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mUid:I

    iget-object v11, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mSrcIp:Ljava/lang/String;

    iget-object v12, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mDstIp:Ljava/lang/String;

    iget v13, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mSrcPort:I

    iget v14, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mDstPort:I

    iget v15, v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mProto:I

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v15}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;-><init>(IIIIIIILandroid/os/Bundle;ILjava/lang/String;Ljava/lang/String;III)V

    .line 636
    return-void
.end method

.method private blacklist readFromParcel(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "in"    # Landroid/os/Parcel;

    .line 829
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mNetworkType:I

    .line 830
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mAction:I

    .line 831
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mSignalStrength:I

    .line 832
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mMonitorSensitivity:I

    .line 833
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mLocalLinkQuality:I

    .line 834
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mFullLinkQuality:I

    .line 835
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mMonitorState:I

    .line 836
    invoke-virtual {p1}, Landroid/os/Parcel;->readBundle()Landroid/os/Bundle;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mBundle:Landroid/os/Bundle;

    .line 837
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mUid:I

    .line 838
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mSrcIp:Ljava/lang/String;

    .line 839
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mDstIp:Ljava/lang/String;

    .line 840
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mSrcPort:I

    .line 841
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mDstPort:I

    .line 842
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mProto:I

    .line 843
    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 743
    const/4 v0, 0x0

    return v0
.end method

.method public final blacklist getAction()I
    .registers 2

    .line 751
    iget v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mAction:I

    return v0
.end method

.method public final blacklist getBundle()Landroid/os/Bundle;
    .registers 2

    .line 775
    iget-object v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mBundle:Landroid/os/Bundle;

    return-object v0
.end method

.method public blacklist getDstIp()Ljava/lang/String;
    .registers 2

    .line 795
    iget-object v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mDstIp:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getDstPort()I
    .registers 2

    .line 803
    iget v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mDstPort:I

    return v0
.end method

.method public final blacklist getFullLinkQuality()I
    .registers 2

    .line 767
    iget v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mFullLinkQuality:I

    return v0
.end method

.method public final blacklist getLocalLinkQuality()I
    .registers 2

    .line 763
    iget v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mLocalLinkQuality:I

    return v0
.end method

.method public final blacklist getMonitorSensitivity()I
    .registers 2

    .line 759
    iget v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mMonitorSensitivity:I

    return v0
.end method

.method public final blacklist getMonitorState()I
    .registers 2

    .line 771
    iget v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mMonitorState:I

    return v0
.end method

.method public final blacklist getNetworkType()I
    .registers 2

    .line 747
    iget v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mNetworkType:I

    return v0
.end method

.method public blacklist getProto()I
    .registers 2

    .line 807
    iget v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mProto:I

    return v0
.end method

.method public final blacklist getSignalStrength()I
    .registers 2

    .line 755
    iget v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mSignalStrength:I

    return v0
.end method

.method public blacklist getSrcIp()Ljava/lang/String;
    .registers 2

    .line 791
    iget-object v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mSrcIp:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getSrcPort()I
    .registers 2

    .line 799
    iget v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mSrcPort:I

    return v0
.end method

.method public blacklist getUid()I
    .registers 2

    .line 787
    iget v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mUid:I

    return v0
.end method

.method public final blacklist resetBundle(Landroid/os/Bundle;)V
    .registers 2
    .param p1, "b"    # Landroid/os/Bundle;

    .line 783
    iput-object p1, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mBundle:Landroid/os/Bundle;

    .line 784
    return-void
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 4

    .line 860
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 861
    .local v0, "sb":Ljava/lang/StringBuilder;
    const-string v1, "FastSwitchInfo("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 862
    iget v1, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mNetworkType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 863
    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 864
    iget v2, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mAction:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 865
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 866
    iget v2, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mSignalStrength:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 867
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 868
    iget v2, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mMonitorSensitivity:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 869
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 870
    iget v2, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mLocalLinkQuality:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 871
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 872
    iget v2, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mFullLinkQuality:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 873
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 874
    iget v2, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mMonitorState:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 875
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 876
    iget-object v2, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mBundle:Landroid/os/Bundle;

    invoke-virtual {v2}, Landroid/os/Bundle;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 877
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 878
    iget v2, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mUid:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 879
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 880
    iget-object v2, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mSrcIp:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 881
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 882
    iget-object v2, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mDstIp:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 883
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 884
    iget v2, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mSrcPort:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 885
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 886
    iget v2, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mDstPort:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 887
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 888
    iget v1, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mProto:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 889
    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 890
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "out"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 812
    iget v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mNetworkType:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 813
    iget v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mAction:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 814
    iget v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mSignalStrength:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 815
    iget v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mMonitorSensitivity:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 816
    iget v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mLocalLinkQuality:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 817
    iget v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mFullLinkQuality:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 818
    iget v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mMonitorState:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 819
    iget-object v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mBundle:Landroid/os/Bundle;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBundle(Landroid/os/Bundle;)V

    .line 820
    iget v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mUid:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 821
    iget-object v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mSrcIp:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 822
    iget-object v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mDstIp:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 823
    iget v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mSrcPort:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 824
    iget v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mDstPort:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 825
    iget v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->mProto:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 826
    return-void
.end method
