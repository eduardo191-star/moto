.class public Lcom/tms/nfc/TmsNfcAdapter;
.super Ljava/lang/Object;
.source "TmsNfcAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tms/nfc/TmsNfcAdapter$M1RawDataModeCallbackImpl;,
        Lcom/tms/nfc/TmsNfcAdapter$M1RawDataModeCallback;
    }
.end annotation


# static fields
.field public static final DEFAULT_AB_TECH_ROUTE:Ljava/lang/String; = "default_ab_tech_route"

.field public static final DEFAULT_AID_ROUTE:Ljava/lang/String; = "default_aid_route"

.field public static final DEFAULT_FELICA_ROUTE:Ljava/lang/String; = "default_felica_route"

.field public static final DEFAULT_ISO_DEP_ROUTE:Ljava/lang/String; = "default_iso_dep_route"

.field public static final DEFAULT_MIFARE_ROUTE:Ljava/lang/String; = "default_mifare_route"

.field public static final DEFAULT_ROUTE:Ljava/lang/String; = "Default"

.field public static final DEFAULT_SC_ROUTE:Ljava/lang/String; = "default_sc_route"

.field public static final ESE_ROUTE:Ljava/lang/String; = "eSE"

.field public static final FEATURE_NAME_MUTE_RATS:Ljava/lang/String; = "muteRats"

.field public static final FEATURE_STATE_DISABLE:I = 0x0

.field public static final FEATURE_STATE_ENABLE:I = 0x1

.field public static final FEATURE_STATE_UNKNOWN:I = -0x1

.field public static final FLAG_OFF:I = 0x0

.field public static final FLAG_ON:I = 0x1

.field public static final HCE_ROUTE:Ljava/lang/String; = "HCE"

.field public static final M1_RAW_DATA_MODE_STATE_OFF:I = 0x0

.field public static final M1_RAW_DATA_MODE_STATE_ON:I = 0x2

.field public static final M1_RAW_DATA_MODE_STATE_TURNING_ON:I = 0x1

.field public static final MODE_HCE:I = 0x2

.field public static final MODE_P2P:I = 0x4

.field public static final MODE_READER:I = 0x1

.field public static final RF_LISTEN_MASK_A:I = 0x1

.field public static final RF_LISTEN_MASK_B:I = 0x2

.field public static final RF_LISTEN_MASK_F:I = 0x4

.field public static final RF_LISTEN_NOT_SPECIFIED:I = 0xf0

.field public static final RF_POLL_MASK_A:I = 0x1

.field public static final RF_POLL_MASK_B:I = 0x2

.field public static final RF_POLL_MASK_F:I = 0x4

.field public static final RF_POLL_MASK_V:I = 0x8

.field public static final RF_POLL_NOT_SPECIFIED:I = 0xf0

.field public static final RF_PROTOCOL_ISO_DEP:I = 0x4

.field public static final RF_PROTOCOL_MIFARE:I = 0x80

.field public static final RF_PROTOCOL_NFC_DEP:I = 0x5

.field public static final RF_PROTOCOL_NONE:I = -0x1

.field public static final SERVICE_NAME:Ljava/lang/String; = "nfc_tms"

.field public static final SE_ESE1:Ljava/lang/String; = "eSE"

.field public static final SE_SIM1:Ljava/lang/String; = "SIM1"

.field public static final SE_SIM2:Ljava/lang/String; = "SIM2"

.field public static final SE_STATE_ACTIVATED:Ljava/lang/String; = "Active"

.field public static final SE_STATE_AVAILABLE:Ljava/lang/String; = "Available"

.field public static final SE_STATE_NOT_AVAILABLE:Ljava/lang/String; = "N/A"

.field private static final TAG:Ljava/lang/String; = "TmsNfcAdapter"

.field public static final UICC2_ROUTE:Ljava/lang/String; = "UICC2"

.field public static final UICC_ROUTE:Ljava/lang/String; = "UICC"

.field static sIsInitialized:Z

.field static sService:Landroid/nfc/INfcAdapter;

.field static sTmsNfcAdapters:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Landroid/content/Context;",
            "Lcom/tms/nfc/TmsNfcAdapter;",
            ">;"
        }
    .end annotation
.end field

.field static sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;


# instance fields
.field final mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 35
    const/4 v0, 0x0

    sput-boolean v0, Lcom/tms/nfc/TmsNfcAdapter;->sIsInitialized:Z

    .line 45
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/tms/nfc/TmsNfcAdapter;->sTmsNfcAdapters:Ljava/util/HashMap;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 99
    iput-object p1, p0, Lcom/tms/nfc/TmsNfcAdapter;->mContext:Landroid/content/Context;

    .line 100
    invoke-static {}, Lcom/tms/nfc/TmsNfcAdapter;->getServiceInterface()Landroid/nfc/INfcAdapter;

    move-result-object v0

    sput-object v0, Lcom/tms/nfc/TmsNfcAdapter;->sService:Landroid/nfc/INfcAdapter;

    .line 101
    return-void
.end method

.method private static attemptDeadServiceRecovery(Ljava/lang/Exception;)V
    .registers 4
    .param p0, "e"    # Ljava/lang/Exception;

    .line 176
    const-string v0, "Service dead - attempting to recover"

    const-string v1, "TmsNfcAdapter"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 177
    invoke-static {}, Lcom/tms/nfc/TmsNfcAdapter;->getServiceInterface()Landroid/nfc/INfcAdapter;

    move-result-object v0

    .line 178
    .local v0, "service":Landroid/nfc/INfcAdapter;
    if-nez v0, :cond_13

    .line 179
    const-string v2, "could not retrieve NFC service during service recovery"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 182
    return-void

    .line 186
    :cond_13
    sput-object v0, Lcom/tms/nfc/TmsNfcAdapter;->sService:Landroid/nfc/INfcAdapter;

    .line 187
    invoke-static {}, Lcom/tms/nfc/TmsNfcAdapter;->getServiceVendorInterface()Lcom/tms/nfc/ITmsNfcAdapter;

    move-result-object v1

    sput-object v1, Lcom/tms/nfc/TmsNfcAdapter;->sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;

    .line 188
    return-void
.end method

.method private static checkNfcServiceAlive()V
    .registers 2

    .line 196
    sget-object v0, Lcom/tms/nfc/TmsNfcAdapter;->sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;

    if-eqz v0, :cond_10

    sget-object v0, Lcom/tms/nfc/TmsNfcAdapter;->sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;

    invoke-interface {v0}, Lcom/tms/nfc/ITmsNfcAdapter;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-interface {v0}, Landroid/os/IBinder;->pingBinder()Z

    move-result v0

    if-nez v0, :cond_1b

    .line 197
    :cond_10
    const-string v0, "TmsNfcAdapter"

    const-string v1, "NfcService Died, now try to recovery"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 198
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/tms/nfc/TmsNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 200
    :cond_1b
    return-void
.end method

.method public static declared-synchronized getDefaultAdapter(Landroid/content/Context;)Lcom/tms/nfc/TmsNfcAdapter;
    .registers 6
    .param p0, "context"    # Landroid/content/Context;

    const-class v0, Lcom/tms/nfc/TmsNfcAdapter;

    monitor-enter v0

    .line 110
    :try_start_3
    invoke-static {p0}, Landroid/nfc/NfcAdapter;->getDefaultAdapter(Landroid/content/Context;)Landroid/nfc/NfcAdapter;

    move-result-object v1

    if-nez v1, :cond_13

    .line 111
    const-string v1, "TmsNfcAdapter"

    const-string v2, "getDefaultAdapter = null"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_96

    .line 112
    monitor-exit v0

    const/4 v0, 0x0

    return-object v0

    .line 115
    :cond_13
    :try_start_13
    sget-object v1, Lcom/tms/nfc/TmsNfcAdapter;->sTmsNfcAdapters:Ljava/util/HashMap;

    invoke-virtual {v1, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tms/nfc/TmsNfcAdapter;

    .line 116
    .local v1, "adapter":Lcom/tms/nfc/TmsNfcAdapter;
    if-nez v1, :cond_28

    .line 117
    new-instance v2, Lcom/tms/nfc/TmsNfcAdapter;

    invoke-direct {v2, p0}, Lcom/tms/nfc/TmsNfcAdapter;-><init>(Landroid/content/Context;)V

    move-object v1, v2

    .line 118
    sget-object v2, Lcom/tms/nfc/TmsNfcAdapter;->sTmsNfcAdapters:Ljava/util/HashMap;

    invoke-virtual {v2, p0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 121
    :cond_28
    sget-boolean v2, Lcom/tms/nfc/TmsNfcAdapter;->sIsInitialized:Z

    if-nez v2, :cond_7c

    .line 122
    sget-object v2, Lcom/tms/nfc/TmsNfcAdapter;->sService:Landroid/nfc/INfcAdapter;

    if-nez v2, :cond_50

    .line 123
    invoke-static {}, Lcom/tms/nfc/TmsNfcAdapter;->getServiceInterface()Landroid/nfc/INfcAdapter;

    move-result-object v2

    sput-object v2, Lcom/tms/nfc/TmsNfcAdapter;->sService:Landroid/nfc/INfcAdapter;

    .line 124
    const-string v2, "TmsNfcAdapter"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "sService = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Lcom/tms/nfc/TmsNfcAdapter;->sService:Landroid/nfc/INfcAdapter;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    :cond_50
    sget-object v2, Lcom/tms/nfc/TmsNfcAdapter;->sService:Landroid/nfc/INfcAdapter;

    if-eqz v2, :cond_6f

    .line 132
    invoke-static {}, Lcom/tms/nfc/TmsNfcAdapter;->getServiceVendorInterface()Lcom/tms/nfc/ITmsNfcAdapter;

    move-result-object v2

    sput-object v2, Lcom/tms/nfc/TmsNfcAdapter;->sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;

    .line 133
    sget-object v2, Lcom/tms/nfc/TmsNfcAdapter;->sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;

    if-eqz v2, :cond_62

    .line 138
    const/4 v2, 0x1

    sput-boolean v2, Lcom/tms/nfc/TmsNfcAdapter;->sIsInitialized:Z

    goto :goto_7c

    .line 134
    :cond_62
    const-string v2, "TmsNfcAdapter"

    const-string v3, "could not retrieve TMS NFC service"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    new-instance v2, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v2}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v2

    .line 128
    :cond_6f
    const-string v2, "TmsNfcAdapter"

    const-string v3, "could not retrieve NFC service"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    new-instance v2, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v2}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v2

    .line 141
    :cond_7c
    :goto_7c
    const-string v2, "TmsNfcAdapter"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "adapter = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_94
    .catchall {:try_start_13 .. :try_end_94} :catchall_96

    .line 142
    monitor-exit v0

    return-object v1

    .line 109
    .end local v1    # "adapter":Lcom/tms/nfc/TmsNfcAdapter;
    .end local p0    # "context":Landroid/content/Context;
    :catchall_96
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static getServiceInterface()Landroid/nfc/INfcAdapter;
    .registers 2

    .line 148
    const-string v0, "nfc"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 149
    .local v0, "b":Landroid/os/IBinder;
    if-nez v0, :cond_a

    .line 150
    const/4 v1, 0x0

    return-object v1

    .line 152
    :cond_a
    invoke-static {v0}, Landroid/nfc/INfcAdapter$Stub;->asInterface(Landroid/os/IBinder;)Landroid/nfc/INfcAdapter;

    move-result-object v1

    return-object v1
.end method

.method private static getServiceVendorInterface()Lcom/tms/nfc/ITmsNfcAdapter;
    .registers 3

    .line 156
    sget-object v0, Lcom/tms/nfc/TmsNfcAdapter;->sService:Landroid/nfc/INfcAdapter;

    if-eqz v0, :cond_17

    .line 161
    const/4 v0, 0x0

    :try_start_5
    sget-object v1, Lcom/tms/nfc/TmsNfcAdapter;->sService:Landroid/nfc/INfcAdapter;

    const-string v2, "nfc_tms"

    invoke-interface {v1, v2}, Landroid/nfc/INfcAdapter;->getNfcAdapterVendorInterface(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    .line 162
    .local v1, "b":Landroid/os/IBinder;
    if-nez v1, :cond_10

    .line 163
    return-object v0

    .line 165
    :cond_10
    invoke-static {v1}, Lcom/tms/nfc/ITmsNfcAdapter$Stub;->asInterface(Landroid/os/IBinder;)Lcom/tms/nfc/ITmsNfcAdapter;

    move-result-object v0
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_14} :catch_15

    return-object v0

    .line 166
    .end local v1    # "b":Landroid/os/IBinder;
    :catch_15
    move-exception v1

    .line 167
    .local v1, "e":Landroid/os/RemoteException;
    return-object v0

    .line 157
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_17
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "You need a reference from NfcAdapter to use the TMS NFC APIs"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public changeRfParams([BZ)I
    .registers 4
    .param p1, "data"    # [B
    .param p2, "lastCmd"    # Z

    .line 674
    invoke-static {}, Lcom/tms/nfc/TmsNfcAdapter;->checkNfcServiceAlive()V

    .line 676
    :try_start_3
    sget-object v0, Lcom/tms/nfc/TmsNfcAdapter;->sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;

    invoke-interface {v0, p1, p2}, Lcom/tms/nfc/ITmsNfcAdapter;->changeRfParams([BZ)I

    move-result v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_9} :catch_a

    return v0

    .line 677
    :catch_a
    move-exception v0

    .line 678
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 679
    invoke-static {v0}, Lcom/tms/nfc/TmsNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 681
    .end local v0    # "e":Ljava/lang/Exception;
    const/16 v0, 0xff

    return v0
.end method

.method public disableM1RawDataMode()Z
    .registers 4

    .line 567
    invoke-static {}, Lcom/tms/nfc/TmsNfcAdapter;->checkNfcServiceAlive()V

    .line 569
    const/4 v0, 0x0

    :try_start_4
    sget-object v1, Lcom/tms/nfc/TmsNfcAdapter;->sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;

    const/4 v2, 0x0

    invoke-interface {v1, v0, v2}, Lcom/tms/nfc/ITmsNfcAdapter;->setM1RawDataModeEnable(ZLcom/tms/nfc/IM1RawDataModeCallback;)Z

    move-result v0
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_b} :catch_c

    return v0

    .line 570
    :catch_c
    move-exception v1

    .line 571
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 572
    invoke-static {v1}, Lcom/tms/nfc/TmsNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 574
    .end local v1    # "e":Ljava/lang/Exception;
    return v0
.end method

.method public doReadT4tData([B)[B
    .registers 4
    .param p1, "fileId"    # [B

    .line 737
    invoke-static {}, Lcom/tms/nfc/TmsNfcAdapter;->checkNfcServiceAlive()V

    .line 739
    :try_start_3
    sget-object v0, Lcom/tms/nfc/TmsNfcAdapter;->sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;

    invoke-interface {v0, p1}, Lcom/tms/nfc/ITmsNfcAdapter;->doReadT4tData([B)[B

    move-result-object v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_9} :catch_a

    return-object v0

    .line 740
    :catch_a
    move-exception v0

    .line 741
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 742
    invoke-static {v0}, Lcom/tms/nfc/TmsNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 743
    const/4 v1, 0x0

    return-object v1
.end method

.method public doWriteT4tData([B[BI)I
    .registers 6
    .param p1, "fileId"    # [B
    .param p2, "data"    # [B
    .param p3, "length"    # I

    .line 718
    invoke-static {}, Lcom/tms/nfc/TmsNfcAdapter;->checkNfcServiceAlive()V

    .line 720
    :try_start_3
    sget-object v0, Lcom/tms/nfc/TmsNfcAdapter;->sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;

    invoke-interface {v0, p1, p2, p3}, Lcom/tms/nfc/ITmsNfcAdapter;->doWriteT4tData([B[BI)I

    move-result v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_9} :catch_a

    return v0

    .line 721
    :catch_a
    move-exception v0

    .line 722
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 723
    invoke-static {v0}, Lcom/tms/nfc/TmsNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 724
    const/4 v1, -0x1

    return v1
.end method

.method public enableM1RawDataMode(Lcom/tms/nfc/TmsNfcAdapter$M1RawDataModeCallback;)Z
    .registers 5
    .param p1, "callback"    # Lcom/tms/nfc/TmsNfcAdapter$M1RawDataModeCallback;

    .line 551
    invoke-static {}, Lcom/tms/nfc/TmsNfcAdapter;->checkNfcServiceAlive()V

    .line 553
    :try_start_3
    sget-object v0, Lcom/tms/nfc/TmsNfcAdapter;->sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;

    new-instance v1, Lcom/tms/nfc/TmsNfcAdapter$M1RawDataModeCallbackImpl;

    invoke-direct {v1, p1}, Lcom/tms/nfc/TmsNfcAdapter$M1RawDataModeCallbackImpl;-><init>(Lcom/tms/nfc/TmsNfcAdapter$M1RawDataModeCallback;)V

    const/4 v2, 0x1

    invoke-interface {v0, v2, v1}, Lcom/tms/nfc/ITmsNfcAdapter;->setM1RawDataModeEnable(ZLcom/tms/nfc/IM1RawDataModeCallback;)Z

    move-result v0
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_f} :catch_10

    return v0

    .line 554
    :catch_10
    move-exception v0

    .line 555
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 556
    invoke-static {v0}, Lcom/tms/nfc/TmsNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 558
    .end local v0    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public enableT4tContactlessWrite(Z)Z
    .registers 4
    .param p1, "enable"    # Z

    .line 787
    invoke-static {}, Lcom/tms/nfc/TmsNfcAdapter;->checkNfcServiceAlive()V

    .line 789
    :try_start_3
    sget-object v0, Lcom/tms/nfc/TmsNfcAdapter;->sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;

    invoke-interface {v0, p1}, Lcom/tms/nfc/ITmsNfcAdapter;->enableT4tContactlessWrite(Z)Z

    move-result v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_9} :catch_a

    return v0

    .line 790
    :catch_a
    move-exception v0

    .line 791
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 792
    invoke-static {v0}, Lcom/tms/nfc/TmsNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 793
    const/4 v1, 0x0

    return v1
.end method

.method public enableT4tNfceeRoute(Z)Z
    .registers 4
    .param p1, "enable"    # Z

    .line 753
    invoke-static {}, Lcom/tms/nfc/TmsNfcAdapter;->checkNfcServiceAlive()V

    .line 755
    :try_start_3
    sget-object v0, Lcom/tms/nfc/TmsNfcAdapter;->sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;

    invoke-interface {v0, p1}, Lcom/tms/nfc/ITmsNfcAdapter;->enableT4tNfceeRoute(Z)Z

    move-result v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_9} :catch_a

    return v0

    .line 756
    :catch_a
    move-exception v0

    .line 757
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 758
    invoke-static {v0}, Lcom/tms/nfc/TmsNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 759
    const/4 v1, 0x0

    return v1
.end method

.method public getActiveSecureElementList()[I
    .registers 3

    .line 689
    invoke-static {}, Lcom/tms/nfc/TmsNfcAdapter;->checkNfcServiceAlive()V

    .line 691
    :try_start_3
    sget-object v0, Lcom/tms/nfc/TmsNfcAdapter;->sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;

    invoke-interface {v0}, Lcom/tms/nfc/ITmsNfcAdapter;->getActiveSecureElementList()[I

    move-result-object v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_9} :catch_a

    return-object v0

    .line 692
    :catch_a
    move-exception v0

    .line 693
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 694
    invoke-static {v0}, Lcom/tms/nfc/TmsNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 695
    const/4 v1, 0x0

    return-object v1
.end method

.method public getFeatureState(Ljava/lang/String;)I
    .registers 3
    .param p1, "featureName"    # Ljava/lang/String;

    .line 915
    invoke-static {}, Lcom/tms/nfc/TmsNfcAdapter;->checkNfcServiceAlive()V

    .line 917
    :try_start_3
    sget-object v0, Lcom/tms/nfc/TmsNfcAdapter;->sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;

    invoke-interface {v0, p1}, Lcom/tms/nfc/ITmsNfcAdapter;->getFeatureState(Ljava/lang/String;)I

    move-result v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_9} :catch_a

    return v0

    .line 918
    :catch_a
    move-exception v0

    .line 919
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 920
    invoke-static {v0}, Lcom/tms/nfc/TmsNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 922
    .end local v0    # "e":Ljava/lang/Exception;
    const/4 v0, -0x1

    return v0
.end method

.method public getHciAdapterService()Landroid/os/IBinder;
    .registers 2

    .line 500
    invoke-static {}, Lcom/tms/nfc/TmsNfcAdapter;->checkNfcServiceAlive()V

    .line 502
    :try_start_3
    sget-object v0, Lcom/tms/nfc/TmsNfcAdapter;->sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;

    invoke-interface {v0}, Lcom/tms/nfc/ITmsNfcAdapter;->getHciAdapterService()Landroid/os/IBinder;

    move-result-object v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_9} :catch_a

    return-object v0

    .line 503
    :catch_a
    move-exception v0

    .line 504
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 505
    invoke-static {v0}, Lcom/tms/nfc/TmsNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 507
    .end local v0    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return-object v0
.end method

.method public getM1RawDataModeState()I
    .registers 2

    .line 605
    invoke-static {}, Lcom/tms/nfc/TmsNfcAdapter;->checkNfcServiceAlive()V

    .line 607
    :try_start_3
    sget-object v0, Lcom/tms/nfc/TmsNfcAdapter;->sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;

    invoke-interface {v0}, Lcom/tms/nfc/ITmsNfcAdapter;->getM1RawDataModeState()I

    move-result v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_9} :catch_a

    return v0

    .line 608
    :catch_a
    move-exception v0

    .line 609
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 610
    invoke-static {v0}, Lcom/tms/nfc/TmsNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 612
    .end local v0    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public getMwVersion()Ljava/lang/String;
    .registers 2

    .line 489
    invoke-static {}, Lcom/tms/nfc/TmsNfcAdapter;->checkNfcServiceAlive()V

    .line 491
    :try_start_3
    sget-object v0, Lcom/tms/nfc/TmsNfcAdapter;->sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;

    invoke-interface {v0}, Lcom/tms/nfc/ITmsNfcAdapter;->getMwVersion()Ljava/lang/String;

    move-result-object v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_9} :catch_a

    return-object v0

    .line 492
    :catch_a
    move-exception v0

    .line 493
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 494
    invoke-static {v0}, Lcom/tms/nfc/TmsNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 496
    .end local v0    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return-object v0
.end method

.method public getNfcFwVersion()Ljava/lang/String;
    .registers 2

    .line 533
    invoke-static {}, Lcom/tms/nfc/TmsNfcAdapter;->checkNfcServiceAlive()V

    .line 535
    :try_start_3
    sget-object v0, Lcom/tms/nfc/TmsNfcAdapter;->sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;

    invoke-interface {v0}, Lcom/tms/nfc/ITmsNfcAdapter;->getNfcFwVersion()Ljava/lang/String;

    move-result-object v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_9} :catch_a

    return-object v0

    .line 536
    :catch_a
    move-exception v0

    .line 537
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 538
    invoke-static {v0}, Lcom/tms/nfc/TmsNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 540
    .end local v0    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return-object v0
.end method

.method public getNfcModelName()Ljava/lang/String;
    .registers 2

    .line 522
    invoke-static {}, Lcom/tms/nfc/TmsNfcAdapter;->checkNfcServiceAlive()V

    .line 524
    :try_start_3
    sget-object v0, Lcom/tms/nfc/TmsNfcAdapter;->sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;

    invoke-interface {v0}, Lcom/tms/nfc/ITmsNfcAdapter;->getNfcModelName()Ljava/lang/String;

    move-result-object v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_9} :catch_a

    return-object v0

    .line 525
    :catch_a
    move-exception v0

    .line 526
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 527
    invoke-static {v0}, Lcom/tms/nfc/TmsNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 529
    .end local v0    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return-object v0
.end method

.method public getNfccSerialNumber()[B
    .registers 2

    .line 511
    invoke-static {}, Lcom/tms/nfc/TmsNfcAdapter;->checkNfcServiceAlive()V

    .line 513
    :try_start_3
    sget-object v0, Lcom/tms/nfc/TmsNfcAdapter;->sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;

    invoke-interface {v0}, Lcom/tms/nfc/ITmsNfcAdapter;->getNfccSerialNumber()[B

    move-result-object v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_9} :catch_a

    return-object v0

    .line 514
    :catch_a
    move-exception v0

    .line 515
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 516
    invoke-static {v0}, Lcom/tms/nfc/TmsNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 518
    .end local v0    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return-object v0
.end method

.method public getRfListenMask()I
    .registers 2

    .line 387
    invoke-static {}, Lcom/tms/nfc/TmsNfcAdapter;->checkNfcServiceAlive()V

    .line 389
    :try_start_3
    sget-object v0, Lcom/tms/nfc/TmsNfcAdapter;->sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;

    invoke-interface {v0}, Lcom/tms/nfc/ITmsNfcAdapter;->getRfListenMask()I

    move-result v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_9} :catch_a

    return v0

    .line 390
    :catch_a
    move-exception v0

    .line 391
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 392
    invoke-static {v0}, Lcom/tms/nfc/TmsNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 394
    .end local v0    # "e":Ljava/lang/Exception;
    const/4 v0, -0x1

    return v0
.end method

.method public getRfPollMask()I
    .registers 2

    .line 423
    invoke-static {}, Lcom/tms/nfc/TmsNfcAdapter;->checkNfcServiceAlive()V

    .line 425
    :try_start_3
    sget-object v0, Lcom/tms/nfc/TmsNfcAdapter;->sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;

    invoke-interface {v0}, Lcom/tms/nfc/ITmsNfcAdapter;->getRfPollMask()I

    move-result v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_9} :catch_a

    return v0

    .line 426
    :catch_a
    move-exception v0

    .line 427
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 428
    invoke-static {v0}, Lcom/tms/nfc/TmsNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 430
    .end local v0    # "e":Ljava/lang/Exception;
    const/4 v0, -0x1

    return v0
.end method

.method public getUserDefaultRoutes()Ljava/util/Map;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 299
    invoke-static {}, Lcom/tms/nfc/TmsNfcAdapter;->checkNfcServiceAlive()V

    .line 301
    :try_start_3
    sget-object v0, Lcom/tms/nfc/TmsNfcAdapter;->sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;

    invoke-interface {v0}, Lcom/tms/nfc/ITmsNfcAdapter;->getDefaultUserRoutes()Ljava/util/Map;

    move-result-object v0
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_9} :catch_a

    return-object v0

    .line 302
    :catch_a
    move-exception v0

    .line 303
    .local v0, "e":Landroid/os/RemoteException;
    invoke-static {v0}, Lcom/tms/nfc/TmsNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 304
    const-string v1, "TmsNfcAdapter"

    const-string v2, "getUserDefaultRoutes failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 305
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public isM1RawDataModeEnabled()Z
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 585
    invoke-static {}, Lcom/tms/nfc/TmsNfcAdapter;->checkNfcServiceAlive()V

    .line 587
    :try_start_3
    sget-object v0, Lcom/tms/nfc/TmsNfcAdapter;->sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;

    invoke-interface {v0}, Lcom/tms/nfc/ITmsNfcAdapter;->isM1RawDataModeEnabled()Z

    move-result v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_9} :catch_a

    return v0

    .line 588
    :catch_a
    move-exception v0

    .line 589
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 590
    invoke-static {v0}, Lcom/tms/nfc/TmsNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 592
    .end local v0    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public isMuteRatsEnabled()Z
    .registers 3

    .line 943
    const-string v0, "muteRats"

    invoke-virtual {p0, v0}, Lcom/tms/nfc/TmsNfcAdapter;->getFeatureState(Ljava/lang/String;)I

    move-result v0

    .line 944
    .local v0, "state":I
    const/4 v1, 0x1

    if-ne v0, v1, :cond_a

    goto :goto_b

    :cond_a
    const/4 v1, 0x0

    :goto_b
    return v1
.end method

.method public isSilentFieldDetectEnabled()Z
    .registers 2

    .line 872
    invoke-static {}, Lcom/tms/nfc/TmsNfcAdapter;->checkNfcServiceAlive()V

    .line 874
    :try_start_3
    sget-object v0, Lcom/tms/nfc/TmsNfcAdapter;->sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;

    invoke-interface {v0}, Lcom/tms/nfc/ITmsNfcAdapter;->isSilentFieldDetectEnabled()Z

    move-result v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_9} :catch_a

    return v0

    .line 875
    :catch_a
    move-exception v0

    .line 876
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 877
    invoke-static {v0}, Lcom/tms/nfc/TmsNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 879
    .end local v0    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public sendNciCommand([B)[B
    .registers 3
    .param p1, "cmd"    # [B

    .line 447
    invoke-static {}, Lcom/tms/nfc/TmsNfcAdapter;->checkNfcServiceAlive()V

    .line 449
    :try_start_3
    sget-object v0, Lcom/tms/nfc/TmsNfcAdapter;->sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;

    invoke-interface {v0, p1}, Lcom/tms/nfc/ITmsNfcAdapter;->sendNciCommand([B)[B

    move-result-object v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_9} :catch_a

    return-object v0

    .line 450
    :catch_a
    move-exception v0

    .line 451
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 452
    invoke-static {v0}, Lcom/tms/nfc/TmsNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 454
    .end local v0    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return-object v0
.end method

.method public sendT4tRawApdu([BI)[B
    .registers 5
    .param p1, "apdu"    # [B
    .param p2, "apduLen"    # I

    .line 771
    invoke-static {}, Lcom/tms/nfc/TmsNfcAdapter;->checkNfcServiceAlive()V

    .line 773
    :try_start_3
    sget-object v0, Lcom/tms/nfc/TmsNfcAdapter;->sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;

    invoke-interface {v0, p1, p2}, Lcom/tms/nfc/ITmsNfcAdapter;->sendT4tRawApdu([BI)[B

    move-result-object v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_9} :catch_a

    return-object v0

    .line 774
    :catch_a
    move-exception v0

    .line 775
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 776
    invoke-static {v0}, Lcom/tms/nfc/TmsNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 777
    const/4 v1, 0x0

    return-object v1
.end method

.method public setAllUserDefaultRoutes(Ljava/lang/String;)V
    .registers 5
    .param p1, "route"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 323
    invoke-static {}, Lcom/tms/nfc/TmsNfcAdapter;->checkNfcServiceAlive()V

    .line 325
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setAllUserDefaultRoutes() - "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TmsNfcAdapter"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 327
    const-string v0, "UICC"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_41

    const-string v0, "UICC2"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_41

    .line 328
    const-string v0, "eSE"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_41

    const-string v0, "HCE"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_41

    .line 329
    const-string v0, "setAllUserDefaultRoutes() - invaild parameter"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 330
    return-void

    .line 334
    :cond_41
    :try_start_41
    sget-object v0, Lcom/tms/nfc/TmsNfcAdapter;->sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;

    invoke-interface {v0, p1}, Lcom/tms/nfc/ITmsNfcAdapter;->setAllDefaultUserRoutes(Ljava/lang/String;)V
    :try_end_46
    .catch Landroid/os/RemoteException; {:try_start_41 .. :try_end_46} :catch_48

    .line 339
    nop

    .line 340
    return-void

    .line 335
    :catch_48
    move-exception v0

    .line 336
    .local v0, "e":Landroid/os/RemoteException;
    const-string v2, "setAllUserDefaultRoutes failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 337
    invoke-static {v0}, Lcom/tms/nfc/TmsNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 338
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public setConfig(Ljava/lang/String;)I
    .registers 4
    .param p1, "configs"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 475
    :try_start_0
    sget-object v0, Lcom/tms/nfc/TmsNfcAdapter;->sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;

    invoke-interface {v0, p1}, Lcom/tms/nfc/ITmsNfcAdapter;->setConfig(Ljava/lang/String;)I

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 476
    :catch_7
    move-exception v0

    .line 477
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 478
    invoke-static {v0}, Lcom/tms/nfc/TmsNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 479
    const/16 v1, 0xff

    return v1
.end method

.method public setFeatureState(Ljava/lang/String;IZLandroid/os/Bundle;)I
    .registers 6
    .param p1, "featureName"    # Ljava/lang/String;
    .param p2, "state"    # I
    .param p3, "force"    # Z
    .param p4, "extras"    # Landroid/os/Bundle;

    .line 895
    invoke-static {}, Lcom/tms/nfc/TmsNfcAdapter;->checkNfcServiceAlive()V

    .line 897
    :try_start_3
    sget-object v0, Lcom/tms/nfc/TmsNfcAdapter;->sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/tms/nfc/ITmsNfcAdapter;->setFeatureState(Ljava/lang/String;IZLandroid/os/Bundle;)I

    move-result v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_9} :catch_a

    return v0

    .line 898
    :catch_a
    move-exception v0

    .line 899
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 900
    invoke-static {v0}, Lcom/tms/nfc/TmsNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 902
    .end local v0    # "e":Ljava/lang/Exception;
    const/4 v0, -0x1

    return v0
.end method

.method public setForceSAK(ZB)Z
    .registers 4
    .param p1, "isEnable"    # Z
    .param p2, "sak"    # B

    .line 805
    invoke-static {}, Lcom/tms/nfc/TmsNfcAdapter;->checkNfcServiceAlive()V

    .line 807
    :try_start_3
    sget-object v0, Lcom/tms/nfc/TmsNfcAdapter;->sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;

    invoke-interface {v0, p1, p2}, Lcom/tms/nfc/ITmsNfcAdapter;->setForceSAK(ZB)Z

    move-result v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_9} :catch_a

    return v0

    .line 808
    :catch_a
    move-exception v0

    .line 809
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 810
    invoke-static {v0}, Lcom/tms/nfc/TmsNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 812
    .end local v0    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public setHceTypeAConfig(Z[B[B[B)Z
    .registers 6
    .param p1, "enabled"    # Z
    .param p2, "atqa"    # [B
    .param p3, "sak"    # [B
    .param p4, "uid"    # [B

    .line 825
    invoke-static {}, Lcom/tms/nfc/TmsNfcAdapter;->checkNfcServiceAlive()V

    .line 827
    :try_start_3
    sget-object v0, Lcom/tms/nfc/TmsNfcAdapter;->sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/tms/nfc/ITmsNfcAdapter;->setHceTypeAConfig(Z[B[B[B)Z

    move-result v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_9} :catch_a

    return v0

    .line 828
    :catch_a
    move-exception v0

    .line 829
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 830
    invoke-static {v0}, Lcom/tms/nfc/TmsNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 832
    .end local v0    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public setM1RawDataModeTimeInterval(I)Z
    .registers 3
    .param p1, "timeInterval"    # I

    .line 622
    invoke-static {}, Lcom/tms/nfc/TmsNfcAdapter;->checkNfcServiceAlive()V

    .line 624
    :try_start_3
    sget-object v0, Lcom/tms/nfc/TmsNfcAdapter;->sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;

    invoke-interface {v0, p1}, Lcom/tms/nfc/ITmsNfcAdapter;->setM1RawDataModeTimeInterval(I)Z

    move-result v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_9} :catch_a

    return v0

    .line 625
    :catch_a
    move-exception v0

    .line 626
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 627
    invoke-static {v0}, Lcom/tms/nfc/TmsNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 629
    .end local v0    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public setRfListenMask(I)V
    .registers 3
    .param p1, "listenMask"    # I

    .line 372
    invoke-static {}, Lcom/tms/nfc/TmsNfcAdapter;->checkNfcServiceAlive()V

    .line 374
    :try_start_3
    sget-object v0, Lcom/tms/nfc/TmsNfcAdapter;->sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;

    invoke-interface {v0, p1}, Lcom/tms/nfc/ITmsNfcAdapter;->setRfListenMask(I)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_8} :catch_9

    .line 378
    goto :goto_10

    .line 375
    :catch_9
    move-exception v0

    .line 376
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 377
    invoke-static {v0}, Lcom/tms/nfc/TmsNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 379
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_10
    return-void
.end method

.method public setRfPollMask(I)V
    .registers 3
    .param p1, "pollMask"    # I

    .line 408
    invoke-static {}, Lcom/tms/nfc/TmsNfcAdapter;->checkNfcServiceAlive()V

    .line 410
    :try_start_3
    sget-object v0, Lcom/tms/nfc/TmsNfcAdapter;->sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;

    invoke-interface {v0, p1}, Lcom/tms/nfc/ITmsNfcAdapter;->setRfPollMask(I)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_8} :catch_9

    .line 414
    goto :goto_10

    .line 411
    :catch_9
    move-exception v0

    .line 412
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 413
    invoke-static {v0}, Lcom/tms/nfc/TmsNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 415
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_10
    return-void
.end method

.method public setSkipTagSelect(I)V
    .registers 3
    .param p1, "protocol"    # I

    .line 353
    invoke-static {}, Lcom/tms/nfc/TmsNfcAdapter;->checkNfcServiceAlive()V

    .line 355
    :try_start_3
    sget-object v0, Lcom/tms/nfc/TmsNfcAdapter;->sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;

    invoke-interface {v0, p1}, Lcom/tms/nfc/ITmsNfcAdapter;->setSkipTagSelect(I)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_8} :catch_9

    .line 359
    goto :goto_10

    .line 356
    :catch_9
    move-exception v0

    .line 357
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 358
    invoke-static {v0}, Lcom/tms/nfc/TmsNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 360
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_10
    return-void
.end method

.method public setUserDefaultRoutes(Ljava/util/Map;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 251
    .local p1, "routeList":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-static {}, Lcom/tms/nfc/TmsNfcAdapter;->checkNfcServiceAlive()V

    .line 253
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const-string v2, "TmsNfcAdapter"

    if-eqz v1, :cond_101

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 254
    .local v1, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 255
    .local v3, "routeKey":Ljava/lang/String;
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 257
    .local v4, "routeValue":Ljava/lang/String;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "setUserDefaultRoutes() - "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, ": "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 259
    const-string v5, "default_aid_route"

    invoke-virtual {v5, v3}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v5

    const-string v7, " does not exists"

    if-nez v5, :cond_a7

    .line 260
    const-string v5, "default_mifare_route"

    invoke-virtual {v5, v3}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_a7

    .line 261
    const-string v5, "default_iso_dep_route"

    invoke-virtual {v5, v3}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_a7

    .line 262
    const-string v5, "default_felica_route"

    invoke-virtual {v5, v3}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_a7

    .line 263
    const-string v5, "default_ab_tech_route"

    invoke-virtual {v5, v3}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_a7

    .line 264
    const-string v5, "default_sc_route"

    invoke-virtual {v5, v3}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_78

    goto :goto_a7

    .line 266
    :cond_78
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 267
    new-instance v0, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 270
    :cond_a7
    :goto_a7
    const-string v5, "UICC"

    invoke-virtual {v5, v4}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_ff

    .line 271
    const-string v5, "UICC2"

    invoke-virtual {v5, v4}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_ff

    .line 272
    const-string v5, "eSE"

    invoke-virtual {v5, v4}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_ff

    .line 273
    const-string v5, "HCE"

    invoke-virtual {v5, v4}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_ff

    .line 274
    const-string v5, "Default"

    invoke-virtual {v5, v4}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_d0

    goto :goto_ff

    .line 276
    :cond_d0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 277
    new-instance v0, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 279
    .end local v1    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v3    # "routeKey":Ljava/lang/String;
    .end local v4    # "routeValue":Ljava/lang/String;
    :cond_ff
    :goto_ff
    goto/16 :goto_b

    .line 282
    :cond_101
    :try_start_101
    sget-object v0, Lcom/tms/nfc/TmsNfcAdapter;->sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;

    invoke-interface {v0, p1}, Lcom/tms/nfc/ITmsNfcAdapter;->setDefaultUserRoutes(Ljava/util/Map;)V
    :try_end_106
    .catch Landroid/os/RemoteException; {:try_start_101 .. :try_end_106} :catch_108

    .line 287
    nop

    .line 288
    return-void

    .line 283
    :catch_108
    move-exception v0

    .line 284
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "setDefaultUserRoutes failed"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 285
    invoke-static {v0}, Lcom/tms/nfc/TmsNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 286
    new-instance v2, Ljava/io/IOException;

    invoke-direct {v2, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public startSilentFieldDetectMode(I)Z
    .registers 3
    .param p1, "timeout"    # I

    .line 842
    invoke-static {}, Lcom/tms/nfc/TmsNfcAdapter;->checkNfcServiceAlive()V

    .line 844
    :try_start_3
    sget-object v0, Lcom/tms/nfc/TmsNfcAdapter;->sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;

    invoke-interface {v0, p1}, Lcom/tms/nfc/ITmsNfcAdapter;->startSilentFieldDetectMode(I)Z

    move-result v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_9} :catch_a

    return v0

    .line 845
    :catch_a
    move-exception v0

    .line 846
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 847
    invoke-static {v0}, Lcom/tms/nfc/TmsNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 849
    .end local v0    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public stopSilentFieldDetectMode()Z
    .registers 2

    .line 858
    invoke-static {}, Lcom/tms/nfc/TmsNfcAdapter;->checkNfcServiceAlive()V

    .line 860
    :try_start_3
    sget-object v0, Lcom/tms/nfc/TmsNfcAdapter;->sVendorService:Lcom/tms/nfc/ITmsNfcAdapter;

    invoke-interface {v0}, Lcom/tms/nfc/ITmsNfcAdapter;->stopSilentFieldDetectMode()Z

    move-result v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_9} :catch_a

    return v0

    .line 861
    :catch_a
    move-exception v0

    .line 862
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 863
    invoke-static {v0}, Lcom/tms/nfc/TmsNfcAdapter;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 865
    .end local v0    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method public switchMuteRats(Z)Z
    .registers 6
    .param p1, "isEnable"    # Z

    .line 932
    move v0, p1

    .line 933
    .local v0, "state":I
    const-string v1, "muteRats"

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v0, v3, v2}, Lcom/tms/nfc/TmsNfcAdapter;->setFeatureState(Ljava/lang/String;IZLandroid/os/Bundle;)I

    move-result v1

    .line 934
    .local v1, "ret":I
    if-ne v0, v1, :cond_c

    const/4 v3, 0x1

    :cond_c
    return v3
.end method
