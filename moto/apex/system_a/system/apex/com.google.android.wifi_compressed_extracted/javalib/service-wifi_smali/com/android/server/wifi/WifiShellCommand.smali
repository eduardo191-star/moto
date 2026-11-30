.class public Lcom/android/server/wifi/WifiShellCommand;
.super Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;
.source "WifiShellCommand.java"


# static fields
.field private static final NON_PRIVILEGED_COMMANDS:[Ljava/lang/String;

.field private static final OP_MODE_LIST:[I

.field public static SHELL_PACKAGE_NAME:Ljava/lang/String; = "com.android.shell"

.field public static WIFI_SERVICE_PACKAGE_NAME:Ljava/lang/String; = "android"

.field private static final sActiveRequests:Ljava/util/Map;

.field private static final sConnectivityDiagnosticsCallback:Landroid/net/ConnectivityDiagnosticsManager$ConnectivityDiagnosticsCallback;

.field private static sDiscoverySession:Landroid/net/wifi/aware/DiscoverySession;

.field private static final sLocalOnlyDisconnectionStatusListener:Landroid/net/wifi/ILocalOnlyDisconnectionStatusListener$Stub;

.field private static final sNetworkRequestForInternet:Landroid/net/NetworkRequest;

.field private static sPeerHandle:Landroid/net/wifi/aware/PeerHandle;

.field private static final sRestrictedNetworkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

.field private static sWifiAwareSession:Landroid/net/wifi/aware/WifiAwareSession;


# instance fields
.field private final mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

.field private final mAfcManager:Lcom/android/server/wifi/AfcManager;

.field private final mCoexManager:Lcom/android/server/wifi/coex/CoexManager;

.field private final mConnectivityDiagnosticsManager:Landroid/net/ConnectivityDiagnosticsManager;

.field private final mConnectivityManager:Landroid/net/ConnectivityManager;

.field private final mContext:Landroid/net/wifi/WifiContext;

.field private final mDeviceConfig:Lcom/android/server/wifi/DeviceConfigFacade;

.field private final mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

.field private final mInterfaceConflictManager:Lcom/android/server/wifi/InterfaceConflictManager;

.field private final mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

.field private mSapState:I

.field private final mScanRequestProxy:Lcom/android/server/wifi/ScanRequestProxy;

.field private final mSelfRecovery:Lcom/android/server/wifi/SelfRecovery;

.field private final mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

.field private final mWifiApConfigStore:Lcom/android/server/wifi/WifiApConfigStore;

.field private final mWifiAwareManager:Landroid/net/wifi/aware/WifiAwareManager;

.field private final mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

.field private final mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

.field private final mWifiCountryCode:Lcom/android/server/wifi/WifiCountryCode;

.field private final mWifiDiagnostics:Lcom/android/server/wifi/WifiDiagnostics;

.field private final mWifiDialogManager:Lcom/android/server/wifi/WifiDialogManager;

.field private final mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

.field private final mWifiInjector:Lcom/android/server/wifi/WifiInjector;

.field private final mWifiLastResortWatchdog:Lcom/android/server/wifi/WifiLastResortWatchdog;

.field private final mWifiLockManager:Lcom/android/server/wifi/WifiLockManager;

.field private final mWifiNative:Lcom/android/server/wifi/WifiNative;

.field private final mWifiNetworkFactory:Lcom/android/server/wifi/WifiNetworkFactory;

.field private final mWifiNetworkSuggestionsManager:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

.field private final mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

.field private final mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;


# direct methods
.method public static synthetic $r8$lambda$3154V-OKEmVgUyJ_hAThmLLgTRs(Lcom/android/server/wifi/WifiShellCommand;Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiShellCommand;->lambda$onCommand$13(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V

    return-void
.end method

.method public static synthetic $r8$lambda$3K5smdDYMKHX4ZyE7kUrDSgxSWk(Landroid/net/wifi/SecurityParams;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/wifi/WifiShellCommand;->lambda$printWifiNetworkSuggestions$31(Landroid/net/wifi/SecurityParams;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$5-aItaFkSWngHHlQbuu8SkDIXL0(Landroid/net/wifi/ScanResult;)I
    .registers 1

    .line 3844
    iget p0, p0, Landroid/net/wifi/ScanResult;->level:I

    return p0
.end method

.method public static synthetic $r8$lambda$54Q5McLEMO3PqfzB-QmAEL87ZAU(Lcom/android/server/wifi/WifiShellCommand;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiShellCommand;->lambda$onCommand$2(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$5UvUUg-tHW1hmgMCvYAUr_SlNaM(Ljava/lang/String;Landroid/net/wifi/WifiNetworkSuggestion;)Z
    .registers 2

    .line 1389
    invoke-virtual {p1}, Landroid/net/wifi/WifiNetworkSuggestion;->getSsid()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$5ZMXyqLrMeiUEUaIzpub5cODCrI(Lcom/android/server/wifi/WifiShellCommand;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiShellCommand;->lambda$onCommand$6(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$7F7IBInlmZRpfQ0C3n6vS7ZnLXc(Lcom/android/server/wifi/WifiShellCommand;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiShellCommand;->lambda$onCommand$8()V

    return-void
.end method

.method public static synthetic $r8$lambda$8cW6G4h1jNdKd8quVEbJUALWd50()V
    .registers 1

    .line 2875
    sget-object v0, Lcom/android/server/wifi/WifiShellCommand;->sWifiAwareSession:Landroid/net/wifi/aware/WifiAwareSession;

    invoke-virtual {v0}, Landroid/net/wifi/aware/WifiAwareSession;->close()V

    const/4 v0, 0x0

    .line 2876
    sput-object v0, Lcom/android/server/wifi/WifiShellCommand;->sWifiAwareSession:Landroid/net/wifi/aware/WifiAwareSession;

    .line 2877
    sput-object v0, Lcom/android/server/wifi/WifiShellCommand;->sPeerHandle:Landroid/net/wifi/aware/PeerHandle;

    .line 2878
    sput-object v0, Lcom/android/server/wifi/WifiShellCommand;->sDiscoverySession:Landroid/net/wifi/aware/DiscoverySession;

    return-void
.end method

.method public static synthetic $r8$lambda$B5yAtDUUvgkaCZZyQKmTt99urwk(Ljava/lang/String;)V
    .registers 4

    .line 2809
    sget-object v0, Lcom/android/server/wifi/WifiShellCommand;->sDiscoverySession:Landroid/net/wifi/aware/DiscoverySession;

    sget-object v1, Lcom/android/server/wifi/WifiShellCommand;->sPeerHandle:Landroid/net/wifi/aware/PeerHandle;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 2810
    invoke-virtual {p0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    const/4 v2, 0x1

    .line 2809
    invoke-virtual {v0, v1, v2, p0}, Landroid/net/wifi/aware/DiscoverySession;->sendMessage(Landroid/net/wifi/aware/PeerHandle;I[B)V

    return-void
.end method

.method public static synthetic $r8$lambda$DxFIsK0ur7jng4SvuzQ4yY6fOgo(Lcom/android/server/wifi/WifiShellCommand;Ljava/util/concurrent/ArrayBlockingQueue;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiShellCommand;->lambda$sendLinkProbe$30(Ljava/util/concurrent/ArrayBlockingQueue;)V

    return-void
.end method

.method public static synthetic $r8$lambda$E33pECxMTb4qTx4UmbwpemMCGpc(Lcom/android/server/wifi/WifiShellCommand;Ljava/lang/String;Ljava/util/Map;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiShellCommand;->lambda$onCommand$18(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public static synthetic $r8$lambda$F51o357_1D9ikjq0XZvfRWY62Hk(Lcom/android/server/wifi/WifiShellCommand;ZLjava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiShellCommand;->lambda$onCommand$0(ZLjava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$HuWhp3sCqBSDhvPIX-zXDtXjlxA(Lcom/android/server/wifi/WifiShellCommand;Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;Ljava/util/concurrent/ArrayBlockingQueue;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiShellCommand;->lambda$onCommand$17(Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;Ljava/util/concurrent/ArrayBlockingQueue;)V

    return-void
.end method

.method public static synthetic $r8$lambda$KmsHJm2gb4keqoWQONHv8xpMvSU(Lcom/android/server/wifi/WifiShellCommand;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiShellCommand;->lambda$onCommand$9()V

    return-void
.end method

.method public static synthetic $r8$lambda$Ob8nPTNMIs5BhNtW3xhr28dwnfo(Lcom/android/server/wifi/WifiShellCommand;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiShellCommand;->lambda$onCommand$1(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$PFEaB2ADM7xJeMwkyDBAmgsROSo(Lcom/android/server/wifi/WifiShellCommand;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiShellCommand;->lambda$onCommand$25(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$QU3CGGqup5IGhVDNkUmvUecGqnQ(Lcom/android/server/wifi/WifiShellCommand;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiShellCommand;->lambda$onCommand$11()V

    return-void
.end method

.method public static synthetic $r8$lambda$QeuCYLl58uz6QtAvMPlr9XeH8Ko(Ljava/lang/String;Landroid/net/wifi/ScanResult;)Z
    .registers 2

    .line 3843
    iget-object p1, p1, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$QzWidM8RwslVcP-jkNYh7iDXCGM(Lcom/android/server/wifi/WifiShellCommand;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiShellCommand;->lambda$onCommand$19()V

    return-void
.end method

.method public static synthetic $r8$lambda$SHGM7OKdrwLF0VonrRG8ZKIlxsc(Lcom/android/server/wifi/WifiShellCommand;Landroid/net/NetworkRequest;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiShellCommand;->lambda$onCommand$7(Landroid/net/NetworkRequest;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Tkz7dEddWcN1kcsSvBd9jmrIkPc(Lcom/android/server/wifi/WifiShellCommand;Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/io/PrintWriter;)Ljava/lang/Boolean;
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p6}, Lcom/android/server/wifi/WifiShellCommand;->lambda$onCommand$21(Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/io/PrintWriter;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$TunusPZyKaD2bU7xAdjDoalY2aI(Landroid/net/wifi/SecurityParams;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/wifi/WifiShellCommand;->lambda$printWifiNetworkSuggestions$32(Landroid/net/wifi/SecurityParams;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$WD9ZKPWS_eU88IPbJKgxn8sfQNU(Landroid/net/wifi/SecurityParams;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/wifi/WifiShellCommand;->lambda$onCommand$3(Landroid/net/wifi/SecurityParams;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Wdx1rqV7LYorZaG3MuUC4MUg4z0(Lcom/android/server/wifi/WifiShellCommand;Landroid/location/Location;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiShellCommand;->lambda$onCommand$16(Landroid/location/Location;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Z8KMD9_FrRAUHgjoAhD-aPtpl6s(Lcom/android/server/wifi/WifiShellCommand;Ljava/lang/String;ZZLjava/lang/String;ZLjava/lang/String;Ljava/io/PrintWriter;)Ljava/lang/Boolean;
    .registers 8

    .line 0
    invoke-direct/range {p0 .. p7}, Lcom/android/server/wifi/WifiShellCommand;->lambda$onCommand$20(Ljava/lang/String;ZZLjava/lang/String;ZLjava/lang/String;Ljava/io/PrintWriter;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$b-OtHxs6pA5LRTzqAm0EZIuGZqw(Lcom/android/server/wifi/WifiShellCommand;Landroid/util/Pair;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiShellCommand;->lambda$onCommand$14(Landroid/util/Pair;)V

    return-void
.end method

.method public static synthetic $r8$lambda$cXswufGzGZFlICSws2eqzVJze9A(Lcom/android/server/wifi/WifiShellCommand;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiShellCommand;->lambda$onCommand$10()V

    return-void
.end method

.method public static synthetic $r8$lambda$clt1y1nH3YlNCPCxsrHATyZ_wZc(Ljava/lang/String;)V
    .registers 5

    .line 2831
    sget-object v0, Lcom/android/server/wifi/WifiShellCommand;->sDiscoverySession:Landroid/net/wifi/aware/DiscoverySession;

    sget-object v1, Lcom/android/server/wifi/WifiShellCommand;->sPeerHandle:Landroid/net/wifi/aware/PeerHandle;

    const-string v2, "test"

    const/16 v3, 0x10

    invoke-virtual {v0, v1, v2, v3, p0}, Landroid/net/wifi/aware/DiscoverySession;->initiatePairingRequest(Landroid/net/wifi/aware/PeerHandle;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$i-cL6d5JqJvR-BU1DzYi5zKNyVE()V
    .registers 1

    .line 2819
    sget-object v0, Lcom/android/server/wifi/WifiShellCommand;->sDiscoverySession:Landroid/net/wifi/aware/DiscoverySession;

    invoke-virtual {v0}, Landroid/net/wifi/aware/DiscoverySession;->close()V

    const/4 v0, 0x0

    .line 2820
    sput-object v0, Lcom/android/server/wifi/WifiShellCommand;->sDiscoverySession:Landroid/net/wifi/aware/DiscoverySession;

    return-void
.end method

.method public static synthetic $r8$lambda$sS4dx3YDD-iPmuJcnnDoIudHriw(Lcom/android/server/wifi/WifiShellCommand;Landroid/util/Pair;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiShellCommand;->lambda$onCommand$15(Landroid/util/Pair;)V

    return-void
.end method

.method public static synthetic $r8$lambda$tkxE62bBPhDNqQGQvYLw32PppOY(Lcom/android/server/wifi/WifiShellCommand;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiShellCommand;->lambda$onCommand$12()V

    return-void
.end method

.method public static synthetic $r8$lambda$usHXRm8k2tc-hipuxP59gAOAeL8(Ljava/io/PrintWriter;Ljava/lang/String;)V
    .registers 4

    .line 3417
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Country code changed to "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3418
    invoke-virtual {p0}, Ljava/io/PrintWriter;->flush()V

    return-void
.end method

.method public static synthetic $r8$lambda$yCCTlM1peQAfsmQRy6nDfI1OPLo(Lcom/android/server/wifi/WifiShellCommand;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiShellCommand;->lambda$onCommand$5()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmSapState(Lcom/android/server/wifi/WifiShellCommand;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/WifiShellCommand;->mSapState:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiService(Lcom/android/server/wifi/WifiShellCommand;)Lcom/android/server/wifi/WifiServiceImpl;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiThreadRunner(Lcom/android/server/wifi/WifiShellCommand;)Lcom/android/server/wifi/WifiThreadRunner;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmSapState(Lcom/android/server/wifi/WifiShellCommand;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/WifiShellCommand;->mSapState:I

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetsDiscoverySession()Landroid/net/wifi/aware/DiscoverySession;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/wifi/WifiShellCommand;->sDiscoverySession:Landroid/net/wifi/aware/DiscoverySession;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsPeerHandle()Landroid/net/wifi/aware/PeerHandle;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/wifi/WifiShellCommand;->sPeerHandle:Landroid/net/wifi/aware/PeerHandle;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputsDiscoverySession(Landroid/net/wifi/aware/DiscoverySession;)V
    .registers 1

    .line 0
    sput-object p0, Lcom/android/server/wifi/WifiShellCommand;->sDiscoverySession:Landroid/net/wifi/aware/DiscoverySession;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsPeerHandle(Landroid/net/wifi/aware/PeerHandle;)V
    .registers 1

    .line 0
    sput-object p0, Lcom/android/server/wifi/WifiShellCommand;->sPeerHandle:Landroid/net/wifi/aware/PeerHandle;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsWifiAwareSession(Landroid/net/wifi/aware/WifiAwareSession;)V
    .registers 1

    .line 0
    sput-object p0, Lcom/android/server/wifi/WifiShellCommand;->sWifiAwareSession:Landroid/net/wifi/aware/WifiAwareSession;

    return-void
.end method

.method static constructor <clinit>()V
    .registers 40

    .line 196
    const-string v38, "get-carrier-network-offload"

    const-string v39, "list-interface-names"

    const-string v1, "add-suggestion"

    const-string v2, "forget-network"

    const-string v3, "connect-network"

    const-string v4, "add-network"

    const-string v5, "get-country-code"

    const-string v6, "help"

    const-string v7, "-h"

    const-string v8, "is-verbose-logging"

    const-string v9, "list-scan-results"

    const-string v10, "list-networks"

    const-string v11, "list-suggestions"

    const-string v12, "remove-suggestion"

    const-string v13, "remove-all-suggestions"

    const-string v14, "reset-connected-score"

    const-string v15, "set-connected-score"

    const-string v16, "set-scan-always-available"

    const-string v17, "set-verbose-logging"

    const-string v18, "set-wifi-enabled"

    const-string v19, "set-passpoint-enabled"

    const-string v20, "set-multi-internet-state"

    const-string v21, "start-scan"

    const-string v22, "status"

    const-string v23, "query-interface"

    const-string v24, "interface-priority-interactive-mode"

    const-string v25, "set-one-shot-screen-on-delay-ms"

    const-string v26, "set-network-selection-config"

    const-string v27, "set-ipreach-disconnect"

    const-string v28, "get-ipreach-disconnect"

    const-string v29, "take-bugreport"

    const-string v30, "get-allowed-channel"

    const-string v31, "set-mock-wifimodem-service"

    const-string v32, "get-mock-wifimodem-service"

    const-string v33, "set-mock-wifimodem-methods"

    const-string v34, "force-overlay-config-value"

    const-string v35, "get-softap-supported-features"

    const-string v36, "get-wifi-supported-features"

    const-string v37, "get-overlay-config-values"

    filled-new-array/range {v1 .. v39}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/WifiShellCommand;->NON_PRIVILEGED_COMMANDS:[Ljava/lang/String;

    .line 239
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/android/server/wifi/WifiShellCommand;->sActiveRequests:Ljava/util/Map;

    .line 241
    new-instance v0, Landroid/net/ConnectivityManager$NetworkCallback;

    invoke-direct {v0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    sput-object v0, Lcom/android/server/wifi/WifiShellCommand;->sRestrictedNetworkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    .line 243
    new-instance v0, Landroid/net/NetworkRequest$Builder;

    invoke-direct {v0}, Landroid/net/NetworkRequest$Builder;-><init>()V

    .line 244
    invoke-virtual {v0}, Landroid/net/NetworkRequest$Builder;->clearCapabilities()Landroid/net/NetworkRequest$Builder;

    move-result-object v0

    const/16 v1, 0xf

    .line 245
    invoke-virtual {v0, v1}, Landroid/net/NetworkRequest$Builder;->addCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v0

    const/16 v1, 0xc

    .line 246
    invoke-virtual {v0, v1}, Landroid/net/NetworkRequest$Builder;->addCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v0

    const/4 v1, 0x1

    .line 247
    invoke-virtual {v0, v1}, Landroid/net/NetworkRequest$Builder;->addTransportType(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v0

    .line 248
    invoke-virtual {v0}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/WifiShellCommand;->sNetworkRequestForInternet:Landroid/net/NetworkRequest;

    .line 251
    new-instance v0, Lcom/android/server/wifi/WifiShellCommand$1;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiShellCommand$1;-><init>()V

    sput-object v0, Lcom/android/server/wifi/WifiShellCommand;->sLocalOnlyDisconnectionStatusListener:Landroid/net/wifi/ILocalOnlyDisconnectionStatusListener$Stub;

    .line 264
    new-instance v0, Lcom/android/server/wifi/WifiShellCommand$2;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiShellCommand$2;-><init>()V

    sput-object v0, Lcom/android/server/wifi/WifiShellCommand;->sConnectivityDiagnosticsCallback:Landroid/net/ConnectivityDiagnosticsManager$ConnectivityDiagnosticsCallback;

    const/4 v0, 0x6

    .line 315
    new-array v0, v0, [I

    fill-array-data v0, :array_9a

    sput-object v0, Lcom/android/server/wifi/WifiShellCommand;->OP_MODE_LIST:[I

    return-void

    nop

    :array_9a
    .array-data 4
        0x1
        0x2
        0x4
        0x8
        0x10
        0x20
    .end array-data
.end method

.method constructor <init>(Lcom/android/server/wifi/WifiInjector;Lcom/android/server/wifi/WifiServiceImpl;Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiGlobals;Lcom/android/server/wifi/WifiThreadRunner;)V
    .registers 7

    .line 551
    invoke-direct {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;-><init>()V

    const/4 v0, 0x4

    .line 304
    iput v0, p0, Lcom/android/server/wifi/WifiShellCommand;->mSapState:I

    .line 552
    iput-object p1, p0, Lcom/android/server/wifi/WifiShellCommand;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 553
    iput-object p4, p0, Lcom/android/server/wifi/WifiShellCommand;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 554
    iput-object p5, p0, Lcom/android/server/wifi/WifiShellCommand;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    .line 555
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getActiveModeWarden()Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object p4

    iput-object p4, p0, Lcom/android/server/wifi/WifiShellCommand;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    .line 556
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiLockManager()Lcom/android/server/wifi/WifiLockManager;

    move-result-object p4

    iput-object p4, p0, Lcom/android/server/wifi/WifiShellCommand;->mWifiLockManager:Lcom/android/server/wifi/WifiLockManager;

    .line 557
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiNetworkSuggestionsManager()Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    move-result-object p4

    iput-object p4, p0, Lcom/android/server/wifi/WifiShellCommand;->mWifiNetworkSuggestionsManager:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    .line 558
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiConfigManager()Lcom/android/server/wifi/WifiConfigManager;

    move-result-object p4

    iput-object p4, p0, Lcom/android/server/wifi/WifiShellCommand;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 559
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiNative()Lcom/android/server/wifi/WifiNative;

    move-result-object p4

    iput-object p4, p0, Lcom/android/server/wifi/WifiShellCommand;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 560
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getCoexManager()Lcom/android/server/wifi/coex/CoexManager;

    move-result-object p4

    iput-object p4, p0, Lcom/android/server/wifi/WifiShellCommand;->mCoexManager:Lcom/android/server/wifi/coex/CoexManager;

    .line 561
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiCountryCode()Lcom/android/server/wifi/WifiCountryCode;

    move-result-object p4

    iput-object p4, p0, Lcom/android/server/wifi/WifiShellCommand;->mWifiCountryCode:Lcom/android/server/wifi/WifiCountryCode;

    .line 562
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiLastResortWatchdog()Lcom/android/server/wifi/WifiLastResortWatchdog;

    move-result-object p4

    iput-object p4, p0, Lcom/android/server/wifi/WifiShellCommand;->mWifiLastResortWatchdog:Lcom/android/server/wifi/WifiLastResortWatchdog;

    .line 563
    iput-object p2, p0, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    .line 564
    iput-object p3, p0, Lcom/android/server/wifi/WifiShellCommand;->mContext:Landroid/net/wifi/WifiContext;

    .line 565
    const-class p2, Landroid/net/ConnectivityManager;

    invoke-virtual {p3, p2}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/ConnectivityManager;

    iput-object p2, p0, Lcom/android/server/wifi/WifiShellCommand;->mConnectivityManager:Landroid/net/ConnectivityManager;

    .line 566
    const-class p2, Landroid/net/ConnectivityDiagnosticsManager;

    invoke-virtual {p3, p2}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/ConnectivityDiagnosticsManager;

    iput-object p2, p0, Lcom/android/server/wifi/WifiShellCommand;->mConnectivityDiagnosticsManager:Landroid/net/ConnectivityDiagnosticsManager;

    .line 568
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiCarrierInfoManager()Lcom/android/server/wifi/WifiCarrierInfoManager;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/wifi/WifiShellCommand;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 569
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiNetworkFactory()Lcom/android/server/wifi/WifiNetworkFactory;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/wifi/WifiShellCommand;->mWifiNetworkFactory:Lcom/android/server/wifi/WifiNetworkFactory;

    .line 570
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getSelfRecovery()Lcom/android/server/wifi/SelfRecovery;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/wifi/WifiShellCommand;->mSelfRecovery:Lcom/android/server/wifi/SelfRecovery;

    .line 571
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiApConfigStore()Lcom/android/server/wifi/WifiApConfigStore;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/wifi/WifiShellCommand;->mWifiApConfigStore:Lcom/android/server/wifi/WifiApConfigStore;

    .line 572
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getScanRequestProxy()Lcom/android/server/wifi/ScanRequestProxy;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/wifi/WifiShellCommand;->mScanRequestProxy:Lcom/android/server/wifi/ScanRequestProxy;

    .line 573
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiDialogManager()Lcom/android/server/wifi/WifiDialogManager;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/wifi/WifiShellCommand;->mWifiDialogManager:Lcom/android/server/wifi/WifiDialogManager;

    .line 574
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getHalDeviceManager()Lcom/android/server/wifi/HalDeviceManager;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/wifi/WifiShellCommand;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    .line 575
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getInterfaceConflictManager()Lcom/android/server/wifi/InterfaceConflictManager;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/wifi/WifiShellCommand;->mInterfaceConflictManager:Lcom/android/server/wifi/InterfaceConflictManager;

    .line 576
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getSsidTranslator()Lcom/android/server/wifi/SsidTranslator;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/wifi/WifiShellCommand;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    .line 577
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiDiagnostics()Lcom/android/server/wifi/WifiDiagnostics;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/wifi/WifiShellCommand;->mWifiDiagnostics:Lcom/android/server/wifi/WifiDiagnostics;

    .line 578
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getDeviceConfigFacade()Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/wifi/WifiShellCommand;->mDeviceConfig:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 579
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getAfcManager()Lcom/android/server/wifi/AfcManager;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/wifi/WifiShellCommand;->mAfcManager:Lcom/android/server/wifi/AfcManager;

    .line 580
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getNl80211Native()Lcom/android/server/wifi/nl80211/Nl80211Native;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    .line 581
    const-class p1, Landroid/net/wifi/aware/WifiAwareManager;

    invoke-virtual {p3, p1}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/aware/WifiAwareManager;

    iput-object p1, p0, Lcom/android/server/wifi/WifiShellCommand;->mWifiAwareManager:Landroid/net/wifi/aware/WifiAwareManager;

    return-void
.end method

.method private buildCoexCellChannels()Ljava/util/List;
    .registers 11

    .line 3867
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3868
    :goto_5
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getRemainingArgsCount()I

    move-result v1

    if-lez v1, :cond_a2

    .line 3870
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    .line 3871
    const-string v2, "lte"

    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1b

    const/16 v1, 0xd

    :goto_19
    move v3, v1

    goto :goto_26

    .line 3873
    :cond_1b
    const-string v2, "nr"

    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_9c

    const/16 v1, 0x14

    goto :goto_19

    .line 3878
    :goto_26
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    const/4 v1, 0x1

    if-lt v4, v1, :cond_94

    const/16 v1, 0x105

    if-gt v4, v1, :cond_94

    .line 3883
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 3884
    const-string v1, " but should be >= 0 or UNKNOWN: -1"

    const/4 v2, -0x1

    if-gez v5, :cond_4c

    if-ne v5, v2, :cond_45

    goto :goto_4c

    .line 3885
    :cond_45
    const-string p0, "Downlink frequency is "

    invoke-static {p0, v5, v1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline2;->m(Ljava/lang/String;ILjava/lang/Object;)V

    :goto_4a
    const/4 p0, 0x0

    return-object p0

    .line 3889
    :cond_4c
    :goto_4c
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    .line 3890
    const-string v7, " but should be > 0 or UNKNOWN: 0"

    if-gtz v6, :cond_61

    if-nez v6, :cond_5b

    goto :goto_61

    .line 3892
    :cond_5b
    const-string p0, "Downlink bandwidth is "

    invoke-static {p0, v6, v7}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline2;->m(Ljava/lang/String;ILjava/lang/Object;)V

    goto :goto_4a

    .line 3896
    :cond_61
    :goto_61
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    if-gez v8, :cond_74

    if-ne v8, v2, :cond_6e

    goto :goto_74

    .line 3898
    :cond_6e
    const-string p0, "Uplink frequency is "

    invoke-static {p0, v8, v1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline2;->m(Ljava/lang/String;ILjava/lang/Object;)V

    goto :goto_4a

    .line 3902
    :cond_74
    :goto_74
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    if-gtz v1, :cond_87

    if-nez v1, :cond_81

    goto :goto_87

    .line 3905
    :cond_81
    const-string p0, "Uplink bandwidth is "

    invoke-static {p0, v1, v7}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline2;->m(Ljava/lang/String;ILjava/lang/Object;)V

    goto :goto_4a

    .line 3909
    :cond_87
    :goto_87
    new-instance v2, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;

    const/4 v9, -0x1

    move v7, v8

    move v8, v1

    invoke-direct/range {v2 .. v9}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;-><init>(IIIIIII)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_5

    .line 3880
    :cond_94
    const-string p0, "Band is "

    const-string v0, " but should be a value from 1 to 261"

    invoke-static {p0, v4, v0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline2;->m(Ljava/lang/String;ILjava/lang/Object;)V

    goto :goto_4a

    .line 3876
    :cond_9c
    const-string p0, "Unknown rat type "

    invoke-static {p0, v1}, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_4a

    :cond_a2
    return-object v0
.end method

.method private buildDialogList()Ljava/util/List;
    .registers 5

    .line 3917
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3918
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->peekNextArg()Ljava/lang/String;

    move-result-object v1

    :goto_9
    if-eqz v1, :cond_28

    .line 3919
    const-string v2, "-"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_28

    .line 3920
    new-instance v1, Landroid/util/Pair;

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3921
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->peekNextArg()Ljava/lang/String;

    move-result-object v1

    goto :goto_9

    :cond_28
    return-object v0
.end method

.method private buildNetworkRequest(Ljava/io/PrintWriter;)Landroid/util/Pair;
    .registers 13

    .line 3772
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v0

    .line 3773
    const-string v1, "-g"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 3774
    const-string v2, "-s"

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 3775
    const-string v2, "NoSsid"

    goto :goto_19

    :cond_15
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    :goto_19
    const/4 v3, 0x0

    if-eqz v0, :cond_1e

    move-object v4, v3

    goto :goto_22

    .line 3776
    :cond_1e
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v4

    .line 3777
    :goto_22
    new-instance v5, Landroid/net/wifi/WifiNetworkSpecifier$Builder;

    invoke-direct {v5}, Landroid/net/wifi/WifiNetworkSpecifier$Builder;-><init>()V

    if-eqz v1, :cond_33

    .line 3780
    new-instance v1, Landroid/os/PatternMatcher;

    const/4 v6, 0x3

    invoke-direct {v1, v2, v6}, Landroid/os/PatternMatcher;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v5, v1}, Landroid/net/wifi/WifiNetworkSpecifier$Builder;->setSsidPattern(Landroid/os/PatternMatcher;)Landroid/net/wifi/WifiNetworkSpecifier$Builder;

    goto :goto_3a

    :cond_33
    if-eqz v2, :cond_3a

    if-nez v0, :cond_3a

    .line 3783
    invoke-virtual {v5, v2}, Landroid/net/wifi/WifiNetworkSpecifier$Builder;->setSsid(Ljava/lang/String;)Landroid/net/wifi/WifiNetworkSpecifier$Builder;

    :cond_3a
    :goto_3a
    const/4 v1, 0x1

    if-eqz v4, :cond_8d

    .line 3786
    const-string v6, "wpa3"

    invoke-static {v4, v6}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_4d

    .line 3787
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Landroid/net/wifi/WifiNetworkSpecifier$Builder;->setWpa3Passphrase(Ljava/lang/String;)Landroid/net/wifi/WifiNetworkSpecifier$Builder;

    goto :goto_8d

    .line 3788
    :cond_4d
    const-string v6, "wpa3_transition"

    invoke-static {v4, v6}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_5d

    .line 3789
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Landroid/net/wifi/WifiNetworkSpecifier$Builder;->setWpa3Passphrase(Ljava/lang/String;)Landroid/net/wifi/WifiNetworkSpecifier$Builder;

    goto :goto_8d

    .line 3790
    :cond_5d
    const-string v6, "wpa2"

    invoke-static {v4, v6}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_6d

    .line 3791
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Landroid/net/wifi/WifiNetworkSpecifier$Builder;->setWpa2Passphrase(Ljava/lang/String;)Landroid/net/wifi/WifiNetworkSpecifier$Builder;

    goto :goto_8d

    .line 3792
    :cond_6d
    const-string v6, "owe"

    invoke-static {v4, v6}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_79

    .line 3793
    invoke-virtual {v5, v1}, Landroid/net/wifi/WifiNetworkSpecifier$Builder;->setIsEnhancedOpen(Z)Landroid/net/wifi/WifiNetworkSpecifier$Builder;

    goto :goto_8d

    .line 3794
    :cond_79
    const-string v6, "open"

    invoke-static {v4, v6}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_82

    goto :goto_8d

    .line 3797
    :cond_82
    const-string p0, "Unknown network type "

    invoke-virtual {p0, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :goto_8b
    const/4 p0, 0x0

    return-object p0

    .line 3801
    :cond_8d
    :goto_8d
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x0

    move-object v9, v2

    move-object v8, v3

    move v7, v6

    :goto_95
    if-eqz v4, :cond_13f

    .line 3806
    const-string v10, "-b"

    invoke-virtual {v4, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_a5

    .line 3807
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v8

    goto/16 :goto_139

    .line 3808
    :cond_a5
    const-string v10, "-n"

    invoke-virtual {v4, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_b0

    move v6, v1

    goto/16 :goto_139

    .line 3810
    :cond_b0
    const-string v10, "-d"

    invoke-virtual {v4, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_115

    .line 3811
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v4

    .line 3812
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "_"

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "g"

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 3813
    const-string v10, "2"

    invoke-virtual {v4, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_e1

    .line 3814
    invoke-virtual {v5, v1}, Landroid/net/wifi/WifiNetworkSpecifier$Builder;->setBand(I)Landroid/net/wifi/WifiNetworkSpecifier$Builder;

    goto :goto_139

    .line 3815
    :cond_e1
    const-string v10, "5"

    invoke-virtual {v4, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_ee

    const/4 v4, 0x2

    .line 3816
    invoke-virtual {v5, v4}, Landroid/net/wifi/WifiNetworkSpecifier$Builder;->setBand(I)Landroid/net/wifi/WifiNetworkSpecifier$Builder;

    goto :goto_139

    .line 3817
    :cond_ee
    const-string v10, "6"

    invoke-virtual {v4, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_fc

    const/16 v4, 0x8

    .line 3818
    invoke-virtual {v5, v4}, Landroid/net/wifi/WifiNetworkSpecifier$Builder;->setBand(I)Landroid/net/wifi/WifiNetworkSpecifier$Builder;

    goto :goto_139

    .line 3819
    :cond_fc
    const-string v10, "60"

    invoke-virtual {v4, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_10a

    const/16 v4, 0x10

    .line 3820
    invoke-virtual {v5, v4}, Landroid/net/wifi/WifiNetworkSpecifier$Builder;->setBand(I)Landroid/net/wifi/WifiNetworkSpecifier$Builder;

    goto :goto_139

    .line 3822
    :cond_10a
    const-string p0, "Unknown band "

    invoke-virtual {p0, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto/16 :goto_8b

    .line 3824
    :cond_115
    const-string v10, "-i"

    invoke-virtual {v4, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_130

    .line 3825
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "_internet"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    move v7, v1

    goto :goto_139

    .line 3828
    :cond_130
    const-string v10, "Ignoring unknown option "

    invoke-virtual {v10, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3830
    :goto_139
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v4

    goto/16 :goto_95

    :cond_13f
    if-eqz v8, :cond_14b

    if-nez v6, :cond_144

    goto :goto_14b

    .line 3833
    :cond_144
    const-string p0, "Invalid option combination: Should not use both -b and -n at the same time."

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto/16 :goto_8b

    :cond_14b
    :goto_14b
    if-nez v8, :cond_181

    if-nez v6, :cond_181

    if-nez v0, :cond_181

    .line 3840
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand;->mScanRequestProxy:Lcom/android/server/wifi/ScanRequestProxy;

    .line 3841
    invoke-virtual {p0}, Lcom/android/server/wifi/ScanRequestProxy;->getScanResults()Ljava/util/List;

    move-result-object p0

    .line 3842
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda32;

    invoke-direct {v0, v2}, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda32;-><init>(Ljava/lang/String;)V

    .line 3843
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda33;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda33;-><init>()V

    .line 3844
    invoke-static {v0}, Ljava/util/Comparator;->comparingInt(Ljava/util/function/ToIntFunction;)Ljava/util/Comparator;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->max(Ljava/util/Comparator;)Ljava/util/Optional;

    move-result-object p0

    .line 3845
    invoke-virtual {p0, v3}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/ScanResult;

    if-eqz p0, :cond_17c

    .line 3847
    iget-object v8, p0, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    goto :goto_181

    .line 3849
    :cond_17c
    const-string p0, "No matching bssid found, request will need UI approval"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :cond_181
    :goto_181
    if-eqz v8, :cond_18c

    if-nez v6, :cond_18c

    .line 3852
    invoke-static {v8}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object p0

    invoke-virtual {v5, p0}, Landroid/net/wifi/WifiNetworkSpecifier$Builder;->setBssid(Landroid/net/MacAddress;)Landroid/net/wifi/WifiNetworkSpecifier$Builder;

    .line 3853
    :cond_18c
    new-instance p0, Landroid/net/NetworkRequest$Builder;

    invoke-direct {p0}, Landroid/net/NetworkRequest$Builder;-><init>()V

    .line 3854
    invoke-virtual {p0, v1}, Landroid/net/NetworkRequest$Builder;->addTransportType(I)Landroid/net/NetworkRequest$Builder;

    move-result-object p0

    const/16 p1, 0xc

    if-eqz v7, :cond_19d

    .line 3856
    invoke-virtual {p0, p1}, Landroid/net/NetworkRequest$Builder;->addCapability(I)Landroid/net/NetworkRequest$Builder;

    goto :goto_1a0

    .line 3858
    :cond_19d
    invoke-virtual {p0, p1}, Landroid/net/NetworkRequest$Builder;->removeCapability(I)Landroid/net/NetworkRequest$Builder;

    .line 3860
    :goto_1a0
    new-instance p1, Landroid/util/Pair;

    .line 3861
    invoke-virtual {v5}, Landroid/net/wifi/WifiNetworkSpecifier$Builder;->build()Landroid/net/wifi/WifiNetworkSpecifier;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/net/NetworkRequest$Builder;->setNetworkSpecifier(Landroid/net/NetworkSpecifier;)Landroid/net/NetworkRequest$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object p0

    invoke-direct {p1, v9, p0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1
.end method

.method private buildSoftApConfiguration(Ljava/io/PrintWriter;)Landroid/net/wifi/SoftApConfiguration;
    .registers 14

    .line 3568
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 3569
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    .line 3570
    new-instance v2, Landroid/net/wifi/SoftApConfiguration$Builder;

    invoke-direct {v2}, Landroid/net/wifi/SoftApConfiguration$Builder;-><init>()V

    .line 3571
    invoke-virtual {v2, v0}, Landroid/net/wifi/SoftApConfiguration$Builder;->setSsid(Ljava/lang/String;)Landroid/net/wifi/SoftApConfiguration$Builder;

    .line 3572
    const-string v3, "wpa2"

    invoke-static {v1, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x4

    const/4 v8, 0x2

    const/4 v9, 0x1

    if-eqz v3, :cond_26

    .line 3573
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1, v9}, Landroid/net/wifi/SoftApConfiguration$Builder;->setPassphrase(Ljava/lang/String;I)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto :goto_6a

    .line 3575
    :cond_26
    const-string v3, "wpa3"

    invoke-static {v1, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_36

    .line 3576
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1, v4}, Landroid/net/wifi/SoftApConfiguration$Builder;->setPassphrase(Ljava/lang/String;I)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto :goto_6a

    .line 3578
    :cond_36
    const-string v3, "wpa3_transition"

    invoke-static {v1, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_46

    .line 3579
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1, v8}, Landroid/net/wifi/SoftApConfiguration$Builder;->setPassphrase(Ljava/lang/String;I)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto :goto_6a

    .line 3581
    :cond_46
    const-string v3, "open"

    invoke-static {v1, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_52

    .line 3582
    invoke-virtual {v2, v6, v5}, Landroid/net/wifi/SoftApConfiguration$Builder;->setPassphrase(Ljava/lang/String;I)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto :goto_6a

    .line 3583
    :cond_52
    const-string v3, "owe_transition"

    invoke-static {v1, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_5e

    .line 3584
    invoke-virtual {v2, v6, v7}, Landroid/net/wifi/SoftApConfiguration$Builder;->setPassphrase(Ljava/lang/String;I)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto :goto_6a

    .line 3586
    :cond_5e
    const-string v3, "owe"

    invoke-static {v1, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_208

    const/4 v1, 0x5

    .line 3587
    invoke-virtual {v2, v6, v1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setPassphrase(Ljava/lang/String;I)Landroid/net/wifi/SoftApConfiguration$Builder;

    .line 3592
    :goto_6a
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v1

    :goto_6e
    if-eqz v1, :cond_203

    .line 3594
    const-string v3, "-b"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12c

    .line 3595
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    .line 3596
    const-string v3, "2"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_89

    .line 3597
    invoke-virtual {v2, v9}, Landroid/net/wifi/SoftApConfiguration$Builder;->setBand(I)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto/16 :goto_1fd

    .line 3598
    :cond_89
    const-string v3, "5"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_96

    .line 3599
    invoke-virtual {v2, v8}, Landroid/net/wifi/SoftApConfiguration$Builder;->setBand(I)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto/16 :goto_1fd

    .line 3600
    :cond_96
    const-string v3, "6"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a3

    .line 3601
    invoke-virtual {v2, v7}, Landroid/net/wifi/SoftApConfiguration$Builder;->setBand(I)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto/16 :goto_1fd

    .line 3602
    :cond_a3
    const-string v3, "any"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b1

    const/4 v1, 0x7

    .line 3603
    invoke-virtual {v2, v1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setBand(I)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto/16 :goto_1fd

    .line 3605
    :cond_b1
    const-string v3, "bridged"

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_122

    .line 3606
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v10

    if-eqz v10, :cond_11c

    .line 3610
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v10

    const/4 v11, -0x1

    sparse-switch v10, :sswitch_data_20e

    goto :goto_f4

    :sswitch_cb
    const-string v3, "bridged_5_6"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_d4

    goto :goto_f4

    :cond_d4
    move v11, v4

    goto :goto_f4

    :sswitch_d6
    const-string v3, "bridged_2_6"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_df

    goto :goto_f4

    :cond_df
    move v11, v8

    goto :goto_f4

    :sswitch_e1
    const-string v3, "bridged_2_5"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_ea

    goto :goto_f4

    :cond_ea
    move v11, v9

    goto :goto_f4

    :sswitch_ec
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f3

    goto :goto_f4

    :cond_f3
    move v11, v5

    :goto_f4
    packed-switch v11, :pswitch_data_220

    .line 3626
    const-string p0, "Invalid bridged band option "

    invoke-virtual {p0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v6

    .line 3622
    :pswitch_101
    filled-new-array {v8, v7}, [I

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setBands([I)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto/16 :goto_1fd

    .line 3618
    :pswitch_10a
    filled-new-array {v9, v7}, [I

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setBands([I)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto/16 :goto_1fd

    .line 3614
    :pswitch_113
    filled-new-array {v9, v8}, [I

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setBands([I)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto/16 :goto_1fd

    .line 3607
    :cond_11c
    const-string p0, "-b bridged* option is not supported before S"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v6

    .line 3630
    :cond_122
    const-string p0, "Invalid band option "

    invoke-virtual {p0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v6

    .line 3632
    :cond_12c
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v3

    if-eqz v3, :cond_143

    const-string v3, "-x"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_143

    .line 3633
    invoke-static {v0}, Landroid/net/wifi/WifiSsid;->fromString(Ljava/lang/String;)Landroid/net/wifi/WifiSsid;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setWifiSsid(Landroid/net/wifi/WifiSsid;)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto/16 :goto_1fd

    .line 3634
    :cond_143
    const-string v3, "-f"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_19f

    .line 3635
    new-instance v1, Landroid/util/SparseIntArray;

    invoke-direct {v1}, Landroid/util/SparseIntArray;-><init>()V

    .line 3636
    :goto_150
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getRemainingArgsCount()I

    move-result v3

    if-lez v3, :cond_170

    .line 3639
    :try_start_156
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3
    :try_end_15e
    .catch Ljava/lang/NumberFormatException; {:try_start_156 .. :try_end_15e} :catch_16a

    .line 3644
    invoke-static {v3}, Lcom/android/server/wifi/util/ApConfigUtil;->convertFrequencyToBand(I)I

    move-result v10

    .line 3645
    invoke-static {v3}, Landroid/net/wifi/ScanResult;->convertFrequencyMhzToChannelIfSupported(I)I

    move-result v3

    .line 3644
    invoke-virtual {v1, v10, v3}, Landroid/util/SparseIntArray;->put(II)V

    goto :goto_150

    .line 3641
    :catch_16a
    const-string p0, "-f option requires a valid channel frequency"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v6

    .line 3647
    :cond_170
    invoke-virtual {v1}, Landroid/util/SparseIntArray;->size()I

    move-result v3

    if-eqz v3, :cond_199

    .line 3651
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v3

    if-eqz v3, :cond_181

    .line 3652
    invoke-virtual {v2, v1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setChannels(Landroid/util/SparseIntArray;)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto/16 :goto_1fd

    .line 3654
    :cond_181
    invoke-virtual {v1}, Landroid/util/SparseIntArray;->size()I

    move-result v3

    if-gt v3, v9, :cond_193

    .line 3658
    invoke-virtual {v1, v5}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v3

    invoke-virtual {v1, v5}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v1

    invoke-virtual {v2, v3, v1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setChannel(II)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto :goto_1fd

    .line 3655
    :cond_193
    const-string p0, "dual channels are not supported before S"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v6

    .line 3648
    :cond_199
    const-string p0, "-f option requires a valid channel frequency atleast"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v6

    .line 3660
    :cond_19f
    const-string v3, "-w"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1f4

    .line 3661
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    .line 3662
    const-string v3, "20"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1b7

    .line 3663
    invoke-virtual {v2, v8}, Landroid/net/wifi/SoftApConfiguration$Builder;->setMaxChannelBandwidth(I)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto :goto_1fd

    .line 3664
    :cond_1b7
    const-string v3, "40"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1c3

    .line 3665
    invoke-virtual {v2, v4}, Landroid/net/wifi/SoftApConfiguration$Builder;->setMaxChannelBandwidth(I)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto :goto_1fd

    .line 3666
    :cond_1c3
    const-string v3, "80"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1cf

    .line 3667
    invoke-virtual {v2, v7}, Landroid/net/wifi/SoftApConfiguration$Builder;->setMaxChannelBandwidth(I)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto :goto_1fd

    .line 3668
    :cond_1cf
    const-string v3, "160"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1dc

    const/4 v1, 0x6

    .line 3669
    invoke-virtual {v2, v1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setMaxChannelBandwidth(I)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto :goto_1fd

    .line 3670
    :cond_1dc
    const-string v3, "320"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1ea

    const/16 v1, 0xb

    .line 3671
    invoke-virtual {v2, v1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setMaxChannelBandwidth(I)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto :goto_1fd

    .line 3673
    :cond_1ea
    const-string p0, "Invalid bandwidth option "

    invoke-virtual {p0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v6

    .line 3676
    :cond_1f4
    const-string v3, "Ignoring unknown option "

    invoke-virtual {v3, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3678
    :goto_1fd
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_6e

    .line 3680
    :cond_203
    invoke-virtual {v2}, Landroid/net/wifi/SoftApConfiguration$Builder;->build()Landroid/net/wifi/SoftApConfiguration;

    move-result-object p0

    return-object p0

    .line 3590
    :cond_208
    const-string p0, "Unknown network type "

    invoke-static {p0, v1}, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    return-object v6

    :sswitch_data_20e
    .sparse-switch
        0x8a1cdfb -> :sswitch_ec
        0x26f04f24 -> :sswitch_e1
        0x26f04f25 -> :sswitch_d6
        0x26f05a68 -> :sswitch_cb
    .end sparse-switch

    :pswitch_data_220
    .packed-switch 0x0
        :pswitch_113
        :pswitch_113
        :pswitch_10a
        :pswitch_101
    .end packed-switch
.end method

.method private buildSuggestion(Ljava/io/PrintWriter;)Landroid/net/wifi/WifiNetworkSuggestion;
    .registers 8

    .line 3684
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 3685
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    .line 3686
    new-instance v2, Landroid/net/wifi/WifiNetworkSuggestion$Builder;

    invoke-direct {v2}, Landroid/net/wifi/WifiNetworkSuggestion$Builder;-><init>()V

    .line 3688
    invoke-virtual {v2, v0}, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->setSsid(Ljava/lang/String;)Landroid/net/wifi/WifiNetworkSuggestion$Builder;

    .line 3689
    const-string v0, "wpa3"

    invoke-static {v1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v3, 0x1

    if-eqz v0, :cond_21

    .line 3690
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->setWpa3Passphrase(Ljava/lang/String;)Landroid/net/wifi/WifiNetworkSuggestion$Builder;

    goto :goto_45

    .line 3691
    :cond_21
    const-string v0, "wpa2"

    invoke-static {v1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_31

    .line 3692
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->setWpa2Passphrase(Ljava/lang/String;)Landroid/net/wifi/WifiNetworkSuggestion$Builder;

    goto :goto_45

    .line 3693
    :cond_31
    const-string v0, "owe"

    invoke-static {v1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3d

    .line 3694
    invoke-virtual {v2, v3}, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->setIsEnhancedOpen(Z)Landroid/net/wifi/WifiNetworkSuggestion$Builder;

    goto :goto_45

    .line 3695
    :cond_3d
    const-string v0, "open"

    invoke-static {v1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_163

    .line 3701
    :goto_45
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    move v4, v1

    :goto_4b
    if-eqz v0, :cond_14a

    .line 3703
    const-string v5, "-u"

    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5a

    .line 3704
    invoke-virtual {v2, v3}, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->setUntrusted(Z)Landroid/net/wifi/WifiNetworkSuggestion$Builder;

    goto/16 :goto_144

    .line 3705
    :cond_5a
    const-string v5, "-o"

    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_74

    .line 3706
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_6d

    .line 3707
    invoke-virtual {v2, v3}, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->setOemPaid(Z)Landroid/net/wifi/WifiNetworkSuggestion$Builder;

    goto/16 :goto_144

    .line 3709
    :cond_6d
    const-string p0, "-o OEM paid suggestions not supported before S"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 3712
    :cond_74
    const-string v5, "-p"

    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_8e

    .line 3713
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_87

    .line 3714
    invoke-virtual {v2, v3}, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->setOemPrivate(Z)Landroid/net/wifi/WifiNetworkSuggestion$Builder;

    goto/16 :goto_144

    .line 3716
    :cond_87
    const-string p0, "-p OEM private suggestions not supported before S"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 3719
    :cond_8e
    const-string v5, "-m"

    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9b

    .line 3720
    invoke-virtual {v2, v3}, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->setIsMetered(Z)Landroid/net/wifi/WifiNetworkSuggestion$Builder;

    goto/16 :goto_144

    .line 3721
    :cond_9b
    const-string v5, "-s"

    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a8

    .line 3722
    invoke-virtual {v2, v3}, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->setCredentialSharedWithUser(Z)Landroid/net/wifi/WifiNetworkSuggestion$Builder;

    goto/16 :goto_144

    .line 3723
    :cond_a8
    const-string v5, "-d"

    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_b5

    .line 3724
    invoke-virtual {v2, v1}, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->setIsInitialAutojoinEnabled(Z)Landroid/net/wifi/WifiNetworkSuggestion$Builder;

    goto/16 :goto_144

    .line 3725
    :cond_b5
    const-string v5, "-b"

    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_ca

    .line 3726
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->setBssid(Landroid/net/MacAddress;)Landroid/net/wifi/WifiNetworkSuggestion$Builder;

    goto/16 :goto_144

    .line 3727
    :cond_ca
    const-string v5, "-r"

    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_e3

    .line 3728
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_dc

    .line 3729
    invoke-virtual {v2, v3}, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->setMacRandomizationSetting(I)Landroid/net/wifi/WifiNetworkSuggestion$Builder;

    goto :goto_144

    .line 3732
    :cond_dc
    const-string p0, "-r non_persistent MAC randomization not supported before S"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 3735
    :cond_e3
    const-string v5, "-a"

    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_fa

    .line 3736
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_f3

    move v4, v3

    goto :goto_144

    .line 3739
    :cond_f3
    const-string p0, "-a option is not supported before S"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 3741
    :cond_fa
    const-string v5, "-i"

    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_11b

    .line 3742
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_114

    .line 3743
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 3744
    invoke-virtual {v2, v0}, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->setSubscriptionId(I)Landroid/net/wifi/WifiNetworkSuggestion$Builder;

    goto :goto_144

    .line 3746
    :cond_114
    const-string p0, "-i subscription ID option is not supported before S"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 3749
    :cond_11b
    const-string v5, "-c"

    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_12f

    .line 3750
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 3751
    invoke-virtual {v2, v0}, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->setCarrierId(I)Landroid/net/wifi/WifiNetworkSuggestion$Builder;

    goto :goto_144

    .line 3752
    :cond_12f
    const-string v5, "-h"

    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_13b

    .line 3753
    invoke-virtual {v2, v3}, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->setIsHiddenSsid(Z)Landroid/net/wifi/WifiNetworkSuggestion$Builder;

    goto :goto_144

    .line 3755
    :cond_13b
    const-string v5, "Ignoring unknown option "

    invoke-virtual {v5, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3757
    :goto_144
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_4b

    .line 3759
    :cond_14a
    invoke-virtual {v2}, Landroid/net/wifi/WifiNetworkSuggestion$Builder;->build()Landroid/net/wifi/WifiNetworkSuggestion;

    move-result-object p0

    if-eqz v4, :cond_162

    .line 3761
    iget-object v0, p0, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget v0, v0, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_15e

    .line 3763
    const-string p0, "Carrier merged network must have valid subscription Id"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 3766
    :cond_15e
    iget-object p1, p0, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iput-boolean v3, p1, Landroid/net/wifi/WifiConfiguration;->carrierMerged:Z

    :cond_162
    return-object p0

    .line 3698
    :cond_163
    const-string p0, "Unknown network type "

    invoke-static {p0, v1}, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private buildWifiConfiguration(Ljava/io/PrintWriter;)Landroid/net/wifi/WifiConfiguration;
    .registers 11

    .line 3496
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 3497
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    .line 3498
    new-instance v2, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {v2}, Landroid/net/wifi/WifiConfiguration;-><init>()V

    .line 3501
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\""

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 3502
    const-string v3, "wpa3"

    invoke-static {v1, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v3, :cond_46

    const/4 v1, 0x4

    .line 3503
    invoke-virtual {v2, v1}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    .line 3504
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v2, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    goto/16 :goto_d8

    .line 3505
    :cond_46
    const-string v3, "wpa2"

    invoke-static {v1, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_68

    .line 3506
    invoke-virtual {v2, v5}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    .line 3507
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v2, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    goto/16 :goto_d8

    .line 3508
    :cond_68
    const-string v3, "owe"

    invoke-static {v1, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_75

    const/4 v1, 0x6

    .line 3509
    invoke-virtual {v2, v1}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    goto :goto_d8

    .line 3510
    :cond_75
    const-string v3, "open"

    invoke-static {v1, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_81

    .line 3511
    invoke-virtual {v2, v7}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    goto :goto_d8

    .line 3512
    :cond_81
    const-string v3, "dpp"

    invoke-static {v1, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_8f

    const/16 v1, 0xd

    .line 3513
    invoke-virtual {v2, v1}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    goto :goto_d8

    .line 3514
    :cond_8f
    const-string v3, "wep"

    invoke-static {v1, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_17d

    .line 3515
    invoke-virtual {v2, v6}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    .line 3516
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    .line 3518
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v8, 0xa

    if-eq v3, v8, :cond_b6

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v8, 0x1a

    if-eq v3, v8, :cond_b6

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v8, 0x3a

    if-ne v3, v8, :cond_c3

    :cond_b6
    const-string v3, "[0-9A-Fa-f]*"

    .line 3519
    invoke-virtual {v1, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_c3

    .line 3520
    iget-object v3, v2, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    aput-object v1, v3, v7

    goto :goto_d8

    .line 3522
    :cond_c3
    iget-object v3, v2, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x22

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v3, v7

    .line 3527
    :goto_d8
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v1

    :goto_dc
    if-eqz v1, :cond_17c

    .line 3529
    const-string v3, "-x"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_ea

    .line 3530
    iput-object v0, v2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    goto/16 :goto_176

    .line 3531
    :cond_ea
    const-string v3, "-m"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_f6

    .line 3532
    iput v6, v2, Landroid/net/wifi/WifiConfiguration;->meteredOverride:I

    goto/16 :goto_176

    .line 3533
    :cond_f6
    const-string v3, "-d"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_102

    .line 3534
    iput-boolean v7, v2, Landroid/net/wifi/WifiConfiguration;->allowAutojoin:Z

    goto/16 :goto_176

    .line 3535
    :cond_102
    const-string v3, "-b"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_111

    .line 3536
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v2, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    goto :goto_176

    .line 3537
    :cond_111
    const-string v3, "-r"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_157

    .line 3538
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    .line 3539
    const-string v3, "auto"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_129

    const/4 v1, 0x3

    .line 3540
    iput v1, v2, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    goto :goto_176

    .line 3541
    :cond_129
    const-string v3, "none"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_134

    .line 3542
    iput v7, v2, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    goto :goto_176

    .line 3543
    :cond_134
    const-string v3, "persistent"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_13f

    .line 3544
    iput v6, v2, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    goto :goto_176

    .line 3546
    :cond_13f
    const-string v3, "non_persistent"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_176

    .line 3547
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v1

    if-eqz v1, :cond_150

    .line 3548
    iput v5, v2, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    goto :goto_176

    .line 3551
    :cond_150
    const-string p0, "-r non_persistent MAC randomization not supported before S"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :goto_155
    const/4 p0, 0x0

    return-object p0

    .line 3555
    :cond_157
    const-string v3, "-h"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_162

    .line 3556
    iput-boolean v6, v2, Landroid/net/wifi/WifiConfiguration;->hiddenSSID:Z

    goto :goto_176

    .line 3557
    :cond_162
    const-string v3, "-p"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_16d

    .line 3558
    iput-boolean v7, v2, Landroid/net/wifi/WifiConfiguration;->shared:Z

    goto :goto_176

    .line 3560
    :cond_16d
    const-string v3, "Ignoring unknown option "

    invoke-virtual {v3, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3562
    :cond_176
    :goto_176
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_dc

    :cond_17c
    return-object v2

    .line 3525
    :cond_17d
    const-string p0, "Unknown network type "

    invoke-static {p0, v1}, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_155
.end method

.method private getInterfaces(Ljava/io/PrintWriter;)I
    .registers 5

    .line 3956
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    .line 3957
    invoke-virtual {p0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->getInterfaces()Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_5a

    .line 3958
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_5a

    .line 3961
    :cond_f
    const-string v0, "Interfaces:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3962
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_18
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/nl80211/Nl80211Utils$InterfaceInfo;

    .line 3963
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "  "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/android/server/wifi/nl80211/Nl80211Utils$InterfaceInfo;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ": ifIndex="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v0, Lcom/android/server/wifi/nl80211/Nl80211Utils$InterfaceInfo;->ifIndex:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", wiphyIndex="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v0, Lcom/android/server/wifi/nl80211/Nl80211Utils$InterfaceInfo;->wiphyIndex:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", macAddress="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Lcom/android/server/wifi/nl80211/Nl80211Utils$InterfaceInfo;->macAddress:[B

    .line 3965
    invoke-static {v0}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3963
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_18

    .line 3959
    :cond_5a
    :goto_5a
    const-string p0, "No interfaces found."

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :cond_5f
    const/4 p0, 0x0

    return p0
.end method

.method private getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 3484
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object p0

    .line 3485
    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 p0, 0x1

    return p0

    .line 3487
    :cond_c
    invoke-virtual {p2, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 p0, 0x0

    return p0

    .line 3490
    :cond_14
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Expected \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\' or \'"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\' as next arg but got \'"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\'"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private getOpModeName(I)Ljava/lang/String;
    .registers 2

    const/4 p0, 0x1

    if-eq p1, p0, :cond_27

    const/4 p0, 0x2

    if-eq p1, p0, :cond_24

    const/4 p0, 0x4

    if-eq p1, p0, :cond_21

    const/16 p0, 0x8

    if-eq p1, p0, :cond_1e

    const/16 p0, 0x10

    if-eq p1, p0, :cond_1b

    const/16 p0, 0x20

    if-eq p1, p0, :cond_18

    .line 599
    const-string p0, ""

    return-object p0

    .line 597
    :cond_18
    const-string p0, "TDLS"

    return-object p0

    .line 595
    :cond_1b
    const-string p0, "WiFi-Aware"

    return-object p0

    .line 593
    :cond_1e
    const-string p0, "WiFi-Direct GO"

    return-object p0

    .line 591
    :cond_21
    const-string p0, "WiFi-Direct GC"

    return-object p0

    .line 589
    :cond_24
    const-string p0, "SAP"

    return-object p0

    .line 587
    :cond_27
    const-string p0, "STA"

    return-object p0
.end method

.method private isApChannelMHzValid(Ljava/io/PrintWriter;I)Z
    .registers 11

    .line 3972
    iget-object v0, p0, Lcom/android/server/wifi/WifiShellCommand;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiNative;->getChannelsForBand(I)[I

    move-result-object v0

    .line 3973
    iget-object v2, p0, Lcom/android/server/wifi/WifiShellCommand;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/WifiNative;->getChannelsForBand(I)[I

    move-result-object v2

    .line 3974
    iget-object v3, p0, Lcom/android/server/wifi/WifiShellCommand;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    const/4 v4, 0x4

    .line 3975
    invoke-virtual {v3, v4}, Lcom/android/server/wifi/WifiNative;->getChannelsForBand(I)[I

    move-result-object v3

    .line 3976
    iget-object v4, p0, Lcom/android/server/wifi/WifiShellCommand;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Lcom/android/server/wifi/WifiNative;->getChannelsForBand(I)[I

    move-result-object v4

    .line 3977
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    const/16 v5, 0x10

    invoke-virtual {p0, v5}, Lcom/android/server/wifi/WifiNative;->getChannelsForBand(I)[I

    move-result-object p0

    const/4 v5, 0x0

    if-nez v0, :cond_2a

    .line 3979
    new-array v0, v5, [I

    :cond_2a
    if-nez v2, :cond_2e

    .line 3982
    new-array v2, v5, [I

    :cond_2e
    if-nez v3, :cond_32

    .line 3985
    new-array v3, v5, [I

    :cond_32
    if-nez v4, :cond_36

    .line 3988
    new-array v4, v5, [I

    :cond_36
    if-nez p0, :cond_3a

    .line 3991
    new-array p0, v5, [I

    .line 3993
    :cond_3a
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "2G freq: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3994
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "5G freq: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3995
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "5G DFS: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3996
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "6G freq: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v4}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3997
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "60G freq: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3998
    invoke-static {v0, p2}, Ljava/util/Arrays;->binarySearch([II)I

    move-result p1

    if-gez p1, :cond_c3

    .line 3999
    invoke-static {v2, p2}, Ljava/util/Arrays;->binarySearch([II)I

    move-result p1

    if-gez p1, :cond_c3

    .line 4000
    invoke-static {v3, p2}, Ljava/util/Arrays;->binarySearch([II)I

    move-result p1

    if-gez p1, :cond_c3

    .line 4001
    invoke-static {v4, p2}, Ljava/util/Arrays;->binarySearch([II)I

    move-result p1

    if-gez p1, :cond_c3

    .line 4002
    invoke-static {p0, p2}, Ljava/util/Arrays;->binarySearch([II)I

    move-result p0

    if-ltz p0, :cond_c2

    goto :goto_c3

    :cond_c2
    return v5

    :cond_c3
    :goto_c3
    return v1
.end method

.method private synthetic lambda$onCommand$0(ZLjava/lang/String;)V
    .registers 4

    .line 713
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand;->mWifiNetworkSuggestionsManager:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    .line 715
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 714
    invoke-virtual {p0, p1, v0, p2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->setHasUserApprovedForApp(ZILjava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$onCommand$1(I)V
    .registers 2

    .line 763
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->clearImsiPrivacyExemptionForCarrier(I)V

    return-void
.end method

.method private synthetic lambda$onCommand$10()V
    .registers 2

    .line 1483
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand;->mConnectivityDiagnosticsManager:Landroid/net/ConnectivityDiagnosticsManager;

    sget-object v0, Lcom/android/server/wifi/WifiShellCommand;->sConnectivityDiagnosticsCallback:Landroid/net/ConnectivityDiagnosticsManager$ConnectivityDiagnosticsCallback;

    .line 1484
    invoke-virtual {p0, v0}, Landroid/net/ConnectivityDiagnosticsManager;->unregisterConnectivityDiagnosticsCallback(Landroid/net/ConnectivityDiagnosticsManager$ConnectivityDiagnosticsCallback;)V

    return-void
.end method

.method private synthetic lambda$onCommand$11()V
    .registers 3

    .line 1491
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    sget-object v0, Lcom/android/server/wifi/WifiShellCommand;->sLocalOnlyDisconnectionStatusListener:Landroid/net/wifi/ILocalOnlyDisconnectionStatusListener$Stub;

    sget-object v1, Lcom/android/server/wifi/WifiShellCommand;->WIFI_SERVICE_PACKAGE_NAME:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lcom/android/server/wifi/WifiServiceImpl;->addLocalOnlyDisconnectionStatusListener(Landroid/net/wifi/ILocalOnlyDisconnectionStatusListener;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$onCommand$12()V
    .registers 3

    .line 1499
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    sget-object v0, Lcom/android/server/wifi/WifiShellCommand;->sLocalOnlyDisconnectionStatusListener:Landroid/net/wifi/ILocalOnlyDisconnectionStatusListener$Stub;

    sget-object v1, Lcom/android/server/wifi/WifiShellCommand;->WIFI_SERVICE_PACKAGE_NAME:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lcom/android/server/wifi/WifiServiceImpl;->removeLocalOnlyDisconnectionStatusListener(Landroid/net/wifi/ILocalOnlyDisconnectionStatusListener;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$onCommand$13(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V
    .registers 3

    .line 1512
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand;->mConnectivityManager:Landroid/net/ConnectivityManager;

    .line 1513
    invoke-virtual {p0, p1, p2}, Landroid/net/ConnectivityManager;->requestNetwork(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V

    return-void
.end method

.method private synthetic lambda$onCommand$14(Landroid/util/Pair;)V
    .registers 2

    .line 1528
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand;->mConnectivityManager:Landroid/net/ConnectivityManager;

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Landroid/net/ConnectivityManager$NetworkCallback;

    .line 1529
    invoke-virtual {p0, p1}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    return-void
.end method

.method private synthetic lambda$onCommand$15(Landroid/util/Pair;)V
    .registers 2

    .line 1542
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand;->mConnectivityManager:Landroid/net/ConnectivityManager;

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Landroid/net/ConnectivityManager$NetworkCallback;

    invoke-virtual {p0, p1}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    return-void
.end method

.method private synthetic lambda$onCommand$16(Landroid/location/Location;)V
    .registers 3

    .line 2282
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand;->mAfcManager:Lcom/android/server/wifi/AfcManager;

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/AfcManager;->onLocationChange(Landroid/location/Location;Z)V

    return-void
.end method

.method private synthetic lambda$onCommand$17(Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;Ljava/util/concurrent/ArrayBlockingQueue;)V
    .registers 3

    .line 2399
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNative;->setAfcChannelAllowance(Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;)Z

    move-result p0

    if-eqz p0, :cond_e

    .line 2400
    const-string p0, "Successfully set the allowed AFC channels and frequencies."

    invoke-virtual {p2, p0}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z

    return-void

    .line 2403
    :cond_e
    const-string p0, "Setting the allowed AFC channels and frequencies failed."

    invoke-virtual {p2, p0}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z

    return-void
.end method

.method private synthetic lambda$onCommand$18(Ljava/lang/String;Ljava/util/Map;)V
    .registers 3

    .line 2470
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand;->mAfcManager:Lcom/android/server/wifi/AfcManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/AfcManager;->setServerUrlAndRequestPropertyPairs(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method private synthetic lambda$onCommand$19()V
    .registers 3

    .line 2624
    iget-object v0, p0, Lcom/android/server/wifi/WifiShellCommand;->mWifiAwareManager:Landroid/net/wifi/aware/WifiAwareManager;

    new-instance v1, Lcom/android/server/wifi/WifiShellCommand$14;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/WifiShellCommand$14;-><init>(Lcom/android/server/wifi/WifiShellCommand;)V

    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    .line 2630
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiThreadRunner;->getHandler()Landroid/os/Handler;

    move-result-object p0

    .line 2624
    invoke-virtual {v0, v1, p0}, Landroid/net/wifi/aware/WifiAwareManager;->attach(Landroid/net/wifi/aware/AttachCallback;Landroid/os/Handler;)V

    return-void
.end method

.method private synthetic lambda$onCommand$2(Ljava/lang/String;)V
    .registers 2

    .line 775
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand;->mWifiNetworkFactory:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNetworkFactory;->removeApp(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$onCommand$20(Ljava/lang/String;ZZLjava/lang/String;ZLjava/lang/String;Ljava/io/PrintWriter;)Ljava/lang/Boolean;
    .registers 9

    .line 2647
    :try_start_0
    new-instance v0, Landroid/net/wifi/aware/PublishConfig$Builder;

    invoke-direct {v0}, Landroid/net/wifi/aware/PublishConfig$Builder;-><init>()V

    .line 2648
    invoke-virtual {v0, p1}, Landroid/net/wifi/aware/PublishConfig$Builder;->setServiceName(Ljava/lang/String;)Landroid/net/wifi/aware/PublishConfig$Builder;

    move-result-object p1

    .line 2649
    invoke-virtual {p1, p2}, Landroid/net/wifi/aware/PublishConfig$Builder;->setPublishType(I)Landroid/net/wifi/aware/PublishConfig$Builder;

    move-result-object p1

    const/4 p2, 0x1

    if-eqz p3, :cond_23

    .line 2652
    new-instance p3, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig$Builder;

    invoke-direct {p3, p2}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig$Builder;-><init>(I)V

    .line 2655
    invoke-virtual {p3, p4}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig$Builder;->setPskPassphrase(Ljava/lang/String;)Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig$Builder;

    move-result-object p3

    .line 2656
    invoke-virtual {p3}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig$Builder;->build()Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    move-result-object p3

    .line 2657
    invoke-virtual {p1, p3}, Landroid/net/wifi/aware/PublishConfig$Builder;->setDataPathSecurityConfig(Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;)Landroid/net/wifi/aware/PublishConfig$Builder;

    goto :goto_23

    :catch_21
    move-exception p0

    goto :goto_62

    :cond_23
    :goto_23
    if-eqz p5, :cond_4b

    .line 2660
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result p3

    if-eqz p3, :cond_4b

    .line 2661
    new-instance p3, Landroid/net/wifi/aware/AwarePairingConfig$Builder;

    invoke-direct {p3}, Landroid/net/wifi/aware/AwarePairingConfig$Builder;-><init>()V

    .line 2662
    invoke-virtual {p3, p2}, Landroid/net/wifi/aware/AwarePairingConfig$Builder;->setPairingCacheEnabled(Z)Landroid/net/wifi/aware/AwarePairingConfig$Builder;

    move-result-object p3

    .line 2663
    invoke-virtual {p3, p2}, Landroid/net/wifi/aware/AwarePairingConfig$Builder;->setPairingSetupEnabled(Z)Landroid/net/wifi/aware/AwarePairingConfig$Builder;

    move-result-object p3

    .line 2664
    invoke-virtual {p3, p2}, Landroid/net/wifi/aware/AwarePairingConfig$Builder;->setPairingVerificationEnabled(Z)Landroid/net/wifi/aware/AwarePairingConfig$Builder;

    move-result-object p2

    .line 2665
    invoke-static {p6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/net/wifi/aware/AwarePairingConfig$Builder;->setBootstrappingMethods(I)Landroid/net/wifi/aware/AwarePairingConfig$Builder;

    move-result-object p2

    .line 2666
    invoke-virtual {p2}, Landroid/net/wifi/aware/AwarePairingConfig$Builder;->build()Landroid/net/wifi/aware/AwarePairingConfig;

    move-result-object p2

    .line 2667
    invoke-virtual {p1, p2}, Landroid/net/wifi/aware/PublishConfig$Builder;->setPairingConfig(Landroid/net/wifi/aware/AwarePairingConfig;)Landroid/net/wifi/aware/PublishConfig$Builder;

    .line 2669
    :cond_4b
    sget-object p2, Lcom/android/server/wifi/WifiShellCommand;->sWifiAwareSession:Landroid/net/wifi/aware/WifiAwareSession;

    invoke-virtual {p1}, Landroid/net/wifi/aware/PublishConfig$Builder;->build()Landroid/net/wifi/aware/PublishConfig;

    move-result-object p1

    new-instance p3, Lcom/android/server/wifi/WifiShellCommand$15;

    invoke-direct {p3, p0, p4}, Lcom/android/server/wifi/WifiShellCommand$15;-><init>(Lcom/android/server/wifi/WifiShellCommand;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    .line 2706
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiThreadRunner;->getHandler()Landroid/os/Handler;

    move-result-object p0

    .line 2669
    invoke-virtual {p2, p1, p3, p0}, Landroid/net/wifi/aware/WifiAwareSession;->publish(Landroid/net/wifi/aware/PublishConfig;Landroid/net/wifi/aware/DiscoverySessionCallback;Landroid/os/Handler;)V
    :try_end_5f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5f} :catch_21

    .line 2711
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0

    .line 2708
    :goto_62
    invoke-virtual {p0}, Ljava/lang/Exception;->getLocalizedMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p7, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2709
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0
.end method

.method private synthetic lambda$onCommand$21(Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/io/PrintWriter;)Ljava/lang/Boolean;
    .registers 8

    .line 2727
    :try_start_0
    new-instance v0, Landroid/net/wifi/aware/SubscribeConfig$Builder;

    invoke-direct {v0}, Landroid/net/wifi/aware/SubscribeConfig$Builder;-><init>()V

    .line 2728
    invoke-virtual {v0, p1}, Landroid/net/wifi/aware/SubscribeConfig$Builder;->setServiceName(Ljava/lang/String;)Landroid/net/wifi/aware/SubscribeConfig$Builder;

    move-result-object p1

    .line 2729
    invoke-virtual {p1, p2}, Landroid/net/wifi/aware/SubscribeConfig$Builder;->setSubscribeType(I)Landroid/net/wifi/aware/SubscribeConfig$Builder;

    move-result-object p1

    .line 2731
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result p2

    if-eqz p2, :cond_39

    if-eqz p3, :cond_39

    .line 2732
    new-instance p2, Landroid/net/wifi/aware/AwarePairingConfig$Builder;

    invoke-direct {p2}, Landroid/net/wifi/aware/AwarePairingConfig$Builder;-><init>()V

    const/4 v0, 0x1

    .line 2733
    invoke-virtual {p2, v0}, Landroid/net/wifi/aware/AwarePairingConfig$Builder;->setPairingCacheEnabled(Z)Landroid/net/wifi/aware/AwarePairingConfig$Builder;

    move-result-object p2

    .line 2734
    invoke-virtual {p2, v0}, Landroid/net/wifi/aware/AwarePairingConfig$Builder;->setPairingSetupEnabled(Z)Landroid/net/wifi/aware/AwarePairingConfig$Builder;

    move-result-object p2

    .line 2735
    invoke-virtual {p2, v0}, Landroid/net/wifi/aware/AwarePairingConfig$Builder;->setPairingVerificationEnabled(Z)Landroid/net/wifi/aware/AwarePairingConfig$Builder;

    move-result-object p2

    .line 2736
    invoke-static {p4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/net/wifi/aware/AwarePairingConfig$Builder;->setBootstrappingMethods(I)Landroid/net/wifi/aware/AwarePairingConfig$Builder;

    move-result-object p2

    .line 2737
    invoke-virtual {p2}, Landroid/net/wifi/aware/AwarePairingConfig$Builder;->build()Landroid/net/wifi/aware/AwarePairingConfig;

    move-result-object p2

    .line 2738
    invoke-virtual {p1, p2}, Landroid/net/wifi/aware/SubscribeConfig$Builder;->setPairingConfig(Landroid/net/wifi/aware/AwarePairingConfig;)Landroid/net/wifi/aware/SubscribeConfig$Builder;

    goto :goto_39

    :catch_37
    move-exception p0

    goto :goto_50

    .line 2740
    :cond_39
    :goto_39
    sget-object p2, Lcom/android/server/wifi/WifiShellCommand;->sWifiAwareSession:Landroid/net/wifi/aware/WifiAwareSession;

    invoke-virtual {p1}, Landroid/net/wifi/aware/SubscribeConfig$Builder;->build()Landroid/net/wifi/aware/SubscribeConfig;

    move-result-object p1

    new-instance v0, Lcom/android/server/wifi/WifiShellCommand$16;

    invoke-direct {v0, p0, p3, p4, p5}, Lcom/android/server/wifi/WifiShellCommand$16;-><init>(Lcom/android/server/wifi/WifiShellCommand;ZLjava/lang/String;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    .line 2790
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiThreadRunner;->getHandler()Landroid/os/Handler;

    move-result-object p0

    .line 2740
    invoke-virtual {p2, p1, v0, p0}, Landroid/net/wifi/aware/WifiAwareSession;->subscribe(Landroid/net/wifi/aware/SubscribeConfig;Landroid/net/wifi/aware/DiscoverySessionCallback;Landroid/os/Handler;)V
    :try_end_4d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_4d} :catch_37

    .line 2795
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0

    .line 2792
    :goto_50
    invoke-virtual {p0}, Ljava/lang/Exception;->getLocalizedMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p6, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2793
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0
.end method

.method private synthetic lambda$onCommand$25(Ljava/lang/String;)V
    .registers 5

    .line 2845
    sget-object v0, Lcom/android/server/wifi/WifiShellCommand;->sPeerHandle:Landroid/net/wifi/aware/PeerHandle;

    if-eqz v0, :cond_16

    .line 2846
    new-instance v0, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier$Builder;

    sget-object v1, Lcom/android/server/wifi/WifiShellCommand;->sDiscoverySession:Landroid/net/wifi/aware/DiscoverySession;

    sget-object v2, Lcom/android/server/wifi/WifiShellCommand;->sPeerHandle:Landroid/net/wifi/aware/PeerHandle;

    invoke-direct {v0, v1, v2}, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier$Builder;-><init>(Landroid/net/wifi/aware/DiscoverySession;Landroid/net/wifi/aware/PeerHandle;)V

    .line 2848
    invoke-virtual {v0, p1}, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier$Builder;->setPskPassphrase(Ljava/lang/String;)Landroid/net/wifi/aware/WifiAwareNetworkSpecifier$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier$Builder;->build()Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    move-result-object p1

    goto :goto_27

    .line 2850
    :cond_16
    new-instance v0, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier$Builder;

    sget-object v1, Lcom/android/server/wifi/WifiShellCommand;->sDiscoverySession:Landroid/net/wifi/aware/DiscoverySession;

    check-cast v1, Landroid/net/wifi/aware/PublishDiscoverySession;

    invoke-direct {v0, v1}, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier$Builder;-><init>(Landroid/net/wifi/aware/PublishDiscoverySession;)V

    .line 2853
    invoke-virtual {v0, p1}, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier$Builder;->setPskPassphrase(Ljava/lang/String;)Landroid/net/wifi/aware/WifiAwareNetworkSpecifier$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier$Builder;->build()Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    move-result-object p1

    .line 2855
    :goto_27
    new-instance v0, Landroid/net/NetworkRequest$Builder;

    invoke-direct {v0}, Landroid/net/NetworkRequest$Builder;-><init>()V

    const/4 v1, 0x5

    .line 2856
    invoke-virtual {v0, v1}, Landroid/net/NetworkRequest$Builder;->addTransportType(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v0

    .line 2857
    invoke-virtual {v0, p1}, Landroid/net/NetworkRequest$Builder;->setNetworkSpecifier(Landroid/net/NetworkSpecifier;)Landroid/net/NetworkRequest$Builder;

    move-result-object p1

    .line 2858
    invoke-virtual {p1}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object p1

    .line 2859
    iget-object v0, p0, Lcom/android/server/wifi/WifiShellCommand;->mConnectivityManager:Landroid/net/ConnectivityManager;

    new-instance v1, Lcom/android/server/wifi/WifiShellCommand$17;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/WifiShellCommand$17;-><init>(Lcom/android/server/wifi/WifiShellCommand;)V

    invoke-virtual {v0, p1, v1}, Landroid/net/ConnectivityManager;->requestNetwork(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V

    return-void
.end method

.method private static synthetic lambda$onCommand$3(Landroid/net/wifi/SecurityParams;)Ljava/lang/String;
    .registers 3

    .line 1212
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1213
    invoke-virtual {p0}, Landroid/net/wifi/SecurityParams;->getSecurityType()I

    move-result v1

    .line 1212
    invoke-static {v1}, Landroid/net/wifi/WifiConfiguration;->getSecurityTypeName(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1214
    invoke-virtual {p0}, Landroid/net/wifi/SecurityParams;->isAddedByAutoUpgrade()Z

    move-result p0

    if-eqz p0, :cond_19

    const-string p0, "^"

    goto :goto_1b

    :cond_19
    const-string p0, ""

    :goto_1b
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$onCommand$5()V
    .registers 1

    .line 1420
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand;->mWifiNetworkSuggestionsManager:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->clear()V

    return-void
.end method

.method private synthetic lambda$onCommand$6(Z)V
    .registers 2

    .line 1450
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    .line 1451
    invoke-virtual {p0}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object p0

    .line 1452
    invoke-interface {p0, p1}, Lcom/android/server/wifi/ClientMode;->setRestrictedNetworkDebug(Z)V

    .line 1453
    invoke-interface {p0}, Lcom/android/server/wifi/ClientMode;->updateCapabilities()V

    return-void
.end method

.method private synthetic lambda$onCommand$7(Landroid/net/NetworkRequest;)V
    .registers 3

    .line 1462
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand;->mConnectivityManager:Landroid/net/ConnectivityManager;

    sget-object v0, Lcom/android/server/wifi/WifiShellCommand;->sRestrictedNetworkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    invoke-virtual {p0, p1, v0}, Landroid/net/ConnectivityManager;->requestNetwork(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V

    return-void
.end method

.method private synthetic lambda$onCommand$8()V
    .registers 2

    .line 1469
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand;->mConnectivityManager:Landroid/net/ConnectivityManager;

    sget-object v0, Lcom/android/server/wifi/WifiShellCommand;->sRestrictedNetworkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    invoke-virtual {p0, v0}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    return-void
.end method

.method private synthetic lambda$onCommand$9()V
    .registers 4

    .line 1476
    iget-object v0, p0, Lcom/android/server/wifi/WifiShellCommand;->mConnectivityDiagnosticsManager:Landroid/net/ConnectivityDiagnosticsManager;

    sget-object v1, Lcom/android/server/wifi/WifiShellCommand;->sNetworkRequestForInternet:Landroid/net/NetworkRequest;

    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand;->mContext:Landroid/net/wifi/WifiContext;

    .line 1478
    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object p0

    sget-object v2, Lcom/android/server/wifi/WifiShellCommand;->sConnectivityDiagnosticsCallback:Landroid/net/ConnectivityDiagnosticsManager$ConnectivityDiagnosticsCallback;

    .line 1477
    invoke-virtual {v0, v1, p0, v2}, Landroid/net/ConnectivityDiagnosticsManager;->registerConnectivityDiagnosticsCallback(Landroid/net/NetworkRequest;Ljava/util/concurrent/Executor;Landroid/net/ConnectivityDiagnosticsManager$ConnectivityDiagnosticsCallback;)V

    return-void
.end method

.method private static synthetic lambda$printWifiNetworkSuggestions$31(Landroid/net/wifi/SecurityParams;)Ljava/lang/String;
    .registers 3

    .line 4760
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4761
    invoke-virtual {p0}, Landroid/net/wifi/SecurityParams;->getSecurityType()I

    move-result v1

    .line 4760
    invoke-static {v1}, Landroid/net/wifi/WifiConfiguration;->getSecurityTypeName(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4762
    invoke-virtual {p0}, Landroid/net/wifi/SecurityParams;->isAddedByAutoUpgrade()Z

    move-result p0

    if-eqz p0, :cond_19

    const-string p0, "^"

    goto :goto_1b

    :cond_19
    const-string p0, ""

    :goto_1b
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$printWifiNetworkSuggestions$32(Landroid/net/wifi/SecurityParams;)Ljava/lang/String;
    .registers 3

    .line 4773
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4774
    invoke-virtual {p0}, Landroid/net/wifi/SecurityParams;->getSecurityType()I

    move-result v1

    .line 4773
    invoke-static {v1}, Landroid/net/wifi/WifiConfiguration;->getSecurityTypeName(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4775
    invoke-virtual {p0}, Landroid/net/wifi/SecurityParams;->isAddedByAutoUpgrade()Z

    move-result p0

    if-eqz p0, :cond_19

    const-string p0, "^"

    goto :goto_1b

    :cond_19
    const-string p0, ""

    :goto_1b
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$sendLinkProbe$30(Ljava/util/concurrent/ArrayBlockingQueue;)V
    .registers 4

    .line 3932
    iget-object v0, p0, Lcom/android/server/wifi/WifiShellCommand;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/WifiShellCommand$22;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/WifiShellCommand$22;-><init>(Lcom/android/server/wifi/WifiShellCommand;Ljava/util/concurrent/ArrayBlockingQueue;)V

    const/4 p0, -0x1

    invoke-interface {v0, v1, p0}, Lcom/android/server/wifi/ClientMode;->probeLink(Lcom/android/server/wifi/ClientMode$LinkProbeCallback;I)V

    return-void
.end method

.method private onHelpNonPrivileged(Ljava/io/PrintWriter;)V
    .registers 18

    move-object/from16 v0, p1

    .line 4078
    const-string v1, "  get-country-code"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4079
    const-string v1, "    Gets country code as a two-letter string"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4080
    const-string v1, "  set-wifi-enabled enabled|disabled"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4081
    const-string v1, "    Enables/disables Wifi on this device."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4082
    const-string v1, "  set-scan-always-available enabled|disabled"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4083
    const-string v1, "    Sets whether scanning should be available even when wifi is off."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4084
    const-string v1, "  connect-network <ssid> open|owe|wpa2|wpa3|wep [<passphrase>] [-x] [-m] [-d] [-b <bssid>] [-r auto|none|persistent|non_persistent]"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4086
    const-string v1, "    Connect to a network with provided params and add to saved networks list"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4087
    const-string v1, "    <ssid> - SSID of the network"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4088
    const-string v2, "    open|owe|wpa2|wpa3|wep - Security type of the network."

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4089
    const-string v3, "        - Use \'open\' or \'owe\' for networks with no passphrase"

    invoke-virtual {v0, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4090
    const-string v4, "           - \'open\' - Open networks (Most prevalent)"

    invoke-virtual {v0, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4091
    const-string v5, "           - \'owe\' - Enhanced open networks"

    invoke-virtual {v0, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4092
    const-string v6, "        - Use \'wpa2\' or \'wpa3\' or \'wep\' for networks with passphrase"

    invoke-virtual {v0, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4093
    const-string v6, "           - \'wpa2\' - WPA-2 PSK networks (Most prevalent)"

    invoke-virtual {v0, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4094
    const-string v7, "           - \'wpa3\' - WPA-3 PSK networks"

    invoke-virtual {v0, v7}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4095
    const-string v8, "           - \'wep\'  - WEP network. Passphrase should be bytes in hex or encoded into String using UTF-8"

    invoke-virtual {v0, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4097
    const-string v9, "    -x - Specifies the SSID as hex digits instead of plain text"

    invoke-virtual {v0, v9}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4098
    const-string v10, "    -m - Mark the network metered."

    invoke-virtual {v0, v10}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4099
    const-string v11, "    -d - Mark the network autojoin disabled."

    invoke-virtual {v0, v11}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4100
    const-string v12, "    -h - Mark the network hidden."

    invoke-virtual {v0, v12}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4101
    const-string v13, "    -p - Mark the network private (not shared)."

    invoke-virtual {v0, v13}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4102
    const-string v14, "    -b <bssid> - Set specific BSSID."

    invoke-virtual {v0, v14}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4103
    const-string v15, "    -r auto|none|persistent|non_persistent - MAC randomization scheme for the network"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    move-object/from16 p0, v15

    .line 4105
    const-string v15, "  add-network <ssid> open|owe|wpa2|wpa3|wep [<passphrase>] [-x] [-m] [-d] [-b <bssid>] [-r auto|none|persistent|non_persistent]"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4107
    const-string v15, "    Add/update saved network with provided params"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4108
    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4109
    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4110
    invoke-virtual {v0, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4111
    invoke-virtual {v0, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4112
    invoke-virtual {v0, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4113
    const-string v2, "        - Use \'wpa2\' or \'wpa3\' for networks with passphrase"

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4114
    invoke-virtual {v0, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4115
    invoke-virtual {v0, v7}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4116
    invoke-virtual {v0, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4118
    invoke-virtual {v0, v9}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4119
    invoke-virtual {v0, v10}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4120
    invoke-virtual {v0, v11}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4121
    invoke-virtual {v0, v12}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4122
    invoke-virtual {v0, v13}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4123
    invoke-virtual {v0, v14}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    move-object/from16 v8, p0

    .line 4124
    invoke-virtual {v0, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4126
    const-string v8, "  list-scan-results"

    invoke-virtual {v0, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4127
    const-string v8, "    Lists the latest scan results"

    invoke-virtual {v0, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4128
    const-string v8, "  start-scan"

    invoke-virtual {v0, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4129
    const-string v8, "    Start a new scan"

    invoke-virtual {v0, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4130
    const-string v8, "  list-networks"

    invoke-virtual {v0, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4131
    const-string v8, "    Lists the saved networks"

    invoke-virtual {v0, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4132
    const-string v8, "  forget-network <networkId>"

    invoke-virtual {v0, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4133
    const-string v8, "    Remove the network mentioned by <networkId>"

    invoke-virtual {v0, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4134
    const-string v8, "        - Use list-networks to retrieve <networkId> for the network"

    invoke-virtual {v0, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4135
    const-string v8, "  status"

    invoke-virtual {v0, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4136
    const-string v8, "    Current wifi status"

    invoke-virtual {v0, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4137
    const-string v8, "  set-verbose-logging enabled|disabled [-l <verbose log level>]"

    invoke-virtual {v0, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4138
    const-string v8, "    Set the verbose logging enabled or disabled with log level"

    invoke-virtual {v0, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4139
    const-string v8, "      -l - verbose logging level"

    invoke-virtual {v0, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4140
    const-string v8, "           0 - verbose logging disabled"

    invoke-virtual {v0, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4141
    const-string v8, "           1 - verbose logging enabled"

    invoke-virtual {v0, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4142
    const-string v8, "           2 - verbose logging Show key mode"

    invoke-virtual {v0, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4143
    const-string v8, "           3 - verbose logging only for Wi-Fi Aware feature"

    invoke-virtual {v0, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4144
    const-string v8, "  is-verbose-logging"

    invoke-virtual {v0, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4145
    const-string v8, "    Check whether verbose logging enabled or disabled"

    invoke-virtual {v0, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4146
    const-string v8, "  start-restricting-auto-join-to-subscription-id subId"

    invoke-virtual {v0, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4147
    const-string v8, "    temporarily disable all wifi networks except merged carrier networks with the given subId"

    invoke-virtual {v0, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4149
    const-string v8, "  stop-restricting-auto-join-to-subscription-id"

    invoke-virtual {v0, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4150
    const-string v8, "    Undo the effects of start-restricting-auto-join-to-subscription-id"

    invoke-virtual {v0, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4152
    const-string v8, "  add-suggestion <ssid> open|owe|wpa2|wpa3 [<passphrase>] [-u] [-o] [-p] [-m]  [-s] [-d] [-b <bssid>] [-e] [-i] [-a <carrierId>] [-c <subscriptionId>]"

    invoke-virtual {v0, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4154
    const-string v8, "    Add a network suggestion with provided params"

    invoke-virtual {v0, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4155
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "    Use \'network-suggestions-set-user-approved "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v9, Lcom/android/server/wifi/WifiShellCommand;->SHELL_PACKAGE_NAME:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " yes\' to approve suggestions added via shell (Needs root access)"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4157
    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4158
    const-string v1, "    open|owe|wpa2|wpa3 - Security type of the network."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4159
    invoke-virtual {v0, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4160
    invoke-virtual {v0, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4161
    invoke-virtual {v0, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4162
    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4163
    invoke-virtual {v0, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4164
    invoke-virtual {v0, v7}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4165
    const-string v1, "    -u - Mark the suggestion untrusted."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4166
    const-string v1, "    -o - Mark the suggestion oem paid."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4167
    const-string v1, "    -p - Mark the suggestion oem private."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4168
    const-string v1, "    -m - Mark the suggestion metered."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4169
    invoke-virtual {v0, v12}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4170
    const-string v1, "    -s - Share the suggestion with user."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4171
    const-string v1, "    -d - Mark the suggestion autojoin disabled."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4172
    invoke-virtual {v0, v14}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4173
    const-string v1, "    -r - Enable non_persistent randomization (disabled by default)"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4174
    const-string v1, "    -a - Mark the suggestion carrier merged"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4175
    const-string v1, "    -c <carrierId> - set carrier Id"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4176
    const-string v1, "    -i <subscriptionId> - set subscription Id, if -a is used, this must be set"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4178
    const-string v1, "  remove-suggestion <ssid> [-l]"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4179
    const-string v1, "    Remove a network suggestion with provided SSID of the network"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4180
    const-string v1, "    -l - Remove suggestion with lingering, if not set will disconnect immediately "

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4182
    const-string v1, "  remove-all-suggestions"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4183
    const-string v1, "    Removes all suggestions added via shell"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4184
    const-string v1, "  list-suggestions"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4185
    const-string v1, "    Lists the suggested networks added via shell"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4186
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v1

    if-eqz v1, :cond_1ed

    .line 4187
    const-string v1, "  set-coex-cell-channels [lte|nr <bandNumber 1-261> <downlinkFreqKhz or UNKNOWN: -1> <downlinkBandwidthKhz or UNKNOWN: 0> <uplinkFreqKhz or UNKNOWN: -1> <uplinkBandwidthKhz or UNKNOWN: 0>] ..."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4196
    const-string v1, "    Sets a list of zero or more cell channels to use for coex calculations. Actual device reported cell channels will be ignored until reset-coex-cell-channels is called."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4199
    const-string v1, "  reset-coex-cell-channels"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4200
    const-string v1, "    Removes all cell channels set in set-coex-cell-channels and returns to listening on actual device reported cell channels"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4202
    const-string v1, "  get-coex-cell-channels"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4203
    const-string v1, "    Prints the cell channels being used for coex."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4205
    :cond_1ed
    const-string v1, "  set-connected-score <score>"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4206
    const-string v1, "    Set connected wifi network score (to choose between LTE & Wifi for default route)."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4208
    const-string v1, "    This turns off the active connected scorer (default or external)."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4209
    const-string v1, "    Only works while connected to a wifi network. This score will stay in effect until you call reset-connected-score or the device disconnects from the current network."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4212
    const-string v1, "    <score> - Integer score should be in the range of 0 - 60"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4213
    const-string v1, "  reset-connected-score"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4214
    const-string v1, "    Turns on the default connected scorer."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4215
    const-string v1, "    Note: Will clear any external scorer set."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4216
    const-string v1, "  pmksa-flush <networkId>"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4217
    const-string v1, "        - Flush the local PMKSA cache associated with the network id. Use list-networks to retrieve <networkId> for the network"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4219
    const-string v1, "  reload-resources"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4220
    const-string v1, "    Reset the WiFi resources cache which will cause them to be reloaded next time they are accessed. Necessary if overlays are manually modified."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4223
    const-string v1, "  launch-dialog-simple [-t <title>] [-m <message>] [-l <url> <url_start> <url_end>] [-i <label1> <content1> ... <labelN> <contentN>] [-y <positive_button_text>] [-n <negative_button_text>] [-x <neutral_button_text>] [-c <timeout_millis>]"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4232
    const-string v1, "    Launches a simple dialog and waits up to 15 seconds to print the response."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4234
    const-string v1, "    -t - Title"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4235
    const-string v2, "    -m - Message"

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4236
    const-string v3, "    -l - URL of the message, with the start and end index inside the message"

    invoke-virtual {v0, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4237
    const-string v4, "    -y - Positive Button Text"

    invoke-virtual {v0, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4238
    const-string v5, "    -n - Negative Button Text"

    invoke-virtual {v0, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4239
    const-string v6, "    -x - Neutral Button Text"

    invoke-virtual {v0, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4240
    const-string v6, "    -c - Optional timeout in milliseconds"

    invoke-virtual {v0, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4241
    const-string v7, "  launch-dialog-simple-legacy [-t <title>] [-m <message>] [-l <url> <url_start> <url_end>] [-y <positive_button_text>] [-n <negative_button_text>] [-x <neutral_button_text>] [-c <timeout_millis>]"

    invoke-virtual {v0, v7}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4244
    const-string v7, "    Launches a legacy dialog (i.e. on the system process) and waits up to 15 seconds to print the response."

    invoke-virtual {v0, v7}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4246
    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4247
    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4248
    invoke-virtual {v0, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4249
    invoke-virtual {v0, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4250
    invoke-virtual {v0, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4251
    const-string v1, "    -x - Neutral Button Text"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4252
    invoke-virtual {v0, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4253
    const-string v1, "  launch-dialog-p2p-invitation-sent <device_name> [-d <pin>] [-m <password>] [-i <display_id>]"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4255
    const-string v1, "    Launches a P2P Invitation Sent dialog."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4256
    const-string v1, "    <device_name> - Name of the device the invitation was sent to"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4257
    const-string v1, "    <pin> - PIN for the invited device to input"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4258
    const-string v1, "    <password> - Password for the invited device to input"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4259
    const-string v1, "  launch-dialog-p2p-invitation-received <device_name> [-p] [-k] [-d <pin>] [-m <password>] [-i <display_id>] [-c <timeout_millis>]"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4261
    const-string v1, "    Launches a P2P Invitation Received dialog and waits up to 15 seconds to print the response."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4263
    const-string v1, "    <device_name> - Name of the device sending the invitation"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4264
    const-string v1, "    -p - Show PIN input"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4265
    const-string v1, "    -k - Show Password input"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4266
    const-string v1, "    -d - Display PIN <pin>"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4267
    const-string v1, "    -m - Display Password <password>"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4268
    const-string v1, "    -i - Display ID"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4269
    invoke-virtual {v0, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4270
    const-string v1, "  query-interface <uid> <package_name> STA|AP|AWARE|DIRECT [-new]"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4271
    const-string v1, "    Query whether the specified could be created for the specified UID and package name, and if so - what other interfaces would be destroyed"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4274
    const-string v1, "    -new - query for a new interfaces (otherwise an existing interface is ok"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4275
    const-string v1, "  interface-priority-interactive-mode enable|disable|default"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4276
    const-string v1, "    Enable or disable asking the user when there\'s an interface priority conflict, |default| implies using the device default behavior."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4278
    const-string v1, "  set-one-shot-screen-on-delay-ms <delayMs>"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4279
    const-string v1, "    set the delay for the next screen-on connectivity scan in milliseconds."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4280
    const-string v1, "  set-network-selection-config <enabled|disabled> <enabled|disabled> -a <associated_network_selection_override>"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4282
    const-string v1, "    set whether sufficiency check is enabled for screen off case (first arg), and screen on case (second arg)"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4284
    const-string v1, "    -a - set as one of the int WifiNetworkSelectionConfig.ASSOCIATED_NETWORK_SELECTION_OVERRIDE_ values:"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4286
    const-string v1, "      0 - no override"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4287
    const-string v1, "      1 - override to enabled"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4288
    const-string v1, "      2 - override to disabled"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4289
    const-string v1, "  set-ipreach-disconnect enabled|disabled"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4290
    const-string v1, "    Sets whether CMD_IP_REACHABILITY_LOST events should trigger disconnects."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4291
    const-string v1, "  get-ipreach-disconnect"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4292
    const-string v1, "    Gets setting of CMD_IP_REACHABILITY_LOST events triggering disconnects."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4293
    const-string v1, "  take-bugreport"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4294
    const-string v1, "    take bugreport through betterBug. If it failed, take bugreport through bugreport manager."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4297
    const-string v1, "  get-allowed-channel [-b 1|6|7|8|15|16|31]"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4298
    const-string v1, "    get allowed channels in each operation mode from wifiManager if available. Otherwise, it returns from wifiScanner."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4301
    const-string v1, "    -b - set the band in which channels are allowed"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4302
    const-string v1, "       \'1\'  - band 2.4 GHz"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4303
    const-string v1, "       \'6\'  - band 5 GHz with DFS channels"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4304
    const-string v1, "       \'7\'  - band 2.4 and 5 GHz with DFS channels"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4305
    const-string v1, "       \'8\'  - band 6 GHz"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4306
    const-string v1, "       \'15\' - band 2.4, 5, and 6 GHz with DFS channels"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4307
    const-string v1, "       \'16\' - band 60 GHz"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4308
    const-string v1, "       \'31\' - band 2.4, 5, 6 and 60 GHz with DFS channels"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4309
    const-string v1, "  get-cached-scan-data"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4310
    const-string v1, "    Gets scan data cached by the firmware"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4311
    const-string v1, "  force-overlay-config-value bool|integer|string|integer-array|string-array <overlayName> enabled|disabled <configValue>"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4313
    const-string v1, "    Force overlay to a specified value."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4314
    const-string v1, "    bool|integer|string|integer-array|string-array - specified the type of the overlay"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4316
    const-string v1, "    <overlayName> - name of the overlay whose value is overridden."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4317
    const-string v1, "    enabled|disabled: enable the override or disable it and revert to using the built-in value."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4319
    const-string v1, "    <configValue> - override value of the overlay.Must match the overlay type"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4321
    const-string v1, "  get-overlay-config-values"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4322
    const-string v1, "    Get current overlay value in resource cache."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4323
    const-string v1, "  get-softap-supported-features"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4324
    const-string v1, "    Gets softap supported features. Will print \'wifi_softap_acs_supported\'"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4325
    const-string v1, "    and/or \'wifi_softap_wpa3_sae_supported\',"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4326
    const-string v1, "    and/or \'wifi_softap_bridged_ap_supported\',"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4327
    const-string v1, "    and/or \'wifi_softap_bridged_ap_with_sta_supported\',"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4328
    const-string v1, "    and/or \'wifi_softap_mlo_supported\',"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4329
    const-string v1, "    each on a separate line."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4330
    const-string v1, "  get-wifi-supported-features"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4331
    const-string v1, "    Gets the features supported by WifiManager"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4332
    const-string v1, "  get-carrier-network-offload <subId>"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4333
    const-string v1, "    Gets whether the carrier network offload is enabled or not for this subId"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4334
    const-string v1, "  list-interface-names"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4335
    const-string v1, "    Lists all available wifi interfaces names."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method private onHelpPrivileged(Ljava/io/PrintWriter;)V
    .registers 22

    move-object/from16 v0, p1

    .line 4339
    const-string v1, "  set-poll-rssi-interval-msecs <int> [<int>]"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4340
    const-string v1, "    Sets the interval between RSSI polls to the specified value(s), in milliseconds."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4342
    const-string v1, "    When only one value is specified, set the interval to that value. When two values are specified, set the regular (short) interval to the first value, and set the long interval to the second value. Note that the enabling/disabling of auto adjustment between the two intervals is handled by the respective flags. If the auto adjustment is disabled, it is equivalent to only specifying the first value, and then setting the interval to that value"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4348
    const-string v1, "  get-poll-rssi-interval-msecs"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4349
    const-string v1, "    Gets current interval between RSSI polls, in milliseconds."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4350
    const-string v1, "  force-hi-perf-mode enabled|disabled"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4351
    const-string v1, "    Sets whether hi-perf mode is forced or left for normal operation."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4352
    const-string v1, "  force-low-latency-mode enabled|disabled"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4353
    const-string v1, "    Sets whether low latency mode is forced or left for normal operation."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4354
    const-string v1, "  network-suggestions-set-user-approved <package name> yes|no"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4355
    const-string v1, "    Sets whether network suggestions from the app is approved or not."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4356
    const-string v1, "  network-suggestions-has-user-approved <package name>"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4357
    const-string v1, "    Queries whether network suggestions from the app is approved or not."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4358
    const-string v1, "  imsi-protection-exemption-set-user-approved-for-carrier <carrier id> yes|no"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4359
    const-string v1, "    Sets whether Imsi protection exemption for carrier is approved or not"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4360
    const-string v1, "  imsi-protection-exemption-has-user-approved-for-carrier <carrier id>"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4361
    const-string v1, "    Queries whether Imsi protection exemption for carrier is approved or not"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4362
    const-string v1, "  imsi-protection-exemption-clear-user-approved-for-carrier <carrier id>"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4363
    const-string v1, "    Clear the user choice on Imsi protection exemption for carrier"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4364
    const-string v1, "  network-requests-remove-user-approved-access-points <package name>"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4365
    const-string v1, "    Removes all user approved network requests for the app."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4366
    const-string v1, "  clear-user-disabled-networks"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4367
    const-string v1, "    Clears the user disabled networks list."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4368
    const-string v1, "  send-link-probe"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4369
    const-string v1, "    Manually triggers a link probe."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4370
    const-string v1, "  start-softap <ssid> (open|wpa2|wpa3|wpa3_transition|owe|owe_transition) <passphrase> [-b 2|5|6|any|bridged|bridged_2_5|bridged_2_6|bridged_5_6] [-x] [-w 20|40|80|160|320] [-f <int> [<int>]]"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4374
    const-string v1, "    Start softap with provided params"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4375
    const-string v1, "    Note that the shell command doesn\'t activate internet tethering. In some devices, internet sharing is possible when Wi-Fi STA is also enabled and isassociated to another AP with internet access."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4378
    const-string v1, "    <ssid> - SSID of the network"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4379
    const-string v2, "    open|wpa2|wpa3|wpa3_transition|owe|owe_transition - Security type of the network."

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4381
    const-string v3, "        - Use \'open\', \'owe\', \'owe_transition\' for networks with no passphrase"

    invoke-virtual {v0, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4382
    const-string v4, "        - Use \'wpa2\', \'wpa3\', \'wpa3_transition\' for networks with passphrase"

    invoke-virtual {v0, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4383
    const-string v5, "    -b 2|5|6|any|bridged|bridged_2_5|bridged_2_6|bridged_5_6 - select the preferred bands."

    invoke-virtual {v0, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4385
    const-string v6, "        - Use \'2\' to select 2.4GHz band as the preferred band"

    invoke-virtual {v0, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4386
    const-string v7, "        - Use \'5\' to select 5GHz band as the preferred band"

    invoke-virtual {v0, v7}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4387
    const-string v8, "        - Use \'6\' to select 6GHz band as the preferred band"

    invoke-virtual {v0, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4388
    const-string v9, "        - Use \'any\' to indicate no band preference"

    invoke-virtual {v0, v9}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4389
    const-string v10, "        - Use \'bridged\' to indicate bridged AP which enables APs on both 2.4G + 5G"

    invoke-virtual {v0, v10}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4391
    const-string v11, "        - Use \'bridged_2_5\' to indicate bridged AP which enables APs on both 2.4G + 5G"

    invoke-virtual {v0, v11}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4393
    const-string v12, "        - Use \'bridged_2_6\' to indicate bridged AP which enables APs on both 2.4G + 6G"

    invoke-virtual {v0, v12}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4395
    const-string v13, "        - Use \'bridged_5_6\' to indicate bridged AP which enables APs on both 5G + 6G"

    invoke-virtual {v0, v13}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4397
    const-string v14, "    Note: If the band option is not provided, 2.4GHz is the preferred band."

    invoke-virtual {v0, v14}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4398
    const-string v15, "          The exact channel is auto-selected by FW unless overridden by force-softap-channel command or \'-f <int> <int>\' option"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    move-object/from16 p0, v15

    .line 4400
    const-string v15, "    -f <int> <int> - force exact channel frequency for operation channel"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    move-object/from16 v16, v15

    .line 4401
    const-string v15, "    Note: -f <int> <int> - must be the last option"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    move-object/from16 v17, v15

    .line 4402
    const-string v15, "          For example:"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    move-object/from16 v18, v15

    .line 4403
    const-string v15, "          Use \'-f 2412\' to enable single Soft Ap on 2412"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    move-object/from16 v19, v15

    .line 4404
    const-string v15, "          Use \'-f 2412 5745\' to enable bridged dual Soft Ap on 2412 and 5745"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4405
    const-string v15, "    -x - Specifies the SSID as hex digits instead of plain text (T and above)"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4406
    const-string v15, "    -w 20|40|80|160|320 - select the maximum channel bandwidth (MHz)"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4407
    const-string v15, "  stop-softap"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4408
    const-string v15, "    Stop softap (hotspot)"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4409
    const-string v15, "  force-softap-band enabled <int> | disabled"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4410
    const-string v15, "    Forces soft AP band to 2|5|6"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4411
    const-string v15, "  force-softap-channel enabled <int> | disabled [-w <maxBandwidth>]"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4412
    const-string v15, "    Sets whether soft AP channel is forced to <int> MHz [-w <maxBandwidth>]"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4413
    const-string v15, "        -w 0|20|40|80|160|320 - select the maximum channel bandwidth (MHz)"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4414
    const-string v15, "         Note: If the bandwidth option is not provided or set to 0, framework will set the maximum bandwidth to auto, allowing HAL to select the bandwidth"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4416
    const-string v15, "    or left for normal   operation."

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4417
    const-string v15, "  force-country-code enabled <two-letter code> | disabled "

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4418
    const-string v15, "    Sets country code to <two-letter code> or left for normal value"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4419
    const-string v15, "    or \'00\' for forcing to world mode country code"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4420
    const-string v15, "  set-wifi-watchdog enabled|disabled"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4421
    const-string v15, "    Sets whether wifi watchdog should trigger recovery"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4422
    const-string v15, "  get-wifi-watchdog"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4423
    const-string v15, "    Gets setting of wifi watchdog trigger recovery."

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4424
    const-string v15, "  settings-reset"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4425
    const-string v15, "    Initiates wifi settings reset"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4426
    const-string v15, "  allow-root-to-get-local-only-cmm enabled|disabled"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4427
    const-string v15, "    sets whether the shell running as root could use the local-only secondary STA"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4429
    const-string v15, "  set-restricted-network-debug enabled|disabled"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4430
    const-string v15, "    If set to true, the current primary CMM\'s wifi connection will have      it\'s NET_CAPABILITY_NOT_RESTRICTED capability removed"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4432
    const-string v15, "  add-restricted-request"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4433
    const-string v15, "    Create a network request for a restricted network."

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4434
    const-string v15, "  remove-restricted-request"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4435
    const-string v15, "    remove the network request for a restricted network created with      add-restricted-request."

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4437
    const-string v15, "  add-connectivity-diagnostic-callback"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4438
    const-string v15, "    register a connectivity diagnostic callback"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4439
    const-string v15, "  remove-connectivity-diagnostic-callback"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4440
    const-string v15, "    remove the registered connectivity diagnostic callback"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4441
    const-string v15, "  add-request [-g] [-i] [-n] [-s] <ssid> open|owe|wpa2|wpa3 [<passphrase>] [-b <bssid>] [-d <band=2|5|6|60>]"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4443
    const-string v15, "    Add a network request with provided params"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4444
    const-string v15, "    Use \'network-requests-set-user-approved android yes\' to pre-approve requests added via rooted shell (Not persisted)"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4446
    const-string v15, "    -g - Marks the following SSID as a glob pattern"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4447
    const-string v15, "    <ssid> - SSID of the network, or glob pattern if -g is present"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4448
    const-string v15, "    open|owe|wpa2|wpa3 - Security type of the network."

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4449
    const-string v15, "        - Use \'open\' or \'owe\' for networks with no passphrase"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4450
    const-string v15, "           - \'open\' - Open networks (Most prevalent)"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4451
    const-string v15, "           - \'owe\' - Enhanced open networks"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4452
    const-string v15, "        - Use \'wpa2\' or \'wpa3\' for networks with passphrase"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4453
    const-string v15, "           - \'wpa2\' - WPA-2 PSK networks (Most prevalent)"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4454
    const-string v15, "           - \'wpa3\' - WPA-3 PSK networks"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4455
    const-string v15, "    -b <bssid> - Set specific BSSID."

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4456
    const-string v15, "    -i Set internet capability."

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4457
    const-string v15, "    -d Specify the band of access point: 2, 5, 6, or 60"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4458
    const-string v15, "    -s No SSID provided, to be chosen by network selection."

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4459
    const-string v15, "    -n - Prevent auto-selection of BSSID and force it to be null so that the request matches all BSSIDs."

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4461
    const-string v15, "  remove-request <ssid>"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4462
    const-string v15, "    Remove a network request with provided SSID of the network"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4463
    const-string v15, "  remove-all-requests"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4464
    const-string v15, "    Removes all active requests added via shell"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4465
    const-string v15, "  list-requests"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4466
    const-string v15, "    Lists the requested networks added via shell"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4467
    const-string v15, "  network-requests-set-user-approved <package name> yes|no"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4468
    const-string v15, "    Sets whether network requests from the app is approved or not."

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4469
    const-string v15, "    Note: Only 1 such app can be approved from the shell at a time"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4470
    const-string v15, "  network-requests-has-user-approved <package name>"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4471
    const-string v15, "    Queries whether network requests from the app is approved or not."

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4472
    const-string v15, "    Note: This only returns whether the app was set via the \'network-requests-set-user-approved\' shell command"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4474
    const-string v15, "  list-all-suggestions"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4475
    const-string v15, "    Lists all suggested networks on this device"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4476
    const-string v15, "  list-suggestions-from-app <package name>"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4477
    const-string v15, "    Lists the suggested networks from the app"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4478
    const-string v15, "  clear-all-suggestions"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4479
    const-string v15, "    Clear all suggestions added into this device"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4480
    const-string v15, "  set-emergency-callback-mode enabled|disabled"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4481
    const-string v15, "    Sets whether Emergency Callback Mode (ECBM) is enabled."

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4482
    const-string v15, "    Equivalent to receiving the TelephonyManager.ACTION_EMERGENCY_CALLBACK_MODE_CHANGED broadcast."

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4484
    const-string v15, "  set-emergency-call-state enabled|disabled"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4485
    const-string v15, "    Sets whether we are in the middle of an emergency call."

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4486
    const-string v15, "Equivalent to receiving the TelephonyManager.ACTION_EMERGENCY_CALL_STATE_CHANGED broadcast."

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4488
    const-string v15, "  set-emergency-scan-request enabled|disabled"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4489
    const-string v15, "    Sets whether there is a emergency scan request in progress."

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4490
    const-string v15, "  network-suggestions-set-as-carrier-provider <packageName> yes|no"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4491
    const-string v15, "    Set the <packageName> work as carrier provider or not."

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4492
    const-string v15, "  is-network-suggestions-set-as-carrier-provider <packageName>"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4493
    const-string v15, "    Queries whether the <packageName> is working as carrier provider or not."

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4494
    const-string v15, "  remove-app-from-suggestion_database <packageName>"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4495
    const-string v15, "    Remove <packageName> from the suggestion database, all suggestions and user approval will be deleted, it is the same as uninstalling this app."

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4497
    const-string v15, "  trigger-recovery"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4498
    const-string v15, "    Trigger Wi-Fi subsystem restart."

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4499
    const-string v15, "  start-faking-scans"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4500
    const-string v15, "    Start faking scan results into the framework (configured with \'add-fake-scan\'), stop with \'stop-faking-scans\'."

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4502
    const-string v15, "  stop-faking-scans"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4503
    const-string v15, "    Stop faking scan results - started with \'start-faking-scans\'."

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4504
    const-string v15, "  add-fake-scan [-x] <ssid> <bssid> <capabilities> <frequency> <dbm>"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4505
    const-string v15, "    Add a fake scan result to be used when enabled via `start-faking-scans\'."

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4506
    const-string v15, "    Example WPA2: add-fake-scan fakeWpa2 80:01:02:03:04:05 \"[WPA2-PSK-CCMP][RSN-PSK-CCMP][ESS]\" 2412 -55"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4508
    const-string v15, "    Example WPA3: add-fake-scan fakeWpa3 80:01:02:03:04:06 \"[RSN-SAE+FT/SAE-CCMP][ESS]\" 2412 -55"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4510
    const-string v15, "    Example Open: add-fake-scan fakeOpen 80:01:02:03:04:07 \"[ESS]\" 2412 -55"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4512
    const-string v15, "    Example OWE: add-fake-scan fakeOwe 80:01:02:03:04:08 \"[RSN-OWE-CCMP]\" 2412 -55"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4514
    const-string v15, "    Example WPA2/WPA3 transition mode: add-fake-scan fakeWpa2t3 80:01:02:03:04:09 \"[WPA2-PSK-CCMP][RSN-PSK+SAE-CCMP][ESS][MFPC]\" 2412 -55"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4517
    const-string v15, "    Example Open/OWE transition mode: add-fake-scan fakeOpenOwe 80:01:02:03:04:0A \"[RSN-OWE_TRANSITION-CCMP][ESS]\" 2412 -55"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4520
    const-string v15, "    Example Passpoint: add-fake-scan fakePasspoint 80:01:02:03:04:0B \"[WPA2-EAP/SHA1-CCMP][RSN-EAP/SHA1-CCMP][ESS][MFPR][MFPC][PASSPOINT]\" 2412 -55"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4524
    const-string v15, "    -x - Specifies the SSID as hex digits instead of plain text"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4525
    const-string v15, "  reset-fake-scans"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4526
    const-string v15, "    Resets all fake scan results added by \'add-fake-scan\'."

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4527
    const-string v15, "  enable-scanning enabled|disabled [-h]"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4528
    const-string v15, "    Sets whether all scanning should be enabled or disabled"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4529
    const-string v15, "    -h - Enable scanning for hidden networks."

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4530
    const-string v15, "  set-passpoint-enabled enabled|disabled"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4531
    const-string v15, "    Sets whether Passpoint should be enabled or disabled"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4532
    const-string v15, "  start-lohs <ssid> (open|wpa2|wpa3|wpa3_transition|owe|owe_transition) <passphrase> [-b 2|5|6|any|bridged|bridged_2_5|bridged_2_6|bridged_5_6] [-x] [-w 20|40|80|160|320] [-f <int> [<int>]])"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4536
    const-string v15, "    Start local only softap (hotspot) with provided params"

    invoke-virtual {v0, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4537
    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4538
    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4540
    invoke-virtual {v0, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4541
    invoke-virtual {v0, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4542
    invoke-virtual {v0, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4544
    invoke-virtual {v0, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4545
    invoke-virtual {v0, v7}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4546
    invoke-virtual {v0, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4547
    invoke-virtual {v0, v9}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4548
    invoke-virtual {v0, v10}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4550
    invoke-virtual {v0, v11}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4552
    invoke-virtual {v0, v12}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4554
    invoke-virtual {v0, v13}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4556
    invoke-virtual {v0, v14}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    move-object/from16 v1, p0

    .line 4557
    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    move-object/from16 v1, v16

    .line 4559
    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    move-object/from16 v1, v17

    .line 4560
    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    move-object/from16 v1, v18

    .line 4561
    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    move-object/from16 v1, v19

    .line 4562
    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4563
    const-string v1, "          Use \'-f 2412 5745\' to enable bridged dual lohs on 2412 and 5745"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4564
    const-string v1, "    -x - Specifies the SSID as hex digits instead of plain text (T and above)"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4565
    const-string v1, "    -w 20|40|80|160|320 - select the maximum bandwidth (MHz)"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4566
    const-string v1, "  stop-softap"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4567
    const-string v1, "    Stop softap (hotspot)"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4568
    invoke-virtual {v0, v14}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4569
    const-string v1, "  stop-lohs"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4570
    const-string v1, "    Stop local only softap (hotspot)"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4571
    const-string v1, "  set-multi-internet-mode 0|1|2"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4572
    const-string v1, "    Sets Multi Internet use case mode. 0-disabled 1-dbs 2-multi ap"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4573
    const-string v1, "  set-pno-request <ssid> [-f <frequency>]"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4574
    const-string v1, "    Requests to include a non-quoted UTF-8 SSID in PNO scans"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4575
    const-string v1, "  clear-pno-request"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4576
    const-string v1, "    Clear the PNO scan request."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4577
    const-string v1, "  set-pno-scan enabled|disabled"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4578
    const-string v1, "    Set the PNO scan enabled or disabled."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4579
    const-string v1, "  start-dpp-enrollee-responder [-i <info>] [-c <curve>]"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4580
    const-string v1, "    Start DPP Enrollee responder mode."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4581
    const-string v1, "    -i - Device Info to be used in DPP Bootstrapping URI"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4582
    const-string v1, "    -c - Cryptography Curve integer 1:p256v1, 2:s384r1, etc"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4583
    const-string v1, "  start-dpp-configurator-initiator <networkId> <netRole> <enrolleeURI>"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4584
    const-string v1, "    Start DPP Configurator Initiator mode."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4585
    const-string v1, "    netRole - 0: STA, 1: AP"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4586
    const-string v1, "    enrolleeURI - Bootstrapping URI received from Enrollee"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4587
    const-string v1, "  stop-dpp"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4588
    const-string v1, "    Stop DPP session."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4589
    const-string v1, "  set-ssid-charset <locale_language> <charset_name>"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4590
    const-string v1, "    Sets the SSID translation charset for the given locale language."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4591
    const-string v1, "    Example: set-ssid-charset zh GBK"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4592
    const-string v1, "  clear-ssid-charsets"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4593
    const-string v1, "    Clears the SSID translation charsets set in set-ssid-charset."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4594
    const-string v1, "  get-last-caller-info api_type"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4595
    const-string v1, "    Get the last caller information for a WifiManager.ApiType"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4596
    const-string v1, "  trigger-afc-location-update <longitude> <latitude> <height>"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4597
    const-string v1, "    Passes in longitude, latitude, and height values as arguments of type double for a fake location update to trigger framework logic to query the AFC server. The longitude and latitude pair is in decimal degrees and the height is the altitude in meters. The server URL needs to have been previously set with the configure-afc-server shell command."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4602
    const-string v1, "    Example: trigger-afc-location-update 37.425056 -122.984157 3.043"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4603
    const-string v1, "  set-afc-channel-allowance -e <secs_until_expiry> [-f <low_freq>,<high_freq>,<psd>:...|none] [-c <operating_class>,<channel_cfi>,<max_eirp>:...|none]"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4605
    const-string v1, "    Sets the allowed AFC channels and frequencies."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4606
    const-string v1, "    -e - Seconds until the availability expires."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4607
    const-string v1, "    -f - Colon-separated list of available frequency info."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4608
    const-string v1, "      Note: each frequency should contain 3 comma separated values, where the first is the low frequency (MHz), the second the high frequency (MHz), the third the max PSD (dBm per MHz). To set an empty frequency list, enter \"none\" in place of the list of allowed frequencies."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4612
    const-string v1, "    -c - Colon-separated list of available channel info."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4613
    const-string v1, "      Note: each channel should contain 3 comma separated values, where the first is the global operating class, the second the channel CFI, the third the max EIRP in dBm. To set an empty channel list, enter \"none\" in place of the list of allowed channels."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4617
    const-string v1, "    Example: set-afc-channel-allowance -e 30 -c none -f 5925,6020,23:6020,6050,1"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4619
    const-string v1, "  configure-afc-server <url> [-r [<request property key> <request property value>] ...]"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4621
    const-string v1, "    Sets the server URL and request properties for the HTTP request which the AFC Client will query."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4623
    const-string v1, "    -r - HTTP header fields that come in pairs of key and value which are added to the HTTP request. Must be an even number of arguments. If there is no -r option provided or no arguments provided after the -r option, then set the request properties to none in the request."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4627
    const-string v1, "    Example: configure-afc-server https://testURL -r key1 value1 key2 value2"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4628
    const-string v1, "  set-ssid-roaming-mode <ssid> none|normal|aggressive [-x]"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4629
    const-string v1, "    Sets the roaming mode for the given SSID."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4630
    const-string v1, "    -x - Specifies the SSID as hex digits instead of plain text."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4631
    const-string v1, "    Example: set-ssid-roaming-mode test_ssid aggressive"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4632
    const-string v1, "  set-scan-throttling-enabled enabled|disabled"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4633
    const-string v1, "    Set wifi scan throttling for 3P apps enabled or disabled."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4634
    const-string v1, "  aware-attach"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4635
    const-string v1, "    enable Wi-Fi Aware"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4636
    const-string v1, "  aware-publish <service name> <solicited publish=yes|no> <security enabled=yes|no><pairing enabled=yes|no> <bootstrapping methods> <pairing password>"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4639
    const-string v1, "    Start Aware publish "

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4640
    const-string v1, "    <service name> - Name of the service, should be the same as subscribe"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4641
    const-string v1, "    <solicited publish> - use solicited publish or unsolicited publish"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4642
    const-string v1, "    <security enabled> - enable security or not"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4643
    const-string v1, "    <pairing enabled> - enable security or not"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4644
    const-string v1, "    <bootstrapping methods> - bootstrapping method for pairing"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4645
    const-string v1, "    <pairing password> - password used for pairing"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4646
    const-string v2, "  aware-subscribe <service name> <active subscriber=yes|no> <pairing enabled=yes|no> <bootstrapping methods> <pairing password>"

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4648
    const-string v2, "    Start Aware subscribe "

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4649
    const-string v2, "    <service name> - Name of the service, should be the same as subscribe"

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4650
    const-string v2, "    <active subscriber> - use active subscriber or passive subscriber"

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4651
    const-string v2, "    <pairing enabled> - enable security or not"

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4652
    const-string v2, "    <bootstrapping methods> - bootstrapping method for pairing"

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4653
    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4654
    const-string v2, "  aware-stop-publish-subscribe"

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4655
    const-string v2, "    stop current publish/subscribe session"

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4656
    const-string v2, "  aware-initiate-pairing-request <pairing password>"

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4657
    const-string v2, "    initiate pairing request to publisher, should be called from subscriber"

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4658
    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4659
    const-string v1, "  aware-request-network <datapath password>"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4660
    const-string v1, "    request a datapath to the discovered peer"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4661
    const-string v1, "    <datapath password> - password used for datapath"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4662
    const-string v1, "  aware-teardown"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4663
    const-string v1, "    disable the Wi-Fi Aware"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4664
    const-string v1, "  aware-clean-paired-device"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4665
    const-string v1, "    Cleared all paired devices"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4666
    const-string v1, "  get-device-wiphy-capabilities <interface>"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4667
    const-string v1, "    Gets the device wiphy capabilities of the interface."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4668
    const-string v1, "    -n Force use nl80211 implementation."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4669
    const-string v2, "  get-max-scan-ssids <interface>"

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4670
    const-string v2, "    Gets the max scan ssids of the interface."

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4671
    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4672
    const-string v2, "  get-interfaces"

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4673
    const-string v2, "    Lists all interfaces."

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4674
    const-string v2, "  setup-client-interface <interface>"

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4675
    const-string v2, "    For debugging. Sets up an interface via Nl80211Native.setupInterfaceForClientMode and outputs to logcat whenever scan results are received."

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4678
    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4679
    const-string v2, "  teardown-client-interface <interface>"

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4680
    const-string v2, "    For debugging. Tears down an interface via Nl80211Native.teardownClientInterface"

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4682
    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4683
    const-string v1, "  dump-native-scans <iface-name>"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4684
    const-string v1, "    For debugging. Dumps the result of Nl80211Native.getScanResults"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4685
    const-string v1, "    -n Use direct nl80211 implementation instead of wificond."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4686
    const-string v2, "  get-nl80211-channels-mhz 2|5|dbs|6|60"

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4687
    const-string v2, "    For debugging. Dumps the result of Nl80211Native.getChannelsMhzForBand"

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4688
    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4689
    const-string v2, "  stop-nl80211-scan <iface>"

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4690
    const-string v2, "    For debugging. Aborts an ongoing scan via Nl80211Native.abortScan."

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4691
    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4692
    const-string v2, "  start-nl80211-scan <iface> [-t <type>] [-h <ssid1>...] [-r] [-v <hex>] [-f <freq1>...]"

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4694
    const-string v2, "    Trigger a scan using Nl80211Native."

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4695
    const-string v2, "    <iface>: The interface to scan on."

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4696
    const-string v2, "    -t <type>: Scan type. One of high_accuracy, low_power, low_latency. Defaults to high_accuracy."

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4698
    const-string v2, "    -h <ssid...>: A list of hidden SSIDs to scan for."

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4699
    const-string v2, "    -r: Enable 6GHz Reduced Neighbor Report."

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4700
    const-string v2, "    -v <hex>: Vendor IE hex data."

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4701
    const-string v2, "  start-nl80211-pno-scan -i <iface> -v <interval> -k <iterations> -m <multiplier> -2 <min2g_rssi> -5 <min5g_rssi> [-n] [-p <ssid> [hidden] [<freq1> <freq2>...]]..."

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4704
    const-string v2, "    Start a PNO scan using Nl80211Native."

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4705
    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4706
    const-string v2, "    -i <iface>: The interface to scan on."

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4707
    const-string v2, "    -v <interval>: Fast scan interval in milliseconds."

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4708
    const-string v2, "    -k <iterations>: Number of fast scan iterations."

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4709
    const-string v2, "    -m <multiplier>: Multiplier for the final interval."

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4710
    const-string v2, "    -2 <min2g_rssi>: Minimum 2.4GHz RSSI in dBm."

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4711
    const-string v2, "    -5 <min5g_rssi>: Minimum 5GHz RSSI in dBm."

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4712
    const-string v2, "    -p <ssid> [hidden] [<freq>...]: A PNO network to scan for."

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4713
    const-string v2, "        <ssid>: SSID of the network."

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4714
    const-string v2, "        [hidden]: Optional flag to indicate a hidden network."

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4715
    const-string v2, "        [<freq>...]: Optional list of frequencies to scan for this network."

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4716
    const-string v2, "  stop-nl80211-pno-scan <iface>"

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4717
    const-string v2, "    Stops an ongoing PNO scan via Nl80211Native.stopPnoScan."

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4718
    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4719
    const-string v2, "  register-nl80211-ap-callback <iface> [-n]"

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4720
    const-string v2, "    Sets up an AP interface and registers a callback to listen for AP events."

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4721
    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4722
    const-string v2, "  register-nl80211-cc-listener [-n]"

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4723
    const-string v2, "    Registers an Nl80211Native country code changed listener and continuously outputs listener events."

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4725
    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4726
    const-string v2, "  nl80211-signal-poll <iface> [-n]"

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4727
    const-string v2, "    Prints out the result of Nl80211Native.signalPoll on the given interface."

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4728
    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method private printStatus(Ljava/io/PrintWriter;)V
    .registers 6

    .line 4047
    iget-object v0, p0, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiServiceImpl;->getWifiEnabledState()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    if-eqz v0, :cond_11

    .line 4048
    const-string v1, "enabled"

    goto :goto_13

    :cond_11
    const-string v1, "disabled"

    :goto_13
    const-string v2, "Wifi is "

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4050
    iget-object v1, p0, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiServiceImpl;->isScanAlwaysAvailable()Z

    move-result v1

    if-eqz v1, :cond_27

    .line 4051
    const-string v1, "always available"

    goto :goto_29

    :cond_27
    const-string v1, "only available when wifi is enabled"

    :goto_29
    const-string v2, "Wifi scanning is "

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 4049
    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    if-nez v0, :cond_35

    goto :goto_a5

    .line 4055
    :cond_35
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    if-eqz v0, :cond_4d

    .line 4058
    const-string v0, "==== Primary ClientModeManager instance ===="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4059
    iget-object v0, p0, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    sget-object v1, Lcom/android/server/wifi/WifiShellCommand;->SHELL_PACKAGE_NAME:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiServiceImpl;->getConnectionInfo(Ljava/lang/String;Ljava/lang/String;)Landroid/net/wifi/WifiInfo;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WifiShellCommand;->printWifiInfo(Ljava/io/PrintWriter;Landroid/net/wifi/WifiInfo;)V

    return-void

    .line 4062
    :cond_4d
    iget-object v0, p0, Lcom/android/server/wifi/WifiShellCommand;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->getClientModeManagers()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_57
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_a5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/ClientModeManager;

    .line 4063
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "==== ClientModeManager instance: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " ===="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4064
    invoke-interface {v1}, Lcom/android/server/wifi/ClientMode;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v2

    .line 4065
    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/WifiShellCommand;->printWifiInfo(Ljava/io/PrintWriter;Landroid/net/wifi/WifiInfo;)V

    .line 4066
    invoke-virtual {v2}, Landroid/net/wifi/WifiInfo;->getSupplicantState()Landroid/net/wifi/SupplicantState;

    move-result-object v2

    sget-object v3, Landroid/net/wifi/SupplicantState;->COMPLETED:Landroid/net/wifi/SupplicantState;

    if-eq v2, v3, :cond_89

    goto :goto_57

    .line 4069
    :cond_89
    invoke-interface {v1}, Lcom/android/server/wifi/ClientMode;->getCurrentNetwork()Landroid/net/Network;

    move-result-object v1

    .line 4070
    iget-object v2, p0, Lcom/android/server/wifi/WifiShellCommand;->mConnectivityManager:Landroid/net/ConnectivityManager;

    .line 4071
    invoke-virtual {v2, v1}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v1

    .line 4072
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "NetworkCapabilities: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_57

    :cond_a5
    :goto_a5
    return-void
.end method

.method private printWifiInfo(Ljava/io/PrintWriter;Landroid/net/wifi/WifiInfo;)V
    .registers 5

    .line 4029
    invoke-virtual {p2}, Landroid/net/wifi/WifiInfo;->getSupplicantState()Landroid/net/wifi/SupplicantState;

    move-result-object p0

    sget-object v0, Landroid/net/wifi/SupplicantState;->COMPLETED:Landroid/net/wifi/SupplicantState;

    if-eq p0, v0, :cond_e

    .line 4030
    const-string p0, "Wifi is not connected"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    .line 4033
    :cond_e
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Wifi is connected to "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4034
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "WifiInfo: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4036
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "successfulTxPackets: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v0, p2, Landroid/net/wifi/WifiInfo;->txSuccess:J

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4037
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "successfulTxPacketsPerSecond: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/net/wifi/WifiInfo;->getSuccessfulTxPacketsPerSecond()D

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4038
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "retriedTxPackets: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v0, p2, Landroid/net/wifi/WifiInfo;->txRetries:J

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4039
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "retriedTxPacketsPerSecond: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/net/wifi/WifiInfo;->getRetriedTxPacketsPerSecond()D

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4040
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "lostTxPackets: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v0, p2, Landroid/net/wifi/WifiInfo;->txBad:J

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4041
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "lostTxPacketsPerSecond: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/net/wifi/WifiInfo;->getLostTxPacketsPerSecond()D

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4042
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "successfulRxPackets: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v0, p2, Landroid/net/wifi/WifiInfo;->rxSuccess:J

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4043
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "successfulRxPacketsPerSecond: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/net/wifi/WifiInfo;->getSuccessfulRxPacketsPerSecond()D

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method private printWifiNetworkSuggestions(Ljava/io/PrintWriter;Ljava/util/Collection;)V
    .registers 8

    if-eqz p2, :cond_d3

    .line 4746
    invoke-interface {p2}, Ljava/util/Collection;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_a

    goto/16 :goto_d3

    .line 4749
    :cond_a
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result p0

    const-string v0, "/"

    const-string v1, "CarrierId"

    const-string v2, "Security type(s)"

    const-string v3, "SSID"

    if-eqz p0, :cond_7a

    .line 4755
    const-string p0, "SubId"

    filled-new-array {v3, v2, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "%-24s %-24s %-12s %-12s"

    invoke-static {v1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4756
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_d2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/wifi/WifiNetworkSuggestion;

    .line 4758
    invoke-virtual {p2}, Landroid/net/wifi/WifiNetworkSuggestion;->getWifiConfiguration()Landroid/net/wifi/WifiConfiguration;

    move-result-object v2

    iget-object v2, v2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-static {v2}, Landroid/net/wifi/WifiInfo;->sanitizeSsid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 4759
    invoke-virtual {p2}, Landroid/net/wifi/WifiNetworkSuggestion;->getWifiConfiguration()Landroid/net/wifi/WifiConfiguration;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration;->getSecurityParamsList()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v3

    new-instance v4, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda30;

    invoke-direct {v4}, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda30;-><init>()V

    .line 4760
    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v3

    .line 4763
    invoke-static {v0}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v3

    .line 4764
    invoke-virtual {p2}, Landroid/net/wifi/WifiNetworkSuggestion;->getCarrierId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p2}, Landroid/net/wifi/WifiNetworkSuggestion;->getSubscriptionId()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {v2, v3, v4, p2}, [Ljava/lang/Object;

    move-result-object p2

    .line 4757
    invoke-static {v1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_2b

    .line 4768
    :cond_7a
    filled-new-array {v3, v2, v1}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "%-24s %-24s %-12s"

    invoke-static {v1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4769
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_8b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_d2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/wifi/WifiNetworkSuggestion;

    .line 4771
    invoke-virtual {p2}, Landroid/net/wifi/WifiNetworkSuggestion;->getWifiConfiguration()Landroid/net/wifi/WifiConfiguration;

    move-result-object v2

    iget-object v2, v2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-static {v2}, Landroid/net/wifi/WifiInfo;->sanitizeSsid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 4772
    invoke-virtual {p2}, Landroid/net/wifi/WifiNetworkSuggestion;->getWifiConfiguration()Landroid/net/wifi/WifiConfiguration;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration;->getSecurityParamsList()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v3

    new-instance v4, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda31;

    invoke-direct {v4}, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda31;-><init>()V

    .line 4773
    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v3

    .line 4776
    invoke-static {v0}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v3

    .line 4777
    invoke-virtual {p2}, Landroid/net/wifi/WifiNetworkSuggestion;->getCarrierId()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {v2, v3, p2}, [Ljava/lang/Object;

    move-result-object p2

    .line 4770
    invoke-static {v1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_8b

    :cond_d2
    return-void

    .line 4747
    :cond_d3
    :goto_d3
    const-string p0, "No suggestions on this device"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method private sendLinkProbe(Ljava/io/PrintWriter;)I
    .registers 5

    .line 3930
    new-instance v0, Ljava/util/concurrent/ArrayBlockingQueue;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    .line 3931
    iget-object v1, p0, Lcom/android/server/wifi/WifiShellCommand;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v2, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda34;

    invoke-direct {v2, p0, v0}, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda34;-><init>(Lcom/android/server/wifi/WifiShellCommand;Ljava/util/concurrent/ArrayBlockingQueue;)V

    const-string p0, "ShellCommand#sendLinkProbe"

    invoke-virtual {v1, v2, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    const-wide/16 v1, 0x7d0

    .line 3946
    sget-object p0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, p0}, Ljava/util/concurrent/ArrayBlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-nez p0, :cond_24

    .line 3948
    const-string p0, "Link probe timed out"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_27

    .line 3950
    :cond_24
    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :goto_27
    const/4 p0, 0x0

    return p0
.end method

.method private waitForWifiEnabled(Z)V
    .registers 6

    .line 4006
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 4007
    new-instance v1, Lcom/android/server/wifi/WifiShellCommand$23;

    invoke-direct {v1, p0, p1, v0}, Lcom/android/server/wifi/WifiShellCommand$23;-><init>(Lcom/android/server/wifi/WifiShellCommand;ZLjava/util/concurrent/CountDownLatch;)V

    .line 4020
    new-instance v2, Landroid/content/IntentFilter;

    invoke-direct {v2}, Landroid/content/IntentFilter;-><init>()V

    .line 4021
    const-string v3, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 4022
    iget-object v3, p0, Lcom/android/server/wifi/WifiShellCommand;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v3, v1, v2}, Landroid/net/wifi/WifiContext;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 4023
    iget-object v2, p0, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    sget-object v3, Lcom/android/server/wifi/WifiShellCommand;->SHELL_PACKAGE_NAME:Ljava/lang/String;

    invoke-virtual {v2, v3, p1}, Lcom/android/server/wifi/WifiServiceImpl;->setWifiEnabled(Ljava/lang/String;Z)Z

    const-wide/16 v2, 0x1388

    .line 4024
    sget-object p1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v2, v3, p1}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    .line 4025
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {p0, v1}, Landroid/net/wifi/WifiContext;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method


# virtual methods
.method public onCommand(Ljava/lang/String;)I
    .registers 60

    move-object/from16 v1, p0

    .line 606
    const-string v0, "IPREACH_DISCONNECT state is "

    const-string v2, "Long interval between RSSI polls (milliseconds) = "

    const-string v3, "Regular (short) interval between RSSI polls (milliseconds) = "

    const-string v4, "Current interval between RSSI polls (milliseconds) = "

    const-string v5, "Invalid max channel bandwidth "

    const-string v6, "channel: "

    const-string v7, "Invalid maximum channel bandwidth arg: "

    const-string v8, "requesting PNO scan for: "

    const-string v9, "Invalid argument: Country code must be a 2-Character alphanumeric code. But got countryCode "

    const-string v10, "Wifi Country Code = "

    const-string v11, "wifi watchdog state is "

    const-string v12, "No Wifi config corresponding to networkId: "

    const-string v13, "Invalid verbose-logging level : "

    const-string v14, "Not a valid log level: "

    const-string v15, "Adding request: "

    move-object/from16 v16, v11

    const-string v11, "Add network suggestion failed with error code: "

    move-object/from16 v17, v2

    const-string v2, "Removing request: "

    move-object/from16 v18, v2

    const-string v2, "Adding request: "

    move-object/from16 v19, v3

    const-string v3, "Removing request: "

    move-object/from16 v20, v4

    const-string v4, "Cell channels: "

    move-object/from16 v21, v4

    const-string v4, "Updating score: "

    move-object/from16 v22, v10

    const-string v10, "Invalid frequency argument to \'add-fake-scan\' - must be an integer: "

    move-object/from16 v23, v10

    const-string v10, "Invalid dbm argument to \'add-fake-scan\' - must be an integer: "

    move-object/from16 v24, v10

    const-string v10, "Invalid frequency argument to \'add-fake-scan\' - must be a positive integer: "

    move-object/from16 v25, v10

    const-string v10, "Invalid UID specified, can\'t convert to an integer - "

    move-object/from16 v26, v8

    const-string v8, "Invalid interface type - expected STA|AP|AWARE|DIRECT: "

    move-object/from16 v27, v10

    const-string v10, "Interface "

    move-object/from16 v28, v8

    const-string v8, "Interface "

    move-object/from16 v29, v10

    const-string v10, "Can\'t create interface: "

    move-object/from16 v30, v8

    const-string v8, "Unknown extra arg --- "

    move-object/from16 v31, v10

    const-string v10, "Invalid argument to `interface-priority-interactive-mode` - "

    move-object/from16 v32, v8

    const-string v8, "The updated location with longitude of "

    move-object/from16 v33, v9

    const-string v9, "fail to set mock method: "

    move-object/from16 v34, v9

    const-string v9, "current shell caller Uid "

    move-object/from16 v35, v9

    const-string v9, "not merged network offload:"

    move-object/from16 v36, v10

    const-string v10, "merged network offload:"

    invoke-static/range {p1 .. p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v37

    if-eqz v37, :cond_85

    .line 607
    const-string v37, "help"

    move-object/from16 v38, v37

    move-object/from16 v37, v13

    move-object/from16 v13, v38

    :goto_82
    move-object/from16 v38, v14

    goto :goto_8a

    :cond_85
    move-object/from16 v37, v13

    move-object/from16 v13, p1

    goto :goto_82

    .line 610
    :goto_8a
    sget-object v14, Lcom/android/server/wifi/WifiShellCommand;->NON_PRIVILEGED_COMMANDS:[Ljava/lang/String;

    invoke-static {v14, v13}, Lcom/android/server/wifi/util/ArrayUtils;->indexOf([Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v14

    move-object/from16 v39, v4

    const/4 v4, -0x1

    if-ne v14, v4, :cond_bd

    .line 611
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v14

    if-nez v14, :cond_9c

    goto :goto_bd

    .line 613
    :cond_9c
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Uid "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " does not have access to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " wifi command (or such command doesn\'t exist)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 618
    :cond_bd
    :goto_bd
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v14

    .line 620
    :try_start_c1
    invoke-virtual {v13}, Ljava/lang/Object;->hashCode()I

    move-result v40
    :try_end_c5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_c1 .. :try_end_c5} :catch_11d
    .catch Ljava/lang/Exception; {:try_start_c1 .. :try_end_c5} :catch_119

    move/from16 p1, v4

    move-object/from16 v41, v5

    const-string v4, "true"

    const-string v5, "-x"

    move-object/from16 v42, v4

    const-string v4, "-c"

    move-object/from16 v43, v3

    const-string v3, "-i"

    move-object/from16 v44, v12

    const-string v12, "-m"

    move-object/from16 v45, v15

    const-string v15, "Ignoring unknown option "

    move-object/from16 v46, v11

    sget-object v11, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    move-object/from16 v47, v6

    const-string v6, "no"

    move-object/from16 v48, v7

    const-string v7, "yes"

    move-object/from16 v49, v2

    const-string v2, "-n"

    move-object/from16 v51, v5

    const-string v5, "disabled"

    move-object/from16 v52, v11

    const-string v11, "enabled"

    move-object/from16 v53, v4

    const/16 v55, 0x0

    const-string v4, "ShellCommand#"

    move-object/from16 v56, v15

    const-string v15, "\""

    sparse-switch v40, :sswitch_data_2a7c

    :cond_102
    move-object v10, v1

    move-object v9, v13

    :goto_104
    move-object v1, v14

    goto/16 :goto_2a52

    :sswitch_107
    :try_start_107
    const-string v0, "set-emergency-call-state"

    invoke-virtual {v13, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_102

    .line 1649
    invoke-direct {v1, v11, v5}, Lcom/android/server/wifi/WifiShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 1650
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/ActiveModeWarden;->emergencyCallStateChanged(Z)V

    return v55

    :catch_119
    move-exception v0

    :goto_11a
    move-object v1, v14

    goto/16 :goto_2a57

    :catch_11d
    move-exception v0

    move-object v9, v13

    :goto_11f
    move-object v1, v14

    goto/16 :goto_2a61

    .line 620
    :sswitch_122
    const-string v0, "network-requests-set-user-approved"

    invoke-virtual {v13, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_102

    .line 1561
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 1562
    invoke-direct {v1, v7, v6}, Lcom/android/server/wifi/WifiShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    .line 1563
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiNetworkFactory:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-virtual {v1, v0, v2}, Lcom/android/server/wifi/WifiNetworkFactory;->setUserApprovedApp(Ljava/lang/String;Z)V

    return v55

    .line 620
    :sswitch_138
    const-string v0, "register-nl80211-cc-listener"

    invoke-virtual {v13, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_102

    .line 3406
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v0

    :goto_144
    if-eqz v0, :cond_153

    .line 3408
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14e

    const/4 v0, 0x1

    goto :goto_155

    .line 3412
    :cond_14e
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v0

    goto :goto_144

    :cond_153
    move/from16 v0, v55

    .line 3415
    :goto_155
    new-instance v2, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda21;

    invoke-direct {v2, v14}, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda21;-><init>(Ljava/io/PrintWriter;)V
    :try_end_15a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_107 .. :try_end_15a} :catch_11d
    .catch Ljava/lang/Exception; {:try_start_107 .. :try_end_15a} :catch_119

    .line 3421
    :try_start_15a
    iget-object v3, v1, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v3, v0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V

    .line 3422
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    new-instance v3, Lcom/android/server/wifi/WifiNative$$ExternalSyntheticLambda0;

    invoke-direct {v3}, Lcom/android/server/wifi/WifiNative$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v0, v3, v2}, Lcom/android/server/wifi/nl80211/Nl80211Native;->registerCountryCodeChangedListener(Ljava/util/concurrent/Executor;Lcom/android/server/wifi/nl80211/Nl80211Native$CountryCodeChangedListener;)Z

    move-result v0

    if-nez v0, :cond_180

    .line 3424
    const-string v0, "Failed to register country code listener"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_171
    .catchall {:try_start_15a .. :try_end_171} :catchall_17e

    .line 3433
    :try_start_171
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/nl80211/Nl80211Native;->unregisterCountryCodeChangedListener(Lcom/android/server/wifi/nl80211/Nl80211Native$CountryCodeChangedListener;)V

    .line 3434
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    move/from16 v1, v55

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V
    :try_end_17d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_171 .. :try_end_17d} :catch_11d
    .catch Ljava/lang/Exception; {:try_start_171 .. :try_end_17d} :catch_119

    return p1

    :catchall_17e
    move-exception v0

    goto :goto_19d

    .line 3427
    :cond_180
    :try_start_180
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v3, 0x1

    invoke-direct {v0, v3}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 3428
    const-string v3, "Country code listener registered. Press Ctrl-C to exit."

    invoke-virtual {v14, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3429
    invoke-virtual {v14}, Ljava/io/PrintWriter;->flush()V

    .line 3431
    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->await()V
    :try_end_191
    .catchall {:try_start_180 .. :try_end_191} :catchall_17e

    .line 3433
    :try_start_191
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/nl80211/Nl80211Native;->unregisterCountryCodeChangedListener(Lcom/android/server/wifi/nl80211/Nl80211Native$CountryCodeChangedListener;)V

    .line 3434
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V

    return v1

    .line 3433
    :goto_19d
    iget-object v3, v1, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v3, v2}, Lcom/android/server/wifi/nl80211/Nl80211Native;->unregisterCountryCodeChangedListener(Lcom/android/server/wifi/nl80211/Nl80211Native$CountryCodeChangedListener;)V

    .line 3434
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V

    .line 3435
    throw v0

    .line 620
    :sswitch_1a9
    const-string v0, "set-one-shot-screen-on-delay-ms"

    invoke-virtual {v13, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_102

    .line 2119
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-nez v0, :cond_1bd

    .line 2120
    const-string v0, "This feature is only supported on SdkLevel T or later."

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return p1

    .line 2123
    :cond_1bd
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 2124
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/WifiServiceImpl;->setOneShotScreenOnConnectivityScanDelayMillis(I)V

    const/16 v55, 0x0

    return v55

    .line 620
    :sswitch_1cd
    const-string v0, "get-carrier-network-offload"

    invoke-virtual {v13, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_102

    .line 2889
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0
    :try_end_1d9
    .catch Ljava/lang/IllegalArgumentException; {:try_start_191 .. :try_end_1d9} :catch_11d
    .catch Ljava/lang/Exception; {:try_start_191 .. :try_end_1d9} :catch_119

    .line 2892
    :try_start_1d9
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_1dd
    .catch Ljava/lang/NumberFormatException; {:try_start_1d9 .. :try_end_1dd} :catch_202
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1d9 .. :try_end_1dd} :catch_11d
    .catch Ljava/lang/Exception; {:try_start_1d9 .. :try_end_1dd} :catch_119

    .line 2898
    :try_start_1dd
    iget-object v2, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    const/4 v3, 0x1

    invoke-virtual {v2, v0, v3}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isCarrierNetworkOffloadEnabled(IZ)Z

    move-result v2

    if-eqz v2, :cond_1e8

    move-object v2, v11

    goto :goto_1e9

    :cond_1e8
    move-object v2, v5

    .line 2900
    :goto_1e9
    invoke-virtual {v10, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2901
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isCarrierNetworkOffloadEnabled(IZ)Z

    move-result v0

    if-eqz v0, :cond_1fa

    move-object v5, v11

    .line 2902
    :cond_1fa
    invoke-virtual {v9, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v2

    .line 2894
    :catch_202
    const-string v0, "Invalid argument to \'get-carrier-network-offload\' - \'subId\' must be an Integer"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return p1

    .line 620
    :sswitch_208
    const-string v0, "add-connectivity-diagnostic-callback"

    invoke-virtual {v13, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_102

    .line 1476
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v2, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda29;

    invoke-direct {v2, v1}, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda29;-><init>(Lcom/android/server/wifi/WifiShellCommand;)V

    const-string v1, "shell#add-connectivity-diagnostic-callback"

    invoke-virtual {v0, v2, v1}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z
    :try_end_21c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1dd .. :try_end_21c} :catch_11d
    .catch Ljava/lang/Exception; {:try_start_1dd .. :try_end_21c} :catch_119

    const/16 v55, 0x0

    return v55

    .line 620
    :sswitch_21f
    :try_start_21f
    const-string v0, "start-nl80211-pno-scan"

    invoke-virtual {v13, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_102

    .line 3228
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3231
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_237
    if-eqz v4, :cond_38b

    .line 3233
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v15
    :try_end_23d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_21f .. :try_end_23d} :catch_386
    .catch Ljava/lang/Exception; {:try_start_21f .. :try_end_23d} :catch_119

    move-object/from16 v40, v13

    const/16 v13, 0x5a5

    if-eq v15, v13, :cond_354

    const/16 v13, 0x5a8

    if-eq v15, v13, :cond_340

    const/16 v13, 0x5dc

    if-eq v15, v13, :cond_332

    const/16 v13, 0x5de

    if-eq v15, v13, :cond_31e

    const/16 v13, 0x5e3

    if-eq v15, v13, :cond_297

    const/16 v13, 0x5e9

    if-eq v15, v13, :cond_285

    const/16 v13, 0x5e0

    if-eq v15, v13, :cond_272

    const/16 v6, 0x5e1

    if-eq v15, v6, :cond_261

    goto/16 :goto_371

    :cond_261
    :try_start_261
    invoke-virtual {v4, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_371

    move-object/from16 v57, v12

    const/4 v6, 0x1

    goto/16 :goto_367

    :catch_26c
    move-exception v0

    :goto_26d
    move-object v1, v14

    move-object/from16 v9, v40

    goto/16 :goto_2a61

    :cond_272
    invoke-virtual {v4, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_371

    .line 3272
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    move v9, v4

    :goto_281
    move-object/from16 v57, v12

    goto/16 :goto_367

    .line 3233
    :cond_285
    const-string v7, "-v"

    invoke-virtual {v4, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_371

    .line 3266
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    move v7, v4

    goto :goto_281

    .line 3233
    :cond_297
    const-string v13, "-p"

    invoke-virtual {v4, v13}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_371

    .line 3236
    new-instance v4, Lcom/android/server/wifi/nl80211/PnoNetwork;

    invoke-direct {v4}, Lcom/android/server/wifi/nl80211/PnoNetwork;-><init>()V

    .line 3238
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v13

    sget-object v15, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v13, v15}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v13

    .line 3237
    invoke-virtual {v4, v13}, Lcom/android/server/wifi/nl80211/PnoNetwork;->setSsid([B)V

    .line 3239
    const-string v13, "hidden"

    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->peekNextArg()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v13, v15}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_2c4

    const/4 v13, 0x1

    .line 3240
    invoke-virtual {v4, v13}, Lcom/android/server/wifi/nl80211/PnoNetwork;->setHidden(Z)V

    .line 3241
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    .line 3243
    :cond_2c4
    new-instance v13, Landroid/util/ArraySet;

    invoke-direct {v13}, Landroid/util/ArraySet;-><init>()V

    .line 3244
    :goto_2c9
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->peekNextArg()Ljava/lang/String;

    move-result-object v15

    if-eqz v15, :cond_2f5

    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->peekNextArg()Ljava/lang/String;

    move-result-object v15

    move-object/from16 v57, v12

    const-string v12, "-"

    invoke-virtual {v15, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12
    :try_end_2db
    .catch Ljava/lang/IllegalArgumentException; {:try_start_261 .. :try_end_2db} :catch_26c
    .catch Ljava/lang/Exception; {:try_start_261 .. :try_end_2db} :catch_119

    if-nez v12, :cond_2f7

    .line 3246
    :try_start_2dd
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v13, v12}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_2ec
    .catch Ljava/lang/NumberFormatException; {:try_start_2dd .. :try_end_2ec} :catch_2ef
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2dd .. :try_end_2ec} :catch_26c
    .catch Ljava/lang/Exception; {:try_start_2dd .. :try_end_2ec} :catch_119

    move-object/from16 v12, v57

    goto :goto_2c9

    .line 3248
    :catch_2ef
    :try_start_2ef
    const-string v0, "Invalid frequency argument, must be an integer."

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return p1

    :cond_2f5
    move-object/from16 v57, v12

    .line 3253
    :cond_2f7
    invoke-interface {v13}, Ljava/util/Set;->size()I

    move-result v12

    new-array v12, v12, [I

    .line 3255
    invoke-interface {v13}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v13

    const/4 v15, 0x0

    :goto_302
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_317

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/Integer;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Integer;->intValue()I

    move-result v16

    .line 3256
    aput v16, v12, v15

    add-int/lit8 v15, v15, 0x1

    goto :goto_302

    .line 3259
    :cond_317
    invoke-virtual {v4, v12}, Lcom/android/server/wifi/nl80211/PnoNetwork;->setFrequenciesMhz([I)V

    .line 3260
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_367

    :cond_31e
    move-object/from16 v57, v12

    .line 3233
    const-string v8, "-k"

    invoke-virtual {v4, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_371

    .line 3269
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    move v8, v4

    goto :goto_367

    :cond_332
    move-object/from16 v57, v12

    .line 3233
    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_371

    .line 3263
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v4

    move-object v5, v4

    goto :goto_367

    :cond_340
    move-object/from16 v57, v12

    .line 3233
    const-string v11, "-5"

    invoke-virtual {v4, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_371

    .line 3278
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    move v11, v4

    goto :goto_367

    :cond_354
    move-object/from16 v57, v12

    .line 3233
    const-string v10, "-2"

    invoke-virtual {v4, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_371

    .line 3275
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    move v10, v4

    .line 3285
    :goto_367
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v4

    move-object/from16 v13, v40

    move-object/from16 v12, v57

    goto/16 :goto_237

    .line 3281
    :cond_371
    :goto_371
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid option: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return p1

    :catch_386
    move-exception v0

    move-object/from16 v40, v13

    goto/16 :goto_26d

    :cond_38b
    move-object/from16 v40, v13

    if-nez v5, :cond_395

    .line 3289
    const-string v0, "Interface name is required."

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return p1

    .line 3293
    :cond_395
    new-instance v2, Lcom/android/server/wifi/nl80211/PnoSettings;

    invoke-direct {v2}, Lcom/android/server/wifi/nl80211/PnoSettings;-><init>()V

    int-to-long v3, v7

    .line 3294
    invoke-virtual {v2, v3, v4}, Lcom/android/server/wifi/nl80211/PnoSettings;->setIntervalMillis(J)V

    .line 3295
    invoke-virtual {v2, v8}, Lcom/android/server/wifi/nl80211/PnoSettings;->setScanIterations(I)V

    .line 3296
    invoke-virtual {v2, v9}, Lcom/android/server/wifi/nl80211/PnoSettings;->setScanIntervalMultiplier(I)V

    .line 3297
    invoke-virtual {v2, v10}, Lcom/android/server/wifi/nl80211/PnoSettings;->setMin2gRssiDbm(I)V

    .line 3298
    invoke-virtual {v2, v11}, Lcom/android/server/wifi/nl80211/PnoSettings;->setMin5gRssiDbm(I)V

    .line 3299
    invoke-virtual {v2, v0}, Lcom/android/server/wifi/nl80211/PnoSettings;->setPnoNetworks(Ljava/util/List;)V
    :try_end_3ad
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2ef .. :try_end_3ad} :catch_26c
    .catch Ljava/lang/Exception; {:try_start_2ef .. :try_end_3ad} :catch_119

    .line 3303
    :try_start_3ad
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v0, v6}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V

    .line 3304
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    iget-object v3, v1, Lcom/android/server/wifi/WifiShellCommand;->mContext:Landroid/net/wifi/WifiContext;

    .line 3305
    invoke-virtual {v3}, Landroid/net/wifi/WifiContext;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v3

    new-instance v4, Lcom/android/server/wifi/WifiShellCommand$20;

    invoke-direct {v4, v1, v14}, Lcom/android/server/wifi/WifiShellCommand$20;-><init>(Lcom/android/server/wifi/WifiShellCommand;Ljava/io/PrintWriter;)V

    .line 3304
    invoke-virtual {v0, v5, v2, v3, v4}, Lcom/android/server/wifi/nl80211/Nl80211Native;->startPnoScan(Ljava/lang/String;Lcom/android/server/wifi/nl80211/PnoSettings;Ljava/util/concurrent/Executor;Lcom/android/server/wifi/nl80211/Nl80211Native$PnoScanRequestCallback;)Z

    move-result v0
    :try_end_3c3
    .catchall {:try_start_3ad .. :try_end_3c3} :catchall_3e7

    .line 3318
    :try_start_3c3
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V

    .line 3320
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Start PNO scan "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v0, :cond_3d8

    const-string v0, "succeeded"

    goto :goto_3da

    :cond_3d8
    const-string v0, "failed"

    :goto_3da
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/16 v55, 0x0

    return v55

    :catchall_3e7
    move-exception v0

    .line 3318
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V

    .line 3319
    throw v0
    :try_end_3ef
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3c3 .. :try_end_3ef} :catch_26c
    .catch Ljava/lang/Exception; {:try_start_3c3 .. :try_end_3ef} :catch_119

    :sswitch_3ef
    move-object/from16 v40, v13

    .line 620
    :try_start_3f1
    const-string v0, "add-network"
    :try_end_3f3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3f1 .. :try_end_3f3} :catch_41a
    .catch Ljava/lang/Exception; {:try_start_3f1 .. :try_end_3f3} :catch_119

    move-object/from16 v9, v40

    :try_start_3f5
    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 1243
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v3, 0x1

    invoke-direct {v0, v3}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 1244
    new-instance v2, Lcom/android/server/wifi/WifiShellCommand$8;

    invoke-direct {v2, v1, v14, v0}, Lcom/android/server/wifi/WifiShellCommand$8;-><init>(Lcom/android/server/wifi/WifiShellCommand;Ljava/io/PrintWriter;Ljava/util/concurrent/CountDownLatch;)V

    .line 1257
    invoke-direct {v1, v14}, Lcom/android/server/wifi/WifiShellCommand;->buildWifiConfiguration(Ljava/io/PrintWriter;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    .line 1258
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    sget-object v3, Lcom/android/server/wifi/WifiShellCommand;->SHELL_PACKAGE_NAME:Ljava/lang/String;

    invoke-virtual {v1, v0, v2, v3}, Lcom/android/server/wifi/WifiServiceImpl;->save(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/IActionListener;Ljava/lang/String;)V

    const/16 v55, 0x0

    return v55

    :catch_414
    move-exception v0

    goto/16 :goto_11f

    :cond_417
    move-object v10, v1

    goto/16 :goto_104

    :catch_41a
    move-exception v0

    move-object/from16 v9, v40

    goto/16 :goto_11f

    :sswitch_41f
    move-object v9, v13

    .line 620
    const-string v0, "trigger-afc-location-update"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 2275
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    .line 2276
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v7

    .line 2277
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v12

    .line 2278
    new-instance v13, Landroid/location/Location;

    const-string v15, "fused"

    invoke-direct {v13, v15}, Landroid/location/Location;-><init>(Ljava/lang/String;)V

    .line 2279
    invoke-virtual {v13, v2, v3}, Landroid/location/Location;->setLongitude(D)V

    .line 2280
    invoke-virtual {v13, v5, v6}, Landroid/location/Location;->setLatitude(D)V

    .line 2281
    invoke-virtual {v13, v10, v11}, Landroid/location/Location;->setAltitude(D)V

    .line 2282
    iget-object v2, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v3, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda8;

    invoke-direct {v3, v1, v13}, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/wifi/WifiShellCommand;Landroid/location/Location;)V

    invoke-virtual {v4, v9}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    .line 2284
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " degrees, latitude of "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " degrees, and height of "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " meters was passed into the Afc Manager onLocationChange method."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/16 v55, 0x0

    return v55

    :sswitch_491
    move-object v9, v13

    .line 620
    const-string v0, "stop-softap"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 1068
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiServiceImpl;->stopSoftAp()Z

    move-result v0

    if-eqz v0, :cond_4aa

    .line 1069
    const-string v0, "Soft AP stopped successfully"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :goto_4a7
    const/16 v55, 0x0

    goto :goto_4b0

    .line 1071
    :cond_4aa
    const-string v0, "Soft AP failed to stop"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_4a7

    :goto_4b0
    return v55

    :sswitch_4b1
    move-object v9, v13

    .line 620
    const-string v0, "stop-dpp"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 2193
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiServiceImpl;->stopDppSession()V

    const/16 v55, 0x0

    return v55

    :sswitch_4c2
    move-object v9, v13

    .line 620
    const-string v0, "set-wifi-watchdog"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 1102
    invoke-direct {v1, v11, v5}, Lcom/android/server/wifi/WifiShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 1103
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiLastResortWatchdog:Lcom/android/server/wifi/WifiLastResortWatchdog;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/WifiLastResortWatchdog;->setWifiWatchdogFeature(Z)V

    const/16 v55, 0x0

    return v55

    :sswitch_4d7
    move-object v9, v13

    .line 620
    const-string v0, "register-nl80211-ap-callback"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 3344
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v3

    .line 3347
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v0

    :goto_4e8
    if-eqz v0, :cond_4f7

    .line 3349
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4f2

    const/4 v0, 0x1

    goto :goto_4f8

    .line 3353
    :cond_4f2
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v0
    :try_end_4f6
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3f5 .. :try_end_4f6} :catch_414
    .catch Ljava/lang/Exception; {:try_start_3f5 .. :try_end_4f6} :catch_119

    goto :goto_4e8

    :cond_4f7
    const/4 v0, 0x0

    .line 3357
    :goto_4f8
    :try_start_4f8
    iget-object v2, v1, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v2, v0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V

    .line 3358
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v0, v3}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setupInterfaceForSoftApMode(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_518

    .line 3359
    const-string v0, "Failed to setup AP interface"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_50a
    .catchall {:try_start_4f8 .. :try_end_50a} :catchall_516

    .line 3399
    :try_start_50a
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v0, v3}, Lcom/android/server/wifi/nl80211/Nl80211Native;->tearDownSoftApInterface(Ljava/lang/String;)Z

    .line 3400
    :goto_50f
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V
    :try_end_515
    .catch Ljava/lang/IllegalArgumentException; {:try_start_50a .. :try_end_515} :catch_414
    .catch Ljava/lang/Exception; {:try_start_50a .. :try_end_515} :catch_119

    return p1

    :catchall_516
    move-exception v0

    goto :goto_566

    .line 3362
    :cond_518
    :try_start_518
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v13, 0x1

    invoke-direct {v0, v13}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 3363
    new-instance v2, Lcom/android/server/wifi/WifiShellCommand$21;

    invoke-direct {v2, v1, v14}, Lcom/android/server/wifi/WifiShellCommand$21;-><init>(Lcom/android/server/wifi/WifiShellCommand;Ljava/io/PrintWriter;)V

    .line 3388
    iget-object v4, v1, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    new-instance v5, Lcom/android/server/wifi/WifiNative$$ExternalSyntheticLambda0;

    invoke-direct {v5}, Lcom/android/server/wifi/WifiNative$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v4, v3, v5, v2}, Lcom/android/server/wifi/nl80211/Nl80211Native;->registerApCallback(Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/net/wifi/nl80211/WifiNl80211Manager$SoftApCallback;)Z

    move-result v2

    if-nez v2, :cond_53b

    .line 3390
    const-string v0, "Failed to register AP callback"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_535
    .catchall {:try_start_518 .. :try_end_535} :catchall_516

    .line 3399
    :try_start_535
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v0, v3}, Lcom/android/server/wifi/nl80211/Nl80211Native;->tearDownSoftApInterface(Ljava/lang/String;)Z
    :try_end_53a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_535 .. :try_end_53a} :catch_414
    .catch Ljava/lang/Exception; {:try_start_535 .. :try_end_53a} :catch_119

    goto :goto_50f

    .line 3393
    :cond_53b
    :try_start_53b
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "AP listener registered on "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ". Press Ctrl-C to exit."

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3395
    invoke-virtual {v14}, Ljava/io/PrintWriter;->flush()V

    .line 3397
    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->await()V
    :try_end_55a
    .catchall {:try_start_53b .. :try_end_55a} :catchall_516

    .line 3399
    :try_start_55a
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v0, v3}, Lcom/android/server/wifi/nl80211/Nl80211Native;->tearDownSoftApInterface(Ljava/lang/String;)Z

    .line 3400
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V

    return v2

    .line 3399
    :goto_566
    iget-object v2, v1, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/nl80211/Nl80211Native;->tearDownSoftApInterface(Ljava/lang/String;)Z

    .line 3400
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V

    .line 3401
    throw v0

    :sswitch_572
    move-object v9, v13

    .line 620
    const-string v0, "stop-lohs"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 1063
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiServiceImpl;->stopLocalOnlyHotspot()V

    .line 1064
    const-string v0, "Lohs stopped successfully"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/16 v55, 0x0

    return v55

    :sswitch_588
    move-object v9, v13

    .line 620
    const-string v0, "reset-coex-cell-channels"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 1580
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-nez v0, :cond_59c

    .line 1581
    invoke-virtual {v1, v9}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->handleDefaultCommands(Ljava/lang/String;)I

    move-result v0

    return v0

    .line 1583
    :cond_59c
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mCoexManager:Lcom/android/server/wifi/coex/CoexManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/coex/CoexManager;->resetMockCellChannels()V

    const/16 v55, 0x0

    return v55

    :sswitch_5a4
    move-object v9, v13

    .line 620
    const-string v0, "is-network-suggestions-set-as-carrier-provider"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 1633
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 1635
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiNetworkSuggestionsManager:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->isAppWorkingAsCrossCarrierProvider(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5ba

    move-object v6, v7

    .line 1634
    :cond_5ba
    invoke-virtual {v14, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/16 v55, 0x0

    return v55

    :sswitch_5c0
    move-object v9, v13

    .line 620
    const-string v0, "is-verbose-logging"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 1318
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiServiceImpl;->getVerboseLoggingLevel()I

    move-result v0

    if-lez v0, :cond_5d2

    move-object v5, v11

    .line 1319
    :cond_5d2
    invoke-virtual {v14, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/16 v55, 0x0

    return v55

    :sswitch_5d8
    move-object v9, v13

    .line 620
    const-string v0, "trigger-recovery"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 1659
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mSelfRecovery:Lcom/android/server/wifi/SelfRecovery;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/SelfRecovery;->trigger(I)V

    const/16 v55, 0x0

    return v55

    :sswitch_5ea
    move-object v9, v13

    .line 620
    const-string v0, "set-multi-internet-mode"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 1122
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 1123
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/WifiServiceImpl;->setStaConcurrencyForMultiInternetMode(I)Z

    const/16 v55, 0x0

    return v55

    :sswitch_603
    move-object v9, v13

    .line 620
    const-string v0, "list-requests"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 1548
    sget-object v0, Lcom/android/server/wifi/WifiShellCommand;->sActiveRequests:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_61c

    .line 1549
    const-string v0, "No active requests"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :cond_619
    const/16 v55, 0x0

    goto :goto_64f

    .line 1551
    :cond_61c
    const-string v1, "SSID                         NetworkRequest"

    invoke-virtual {v14, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1554
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_629
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_619

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 1555
    const-string v2, "%-32s %-4s"

    .line 1556
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Pair;

    iget-object v1, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    filled-new-array {v3, v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 1555
    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v14, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_629

    :goto_64f
    return v55

    :sswitch_650
    move-object v9, v13

    .line 620
    const-string v0, "get-softap-supported-features"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 1133
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mContext:Landroid/net/wifi/WifiContext;

    invoke-static {v0}, Lcom/android/server/wifi/util/ApConfigUtil;->isAcsSupported(Landroid/net/wifi/WifiContext;)Z

    move-result v0

    if-eqz v0, :cond_666

    .line 1134
    const-string v0, "wifi_softap_acs_supported"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1136
    :cond_666
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mContext:Landroid/net/wifi/WifiContext;

    invoke-static {v0}, Lcom/android/server/wifi/util/ApConfigUtil;->isWpa3SaeSupported(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_673

    .line 1137
    const-string v0, "wifi_softap_wpa3_sae_supported"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_673
    .catch Ljava/lang/IllegalArgumentException; {:try_start_55a .. :try_end_673} :catch_414
    .catch Ljava/lang/Exception; {:try_start_55a .. :try_end_673} :catch_119

    .line 1141
    :cond_673
    :try_start_673
    new-instance v7, Landroid/os/Bundle;

    invoke-direct {v7}, Landroid/os/Bundle;-><init>()V

    .line 1142
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_6b1

    .line 1145
    const-string v0, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    iget-object v2, v1, Lcom/android/server/wifi/WifiShellCommand;->mContext:Landroid/net/wifi/WifiContext;

    .line 1146
    invoke-virtual {v2}, Landroid/net/wifi/WifiContext;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v2

    .line 1145
    invoke-virtual {v7, v0, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 1147
    iget-object v2, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    sget-object v6, Lcom/android/server/wifi/WifiShellCommand;->SHELL_PACKAGE_NAME:Ljava/lang/String;

    const/4 v3, 0x1

    const/4 v4, 0x2

    const/4 v5, 0x0

    .line 1148
    invoke-virtual/range {v2 .. v7}, Lcom/android/server/wifi/WifiServiceImpl;->getUsableChannels(IIILjava/lang/String;Landroid/os/Bundle;)Ljava/util/List;

    move-result-object v0

    .line 1153
    iget-object v2, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    sget-object v6, Lcom/android/server/wifi/WifiShellCommand;->SHELL_PACKAGE_NAME:Ljava/lang/String;

    const/4 v3, 0x6

    const/4 v4, 0x2

    const/4 v5, 0x0

    .line 1154
    invoke-virtual/range {v2 .. v7}, Lcom/android/server/wifi/WifiServiceImpl;->getUsableChannels(IIILjava/lang/String;Landroid/os/Bundle;)Ljava/util/List;

    move-result-object v2

    if-eqz v0, :cond_6b1

    .line 1160
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_6b1

    if-eqz v2, :cond_6b1

    .line 1161
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v0
    :try_end_6ad
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_673 .. :try_end_6ad} :catch_6b1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_673 .. :try_end_6ad} :catch_414
    .catch Ljava/lang/Exception; {:try_start_673 .. :try_end_6ad} :catch_119

    if-eqz v0, :cond_6b1

    const/4 v4, 0x1

    goto :goto_6b2

    :catch_6b1
    :cond_6b1
    const/4 v4, 0x0

    :goto_6b2
    if-eqz v4, :cond_6c3

    .line 1167
    :try_start_6b4
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    const/16 v2, 0x2a

    .line 1168
    invoke-virtual {v0, v2}, Lcom/android/server/wifi/WifiServiceImpl;->isFeatureSupported(I)Z

    move-result v0

    if-eqz v0, :cond_6c3

    .line 1170
    const-string v0, "wifi_softap_bridged_ap_supported"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :cond_6c3
    if-eqz v4, :cond_6d4

    .line 1172
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    const/16 v2, 0x29

    .line 1173
    invoke-virtual {v0, v2}, Lcom/android/server/wifi/WifiServiceImpl;->isFeatureSupported(I)Z

    move-result v0

    if-eqz v0, :cond_6d4

    .line 1175
    const-string v0, "wifi_softap_bridged_ap_with_sta_supported"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1177
    :cond_6d4
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiNative;->isMLDApSupportMLO()Z

    move-result v0

    if-eqz v0, :cond_6e1

    .line 1178
    const-string v0, "wifi_softap_mlo_supported"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :cond_6e1
    const/16 v55, 0x0

    return v55

    :sswitch_6e4
    move-object v9, v13

    .line 620
    const-string v0, "set-network-selection-config"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 2128
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-nez v0, :cond_6f9

    .line 2129
    const-string v0, "This feature is only supported on SdkLevel T or later."

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return p1

    .line 2132
    :cond_6f9
    new-instance v0, Landroid/net/wifi/WifiNetworkSelectionConfig$Builder;

    invoke-direct {v0}, Landroid/net/wifi/WifiNetworkSelectionConfig$Builder;-><init>()V

    .line 2134
    invoke-direct {v1, v11, v5}, Lcom/android/server/wifi/WifiShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    invoke-virtual {v0, v2}, Landroid/net/wifi/WifiNetworkSelectionConfig$Builder;->setSufficiencyCheckEnabledWhenScreenOff(Z)Landroid/net/wifi/WifiNetworkSelectionConfig$Builder;

    .line 2136
    invoke-direct {v1, v11, v5}, Lcom/android/server/wifi/WifiShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    invoke-virtual {v0, v2}, Landroid/net/wifi/WifiNetworkSelectionConfig$Builder;->setSufficiencyCheckEnabledWhenScreenOn(Z)Landroid/net/wifi/WifiNetworkSelectionConfig$Builder;

    .line 2139
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v2

    :goto_710
    if-eqz v2, :cond_743

    .line 2141
    const-string v3, "-a"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_728

    .line 2142
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    .line 2143
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 2144
    invoke-virtual {v0, v2}, Landroid/net/wifi/WifiNetworkSelectionConfig$Builder;->setAssociatedNetworkSelectionOverride(I)Landroid/net/wifi/WifiNetworkSelectionConfig$Builder;

    move-object/from16 v4, v56

    goto :goto_73c

    .line 2146
    :cond_728
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v4, v56

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2148
    :goto_73c
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v2
    :try_end_740
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6b4 .. :try_end_740} :catch_414
    .catch Ljava/lang/Exception; {:try_start_6b4 .. :try_end_740} :catch_119

    move-object/from16 v56, v4

    goto :goto_710

    .line 2152
    :cond_743
    :try_start_743
    invoke-virtual {v0}, Landroid/net/wifi/WifiNetworkSelectionConfig$Builder;->build()Landroid/net/wifi/WifiNetworkSelectionConfig;

    move-result-object v0
    :try_end_747
    .catch Ljava/lang/Exception; {:try_start_743 .. :try_end_747} :catch_74f

    .line 2157
    :try_start_747
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/WifiServiceImpl;->setNetworkSelectionConfig(Landroid/net/wifi/WifiNetworkSelectionConfig;)V

    const/16 v55, 0x0

    return v55

    .line 2154
    :catch_74f
    const-string v0, "Failed to build wifi network selection config."

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return p1

    :sswitch_755
    move-object v9, v13

    .line 620
    const-string v0, "settings-reset"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 1186
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiNative;->stopFakingScanDetails()V

    .line 1187
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiNative;->resetFakeScanDetails()V

    .line 1188
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    sget-object v1, Lcom/android/server/wifi/WifiShellCommand;->SHELL_PACKAGE_NAME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiServiceImpl;->factoryReset(Ljava/lang/String;)V

    const/16 v55, 0x0

    return v55

    :sswitch_772
    move-object v9, v13

    move-object/from16 v4, v56

    .line 620
    const-string v0, "start-dpp-enrollee-responder"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 2161
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v13, 0x1

    invoke-direct {v0, v13}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 2162
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_789
    if-eqz v2, :cond_7c4

    .line 2166
    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_799

    .line 2167
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    move-object v5, v2

    move-object/from16 v7, v53

    goto :goto_7bd

    :cond_799
    move-object/from16 v7, v53

    .line 2168
    invoke-virtual {v2, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_7ab

    .line 2169
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    move v6, v2

    goto :goto_7bd

    .line 2171
    :cond_7ab
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2173
    :goto_7bd
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v53, v7

    goto :goto_789

    .line 2175
    :cond_7c4
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    new-instance v2, Landroid/os/Binder;

    invoke-direct {v2}, Landroid/os/Binder;-><init>()V

    new-instance v3, Lcom/android/server/wifi/WifiShellCommand$DppCallbackProxy;

    invoke-direct {v3, v14, v0}, Lcom/android/server/wifi/WifiShellCommand$DppCallbackProxy;-><init>(Ljava/io/PrintWriter;Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {v1, v2, v5, v6, v3}, Lcom/android/server/wifi/WifiServiceImpl;->startDppAsEnrolleeResponder(Landroid/os/IBinder;Ljava/lang/String;ILandroid/net/wifi/IDppCallback;)V

    move-object/from16 v5, v52

    const-wide/16 v1, 0x2710

    .line 2178
    invoke-virtual {v0, v1, v2, v5}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    const/16 v55, 0x0

    return v55

    :sswitch_7dd
    move-object/from16 v57, v12

    move-object v9, v13

    move-object/from16 v5, v52

    move-object/from16 v7, v53

    move-object/from16 v4, v56

    .line 620
    const-string v0, "launch-dialog-simple-legacy"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 1818
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v0

    const-wide/16 v10, 0x3a98

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    :goto_804
    if-eqz v0, :cond_8dd

    .line 1821
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v3

    const/16 v6, 0x5d6

    if-eq v3, v6, :cond_8ad

    const/16 v6, 0x5e7

    if-eq v3, v6, :cond_89a

    const/16 v6, 0x5eb

    if-eq v3, v6, :cond_889

    const/16 v6, 0x5ec

    if-eq v3, v6, :cond_878

    packed-switch v3, :pswitch_data_2ca2

    :cond_81d
    move-object/from16 v8, v51

    move-object/from16 v6, v57

    goto/16 :goto_8c1

    :pswitch_823
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_81d

    .line 1837
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v22, v0

    move-object/from16 v8, v51

    move-object/from16 v6, v57

    goto/16 :goto_8d3

    :pswitch_835
    move-object/from16 v6, v57

    .line 1821
    invoke-virtual {v0, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_847

    .line 1826
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v17, v0

    :goto_843
    move-object/from16 v8, v51

    goto/16 :goto_8d3

    :cond_847
    move-object/from16 v8, v51

    goto/16 :goto_8c1

    :pswitch_84b
    move-object/from16 v6, v57

    .line 1821
    const-string v3, "-l"

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_847

    .line 1829
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 1830
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 1831
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    move-object/from16 v18, v0

    move/from16 v19, v3

    move/from16 v20, v8

    goto :goto_843

    :cond_878
    move-object/from16 v6, v57

    .line 1821
    const-string v3, "-y"

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_847

    .line 1834
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v21, v0

    goto :goto_843

    :cond_889
    move-object/from16 v8, v51

    move-object/from16 v6, v57

    .line 1821
    invoke-virtual {v0, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8c1

    .line 1840
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v23, v0

    goto :goto_8d3

    :cond_89a
    move-object/from16 v8, v51

    move-object/from16 v6, v57

    .line 1821
    const-string v3, "-t"

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8c1

    .line 1823
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v16, v0

    goto :goto_8d3

    :cond_8ad
    move-object/from16 v8, v51

    move-object/from16 v6, v57

    .line 1821
    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8c1

    .line 1843
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    int-to-long v10, v0

    goto :goto_8d3

    .line 1846
    :cond_8c1
    :goto_8c1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1849
    :goto_8d3
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v57, v6

    move-object/from16 v51, v8

    goto/16 :goto_804

    .line 1851
    :cond_8dd
    new-instance v0, Ljava/util/concurrent/ArrayBlockingQueue;

    const/4 v3, 0x1

    invoke-direct {v0, v3}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    .line 1852
    new-instance v2, Lcom/android/server/wifi/WifiShellCommand$11;

    invoke-direct {v2, v1, v0}, Lcom/android/server/wifi/WifiShellCommand$11;-><init>(Lcom/android/server/wifi/WifiShellCommand;Ljava/util/concurrent/ArrayBlockingQueue;)V

    .line 1874
    iget-object v15, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiDialogManager:Lcom/android/server/wifi/WifiDialogManager;

    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    move-object/from16 v25, v1

    move-object/from16 v24, v2

    .line 1875
    invoke-virtual/range {v15 .. v25}, Lcom/android/server/wifi/WifiDialogManager;->createLegacySimpleDialogWithUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;Lcom/android/server/wifi/WifiThreadRunner;)Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    move-result-object v1

    .line 1886
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->launchDialog()V

    .line 1887
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Launched legacy dialog. Waiting up to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " ms for user response before dismissing..."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1889
    invoke-virtual {v0, v10, v11, v5}, Ljava/util/concurrent/ArrayBlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_923

    .line 1892
    const-string v0, "No response received. Dismissing dialog."

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1893
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->dismissDialog()V

    :goto_920
    const/16 v55, 0x0

    goto :goto_927

    .line 1895
    :cond_923
    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_920

    :goto_927
    return v55

    :sswitch_928
    move-object v9, v13

    .line 620
    const-string v0, "force-low-latency-mode"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 704
    invoke-direct {v1, v11, v5}, Lcom/android/server/wifi/WifiShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 705
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiLockManager:Lcom/android/server/wifi/WifiLockManager;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/WifiLockManager;->forceLowLatencyMode(Z)Z

    move-result v0

    if-nez v0, :cond_942

    .line 706
    const-string v0, "Command execution failed"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :cond_942
    const/16 v55, 0x0

    return v55

    :sswitch_945
    move-object v9, v13

    .line 620
    const-string v0, "add-request"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 1506
    invoke-direct {v1, v14}, Lcom/android/server/wifi/WifiShellCommand;->buildNetworkRequest(Ljava/io/PrintWriter;)Landroid/util/Pair;

    move-result-object v0

    .line 1507
    iget-object v2, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    .line 1508
    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Landroid/net/NetworkRequest;

    .line 1509
    new-instance v3, Landroid/net/ConnectivityManager$NetworkCallback;

    invoke-direct {v3}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    .line 1511
    new-instance v4, Ljava/lang/StringBuilder;

    move-object/from16 v5, v49

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v14, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1512
    iget-object v4, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v5, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda5;

    invoke-direct {v5, v1, v0, v3}, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/wifi/WifiShellCommand;Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V

    const-string v1, "shell#add-request"

    invoke-virtual {v4, v5, v1}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    .line 1516
    sget-object v1, Lcom/android/server/wifi/WifiShellCommand;->sActiveRequests:Ljava/util/Map;

    invoke-static {v0, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v55, 0x0

    return v55

    :sswitch_988
    move-object v9, v13

    .line 620
    const-string v0, "remove-shell-app-from-suggestion_database <packageName>"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 1639
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 1640
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiNetworkSuggestionsManager:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->removeApp(Ljava/lang/String;)V

    const/16 v55, 0x0

    return v55

    :sswitch_99d
    move-object v9, v13

    .line 620
    const-string v0, "start-restricting-auto-join-to-subscription-id"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 1323
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-nez v0, :cond_9b2

    .line 1324
    const-string v0, "This feature is only supported on SdkLevel S or later."

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return p1

    .line 1327
    :cond_9b2
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 1328
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/WifiServiceImpl;->startRestrictingAutoJoinToSubscriptionId(I)V

    const/16 v55, 0x0

    return v55

    :sswitch_9c2
    move-object v9, v13

    .line 620
    const-string v0, "get-interfaces"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 2961
    invoke-direct {v1, v14}, Lcom/android/server/wifi/WifiShellCommand;->getInterfaces(Ljava/io/PrintWriter;)I

    move-result v0

    return v0

    :sswitch_9d0
    move-object v9, v13

    .line 620
    const-string v0, "allow-root-to-get-local-only-cmm"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 1443
    invoke-direct {v1, v11, v5}, Lcom/android/server/wifi/WifiShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 1444
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/ActiveModeWarden;->allowRootToGetLocalOnlyCmm(Z)V

    const/16 v55, 0x0

    return v55

    :sswitch_9e5
    move-object v9, v13

    .line 620
    const-string v2, "get-ipreach-disconnect"

    invoke-virtual {v9, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_417

    .line 627
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 628
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->getIpReachabilityDisconnectEnabled()Z

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 627
    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/16 v55, 0x0

    return v55

    :sswitch_a06
    move-object v9, v13

    .line 620
    const-string v0, "stop-nl80211-scan"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 3202
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 3205
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v3

    :goto_a17
    if-eqz v3, :cond_a26

    .line 3207
    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a21

    const/4 v4, 0x1

    goto :goto_a27

    .line 3211
    :cond_a21
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v3
    :try_end_a25
    .catch Ljava/lang/IllegalArgumentException; {:try_start_747 .. :try_end_a25} :catch_414
    .catch Ljava/lang/Exception; {:try_start_747 .. :try_end_a25} :catch_119

    goto :goto_a17

    :cond_a26
    const/4 v4, 0x0

    .line 3214
    :goto_a27
    :try_start_a27
    iget-object v2, v1, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v2, v4}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V

    .line 3215
    iget-object v2, v1, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v2, v0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->abortScan(Ljava/lang/String;)V
    :try_end_a31
    .catchall {:try_start_a27 .. :try_end_a31} :catchall_a38

    .line 3217
    :try_start_a31
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V

    return v2

    :catchall_a38
    move-exception v0

    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V

    .line 3218
    throw v0

    :sswitch_a40
    move-object v9, v13

    .line 620
    const-string v0, "force-softap-channel"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 828
    invoke-direct {v1, v11, v5}, Lcom/android/server/wifi/WifiShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0
    :try_end_a4d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a31 .. :try_end_a4d} :catch_414
    .catch Ljava/lang/Exception; {:try_start_a31 .. :try_end_a4d} :catch_119

    if-eqz v0, :cond_b50

    .line 833
    :try_start_a4f
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 834
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_a8c

    .line 835
    const-string v3, "-w"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a8c

    .line 836
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v2

    if-nez v2, :cond_a71

    .line 837
    const-string v0, "Maximum channel bandwidth can be set only on SdkLevel T or later."

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return p1

    .line 841
    :cond_a71
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2
    :try_end_a75
    .catch Ljava/lang/NumberFormatException; {:try_start_a4f .. :try_end_a75} :catch_b49
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a4f .. :try_end_a75} :catch_414
    .catch Ljava/lang/Exception; {:try_start_a4f .. :try_end_a75} :catch_119

    .line 843
    :try_start_a75
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_a79
    .catch Ljava/lang/NumberFormatException; {:try_start_a75 .. :try_end_a79} :catch_a7a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a75 .. :try_end_a79} :catch_414
    .catch Ljava/lang/Exception; {:try_start_a75 .. :try_end_a79} :catch_119

    goto :goto_a8d

    .line 845
    :catch_a7a
    :try_start_a7a
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v1, v48

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_a8b
    .catch Ljava/lang/NumberFormatException; {:try_start_a7a .. :try_end_a8b} :catch_b49
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a7a .. :try_end_a8b} :catch_414
    .catch Ljava/lang/Exception; {:try_start_a7a .. :try_end_a8b} :catch_119

    return p1

    :cond_a8c
    const/4 v2, 0x0

    .line 855
    :goto_a8d
    :try_start_a8d
    invoke-static {v0}, Landroid/net/wifi/ScanResult;->convertFrequencyMhzToChannelIfSupported(I)I

    move-result v3

    .line 857
    invoke-static {v0}, Lcom/android/server/wifi/util/ApConfigUtil;->convertFrequencyToBand(I)I

    move-result v4

    if-eqz v2, :cond_ac8

    const/16 v5, 0x14

    if-eq v2, v5, :cond_ac6

    const/16 v5, 0x28

    if-eq v2, v5, :cond_ac4

    const/16 v5, 0x50

    if-eq v2, v5, :cond_ac2

    const/16 v5, 0xa0

    if-eq v2, v5, :cond_ac0

    const/16 v5, 0x140

    if-eq v2, v5, :cond_abd

    .line 879
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v1, v41

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return p1

    :cond_abd
    const/16 v5, 0xb

    goto :goto_aca

    :cond_ac0
    const/4 v5, 0x6

    goto :goto_aca

    :cond_ac2
    const/4 v5, 0x4

    goto :goto_aca

    :cond_ac4
    const/4 v5, 0x3

    goto :goto_aca

    :cond_ac6
    const/4 v5, 0x2

    goto :goto_aca

    :cond_ac8
    move/from16 v5, p1

    .line 882
    :goto_aca
    new-instance v6, Ljava/lang/StringBuilder;

    move-object/from16 v7, v47

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " band: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " maximum channel bandwidth: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    move/from16 v2, p1

    if-eq v3, v2, :cond_b42

    if-ne v4, v2, :cond_af2

    goto :goto_b42

    .line 889
    :cond_af2
    iget-object v2, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-virtual {v2}, Lcom/android/server/wifi/WifiServiceImpl;->getWifiEnabledState()I

    move-result v2

    const/4 v6, 0x3

    if-eq v2, v6, :cond_afd

    const/4 v2, 0x1

    goto :goto_afe

    :cond_afd
    const/4 v2, 0x0

    :goto_afe
    if-eqz v2, :cond_b04

    const/4 v13, 0x1

    .line 892
    invoke-direct {v1, v13}, Lcom/android/server/wifi/WifiShellCommand;->waitForWifiEnabled(Z)V

    .line 895
    :cond_b04
    invoke-direct {v1, v14, v0}, Lcom/android/server/wifi/WifiShellCommand;->isApChannelMHzValid(Ljava/io/PrintWriter;I)Z

    move-result v0

    if-eqz v2, :cond_b0e

    const/4 v2, 0x0

    .line 897
    invoke-direct {v1, v2}, Lcom/android/server/wifi/WifiShellCommand;->waitForWifiEnabled(Z)V

    :cond_b0e
    if-eqz v0, :cond_b3b

    const/4 v0, 0x2

    if-ne v4, v0, :cond_b1b

    .line 899
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    .line 901
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiServiceImpl;->is5GHzBandSupported()Z

    move-result v0

    if-eqz v0, :cond_b3b

    :cond_b1b
    const/4 v0, 0x4

    if-ne v4, v0, :cond_b26

    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    .line 903
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiServiceImpl;->is6GHzBandSupported()Z

    move-result v0

    if-eqz v0, :cond_b3b

    :cond_b26
    const/16 v0, 0x8

    if-ne v4, v0, :cond_b33

    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    .line 905
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiServiceImpl;->is60GHzBandSupported()Z

    move-result v0

    if-nez v0, :cond_b33

    goto :goto_b3b

    .line 911
    :cond_b33
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiApConfigStore:Lcom/android/server/wifi/WifiApConfigStore;

    invoke-virtual {v0, v4, v3, v5}, Lcom/android/server/wifi/WifiApConfigStore;->enableForceSoftApBandOrChannel(III)V

    const/16 v55, 0x0

    return v55

    .line 906
    :cond_b3b
    :goto_b3b
    const-string v0, "Invalid argument to \'force-softap-channel enabled\' - must be a valid WLAN channel in a band supported by the device"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v2, -0x1

    return v2

    .line 885
    :cond_b42
    :goto_b42
    const-string v0, "Invalid argument to \'force-softap-channel enabled\' - must be a valid WLAN channel"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v2, -0x1

    return v2

    .line 851
    :catch_b49
    const-string v0, "Invalid argument to \'force-softap-channel enabled\' - must be a positive integer"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v2, -0x1

    return v2

    .line 915
    :cond_b50
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiApConfigStore:Lcom/android/server/wifi/WifiApConfigStore;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiApConfigStore;->disableForceSoftApBandOrChannel()V

    const/16 v55, 0x0

    return v55

    :sswitch_b58
    move-object v9, v13

    .line 620
    const-string v0, "start-faking-scans"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 1710
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiNative;->startFakingScanDetails()V

    .line 1711
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    sget-object v1, Lcom/android/server/wifi/WifiShellCommand;->SHELL_PACKAGE_NAME:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiServiceImpl;->startScan(Ljava/lang/String;Ljava/lang/String;)Z

    const/16 v55, 0x0

    return v55

    :sswitch_b71
    move-object v9, v13

    .line 620
    const-string v0, "reset-fake-scans"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 1707
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiNative;->resetFakeScanDetails()V

    const/16 v55, 0x0

    return v55

    :sswitch_b82
    move-object v9, v13

    .line 620
    const-string v0, "setup-client-interface"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 2963
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 2964
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v3

    :goto_b93
    if-eqz v3, :cond_ba2

    .line 2967
    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b9d

    const/4 v4, 0x1

    goto :goto_ba3

    .line 2971
    :cond_b9d
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v3
    :try_end_ba1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a8d .. :try_end_ba1} :catch_414
    .catch Ljava/lang/Exception; {:try_start_a8d .. :try_end_ba1} :catch_119

    goto :goto_b93

    :cond_ba2
    const/4 v4, 0x0

    .line 2975
    :goto_ba3
    :try_start_ba3
    iget-object v2, v1, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v2, v4}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V

    .line 2976
    iget-object v2, v1, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    iget-object v3, v1, Lcom/android/server/wifi/WifiShellCommand;->mContext:Landroid/net/wifi/WifiContext;

    .line 2977
    invoke-virtual {v3}, Landroid/net/wifi/WifiContext;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v3

    new-instance v4, Lcom/android/server/wifi/WifiShellCommand$18;

    invoke-direct {v4, v1, v14}, Lcom/android/server/wifi/WifiShellCommand$18;-><init>(Lcom/android/server/wifi/WifiShellCommand;Ljava/io/PrintWriter;)V

    new-instance v5, Lcom/android/server/wifi/WifiShellCommand$19;

    invoke-direct {v5, v1, v14}, Lcom/android/server/wifi/WifiShellCommand$19;-><init>(Lcom/android/server/wifi/WifiShellCommand;Ljava/io/PrintWriter;)V

    .line 2976
    invoke-virtual {v2, v0, v3, v4, v5}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setupInterfaceForClientMode(Ljava/lang/String;Ljava/util/concurrent/Executor;Lcom/android/server/wifi/nl80211/Nl80211Native$ScanEventCallback;Lcom/android/server/wifi/nl80211/Nl80211Native$ScanEventCallback;)Z

    move-result v0
    :try_end_bbe
    .catchall {:try_start_ba3 .. :try_end_bbe} :catchall_be2

    .line 3001
    :try_start_bbe
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V

    .line 3003
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Setup interface "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v0, :cond_bd3

    const-string v0, "succeeded"

    goto :goto_bd5

    :cond_bd3
    const-string v0, "failed"

    :goto_bd5
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/16 v55, 0x0

    return v55

    :catchall_be2
    move-exception v0

    .line 3001
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V

    .line 3002
    throw v0

    :sswitch_bea
    move-object v9, v13

    .line 620
    const-string v0, "add-suggestion"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 1340
    invoke-direct {v1, v14}, Lcom/android/server/wifi/WifiShellCommand;->buildSuggestion(Ljava/io/PrintWriter;)Landroid/net/wifi/WifiNetworkSuggestion;

    move-result-object v0

    if-nez v0, :cond_c00

    .line 1342
    const-string v0, "Invalid network suggestion parameter"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v2, -0x1

    return v2

    .line 1345
    :cond_c00
    iget-object v2, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    new-instance v3, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    .line 1346
    invoke-static {v0}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;-><init>(Ljava/util/List;)V

    sget-object v4, Lcom/android/server/wifi/WifiShellCommand;->SHELL_PACKAGE_NAME:Ljava/lang/String;

    const/4 v5, 0x0

    .line 1345
    invoke-virtual {v2, v3, v4, v5}, Lcom/android/server/wifi/WifiServiceImpl;->addNetworkSuggestions(Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_c27

    .line 1348
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v1, v46

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v2, -0x1

    return v2

    .line 1352
    :cond_c27
    invoke-virtual {v0}, Landroid/net/wifi/WifiNetworkSuggestion;->isUntrusted()Z

    move-result v2

    if-nez v2, :cond_c43

    .line 1353
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v2

    if-eqz v2, :cond_c40

    .line 1354
    invoke-virtual {v0}, Landroid/net/wifi/WifiNetworkSuggestion;->isOemPaid()Z

    move-result v2

    if-nez v2, :cond_c43

    invoke-virtual {v0}, Landroid/net/wifi/WifiNetworkSuggestion;->isOemPrivate()Z

    move-result v2

    if-eqz v2, :cond_c40

    goto :goto_c43

    :cond_c40
    :goto_c40
    const/16 v55, 0x0

    goto :goto_ca1

    .line 1355
    :cond_c43
    :goto_c43
    new-instance v2, Landroid/net/NetworkRequest$Builder;

    invoke-direct {v2}, Landroid/net/NetworkRequest$Builder;-><init>()V

    const/4 v3, 0x1

    .line 1357
    invoke-virtual {v2, v3}, Landroid/net/NetworkRequest$Builder;->addTransportType(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v2

    .line 1358
    invoke-virtual {v0}, Landroid/net/wifi/WifiNetworkSuggestion;->isUntrusted()Z

    move-result v3

    if-eqz v3, :cond_c58

    const/16 v3, 0xe

    .line 1359
    invoke-virtual {v2, v3}, Landroid/net/NetworkRequest$Builder;->removeCapability(I)Landroid/net/NetworkRequest$Builder;

    .line 1361
    :cond_c58
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v3

    if-eqz v3, :cond_c74

    .line 1362
    invoke-virtual {v0}, Landroid/net/wifi/WifiNetworkSuggestion;->isOemPaid()Z

    move-result v3

    if-eqz v3, :cond_c69

    const/16 v3, 0x16

    .line 1363
    invoke-virtual {v2, v3}, Landroid/net/NetworkRequest$Builder;->addCapability(I)Landroid/net/NetworkRequest$Builder;

    .line 1365
    :cond_c69
    invoke-virtual {v0}, Landroid/net/wifi/WifiNetworkSuggestion;->isOemPrivate()Z

    move-result v3

    if-eqz v3, :cond_c74

    const/16 v3, 0x1a

    .line 1366
    invoke-virtual {v2, v3}, Landroid/net/NetworkRequest$Builder;->addCapability(I)Landroid/net/NetworkRequest$Builder;

    .line 1369
    :cond_c74
    invoke-virtual {v2}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object v2

    .line 1370
    new-instance v3, Landroid/net/ConnectivityManager$NetworkCallback;

    invoke-direct {v3}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    .line 1372
    new-instance v4, Ljava/lang/StringBuilder;

    move-object/from16 v5, v45

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v14, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1373
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v1, v2, v3}, Landroid/net/ConnectivityManager;->requestNetwork(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V

    .line 1374
    sget-object v1, Lcom/android/server/wifi/WifiShellCommand;->sActiveRequests:Ljava/util/Map;

    .line 1375
    invoke-virtual {v0}, Landroid/net/wifi/WifiNetworkSuggestion;->getSsid()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v2

    .line 1374
    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_c40

    :goto_ca1
    return v55

    :sswitch_ca2
    move-object v9, v13

    .line 620
    const-string v0, "imsi-protection-exemption-has-user-approved-for-carrier"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 743
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0
    :try_end_caf
    .catch Ljava/lang/IllegalArgumentException; {:try_start_bbe .. :try_end_caf} :catch_414
    .catch Ljava/lang/Exception; {:try_start_bbe .. :try_end_caf} :catch_119

    .line 746
    :try_start_caf
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_cb3
    .catch Ljava/lang/NumberFormatException; {:try_start_caf .. :try_end_cb3} :catch_cc2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_caf .. :try_end_cb3} :catch_414
    .catch Ljava/lang/Exception; {:try_start_caf .. :try_end_cb3} :catch_119

    .line 753
    :try_start_cb3
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 754
    invoke-virtual {v1, v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->hasUserApprovedImsiPrivacyExemptionForCarrier(I)Z

    move-result v0

    if-eqz v0, :cond_cbc

    move-object v6, v7

    .line 755
    :cond_cbc
    invoke-virtual {v14, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/16 v55, 0x0

    return v55

    .line 748
    :catch_cc2
    const-string v0, "Invalid argument to \'imsi-protection-exemption-has-user-approved-for-carrier\' - \'carrierId\' must be an Integer"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v2, -0x1

    return v2

    :sswitch_cc9
    move-object v9, v13

    .line 620
    const-string v0, "aware-clean-paired-device"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 2882
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiAwareManager:Landroid/net/wifi/aware/WifiAwareManager;

    if-nez v0, :cond_cdd

    .line 2883
    const-string v0, "aware not support"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v2, -0x1

    return v2

    .line 2886
    :cond_cdd
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda20;

    invoke-direct {v2, v0}, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda20;-><init>(Landroid/net/wifi/aware/WifiAwareManager;)V

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;)Z

    const/16 v55, 0x0

    return v55

    :sswitch_ced
    move-object v9, v13

    .line 620
    const-string v0, "nl80211-signal-poll"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 3439
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 3441
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v3

    :goto_cfe
    if-eqz v3, :cond_d0d

    .line 3443
    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d08

    const/4 v4, 0x1

    goto :goto_d0e

    .line 3447
    :cond_d08
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v3
    :try_end_d0c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_cb3 .. :try_end_d0c} :catch_414
    .catch Ljava/lang/Exception; {:try_start_cb3 .. :try_end_d0c} :catch_119

    goto :goto_cfe

    :cond_d0d
    const/4 v4, 0x0

    .line 3451
    :goto_d0e
    :try_start_d0e
    iget-object v2, v1, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v2, v4}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V

    .line 3452
    iget-object v2, v1, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    .line 3453
    invoke-virtual {v2, v0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->signalPoll(Ljava/lang/String;)Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult;

    move-result-object v0

    if-nez v0, :cond_d2a

    .line 3455
    const-string v0, "Failed to get signal poll result"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_d20
    .catchall {:try_start_d0e .. :try_end_d20} :catchall_d28

    .line 3465
    :try_start_d20
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V
    :try_end_d26
    .catch Ljava/lang/IllegalArgumentException; {:try_start_d20 .. :try_end_d26} :catch_414
    .catch Ljava/lang/Exception; {:try_start_d20 .. :try_end_d26} :catch_119

    const/4 v2, -0x1

    return v2

    :catchall_d28
    move-exception v0

    goto :goto_d89

    .line 3459
    :cond_d2a
    :try_start_d2a
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "associationFrequencyMHz: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult;->associationFrequencyMHz:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3461
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "currentRssiDbm: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult;->currentRssiDbm:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3462
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "rxBitrateMbps: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult;->rxBitrateMbps:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3463
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "txBitrateMbps: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v0, Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult;->txBitrateMbps:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_d82
    .catchall {:try_start_d2a .. :try_end_d82} :catchall_d28

    .line 3465
    :try_start_d82
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V

    return v2

    :goto_d89
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V

    .line 3466
    throw v0

    :sswitch_d90
    move-object v9, v13

    .line 620
    const-string v0, "set-passpoint-enabled"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 1117
    invoke-direct {v1, v11, v5}, Lcom/android/server/wifi/WifiShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 1118
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/WifiServiceImpl;->setWifiPasspointEnabled(Z)V

    const/16 v55, 0x0

    return v55

    :sswitch_da5
    move-object v9, v13

    .line 620
    const-string v0, "reload-resources"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 1076
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v0}, Landroid/net/wifi/WifiContext;->resetResourceCache()V

    const/16 v55, 0x0

    return v55

    :sswitch_db6
    move-object v9, v13

    .line 620
    const-string v0, "pmksa-flush"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 1283
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 1284
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 1285
    iget-object v2, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v2, v0}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v2

    if-nez v2, :cond_de2

    .line 1287
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v44

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v2, -0x1

    return v2

    .line 1290
    :cond_de2
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/WifiNative;->removeNetworkCachedData(I)V

    const/16 v55, 0x0

    return v55

    :sswitch_dea
    move-object v9, v13

    .line 620
    const-string v0, "aware-initiate-pairing-request"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 2825
    sget-object v0, Lcom/android/server/wifi/WifiShellCommand;->sDiscoverySession:Landroid/net/wifi/aware/DiscoverySession;

    if-nez v0, :cond_dfe

    .line 2826
    const-string v0, "null subscribe session"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v2, -0x1

    return v2

    .line 2829
    :cond_dfe
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 2830
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v2

    if-eqz v2, :cond_e12

    .line 2831
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v2, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda17;

    invoke-direct {v2, v0}, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda17;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;)Z

    :cond_e12
    const/16 v55, 0x0

    return v55

    :sswitch_e15
    move-object v9, v13

    .line 620
    const-string v0, "network-requests-has-user-approved"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 1567
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 1568
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiNetworkFactory:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/WifiNetworkFactory;->hasUserApprovedApp(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e2b

    move-object v6, v7

    .line 1569
    :cond_e2b
    invoke-virtual {v14, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/16 v55, 0x0

    return v55

    :sswitch_e31
    move-object v9, v13

    .line 620
    const-string v0, "network-requests-remove-user-approved-access-points"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 774
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 775
    iget-object v2, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v3, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda22;

    invoke-direct {v3, v1, v0}, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda22;-><init>(Lcom/android/server/wifi/WifiShellCommand;Ljava/lang/String;)V

    invoke-virtual {v4, v9}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    const/16 v55, 0x0

    return v55

    :sswitch_e4f
    move-object v9, v13

    .line 620
    const-string v0, "remove-request"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 1520
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 1521
    sget-object v2, Lcom/android/server/wifi/WifiShellCommand;->sActiveRequests:Ljava/util/Map;

    .line 1522
    invoke-interface {v2, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Pair;

    if-nez v0, :cond_e6d

    .line 1524
    const-string v0, "No matching request to remove"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v2, -0x1

    return v2

    .line 1527
    :cond_e6d
    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v3, v43

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1528
    iget-object v2, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v3, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda6;

    invoke-direct {v3, v1, v0}, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/wifi/WifiShellCommand;Landroid/util/Pair;)V

    const-string v0, "shell#remove-request"

    invoke-virtual {v2, v3, v0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    const/16 v55, 0x0

    return v55

    :sswitch_e8f
    move-object v9, v13

    .line 620
    const-string v0, "clear-user-disabled-networks"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 780
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiConfigManager;->clearUserTemporarilyDisabledList()V

    const/16 v55, 0x0

    return v55

    :sswitch_ea0
    move-object v9, v13

    .line 620
    const-string v0, "send-link-probe"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 784
    invoke-direct {v1, v14}, Lcom/android/server/wifi/WifiShellCommand;->sendLinkProbe(Ljava/io/PrintWriter;)I

    move-result v0

    return v0

    :sswitch_eae
    move-object v9, v13

    move-object/from16 v8, v51

    .line 620
    const-string v0, "set-ssid-roaming-mode"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 2585
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 2586
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    .line 2587
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_ed2

    .line 2590
    invoke-virtual {v3, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_ed2

    .line 2591
    invoke-static {v0}, Landroid/net/wifi/WifiSsid;->fromString(Ljava/lang/String;)Landroid/net/wifi/WifiSsid;

    move-result-object v0

    goto :goto_ee5

    .line 2593
    :cond_ed2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/wifi/WifiSsid;->fromString(Ljava/lang/String;)Landroid/net/wifi/WifiSsid;

    move-result-object v0

    .line 2597
    :goto_ee5
    const-string v3, "none"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_eef

    const/4 v2, 0x0

    goto :goto_f02

    .line 2599
    :cond_eef
    const-string v3, "normal"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_ef9

    const/4 v2, 0x1

    goto :goto_f02

    .line 2601
    :cond_ef9
    const-string v3, "aggressive"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f0c

    const/4 v2, 0x2

    .line 2608
    :goto_f02
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    sget-object v3, Lcom/android/server/wifi/WifiShellCommand;->SHELL_PACKAGE_NAME:Ljava/lang/String;

    invoke-virtual {v1, v0, v2, v3}, Lcom/android/server/wifi/WifiServiceImpl;->setPerSsidRoamingMode(Landroid/net/wifi/WifiSsid;ILjava/lang/String;)V

    const/16 v55, 0x0

    return v55

    .line 2604
    :cond_f0c
    const-string v0, "Unsupported roaming mode"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v2, -0x1

    return v2

    :sswitch_f13
    move-object v6, v12

    move-object v9, v13

    move-object/from16 v4, v56

    .line 620
    const-string v0, "launch-dialog-p2p-invitation-sent"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 1900
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 1901
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_f2a
    if-eqz v2, :cond_fc0

    .line 1905
    const-string v10, "-d"

    invoke-virtual {v2, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_f3b

    .line 1906
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    move-object v5, v2

    goto/16 :goto_fba

    .line 1907
    :cond_f3b
    invoke-virtual {v2, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_f47

    .line 1908
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    move-object v7, v2

    goto :goto_fba

    .line 1909
    :cond_f47
    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_fa8

    .line 1910
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2
    :try_end_f51
    .catch Ljava/lang/IllegalArgumentException; {:try_start_d82 .. :try_end_f51} :catch_414
    .catch Ljava/lang/Exception; {:try_start_d82 .. :try_end_f51} :catch_119

    .line 1912
    :try_start_f51
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_f55
    .catch Ljava/lang/NumberFormatException; {:try_start_f51 .. :try_end_f55} :catch_f92
    .catch Ljava/lang/IllegalArgumentException; {:try_start_f51 .. :try_end_f55} :catch_414
    .catch Ljava/lang/Exception; {:try_start_f51 .. :try_end_f55} :catch_119

    .line 1920
    :try_start_f55
    iget-object v8, v1, Lcom/android/server/wifi/WifiShellCommand;->mContext:Landroid/net/wifi/WifiContext;

    const-class v10, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v8, v10}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/hardware/display/DisplayManager;

    .line 1921
    invoke-virtual {v8}, Landroid/hardware/display/DisplayManager;->getDisplays()[Landroid/view/Display;

    move-result-object v8

    .line 1922
    array-length v10, v8

    const/4 v11, 0x0

    :goto_f65
    if-ge v11, v10, :cond_f90

    aget-object v12, v8, v11

    .line 1923
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Display: id="

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Landroid/view/Display;->getDisplayId()I

    move-result v15

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v15, ", info="

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1924
    invoke-virtual {v12}, Landroid/view/Display;->getDeviceProductInfo()Landroid/hardware/display/DeviceProductInfo;

    move-result-object v12

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 1923
    invoke-virtual {v14, v12}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_f65

    :cond_f90
    move v8, v2

    goto :goto_fba

    .line 1914
    :catch_f92
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid <display-id> argument to \'launch-dialog-p2p-invitation-sent\' - must be an integer: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v2, -0x1

    return v2

    .line 1927
    :cond_fa8
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1929
    :goto_fba
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v2

    goto/16 :goto_f2a

    .line 1931
    :cond_fc0
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiDialogManager:Lcom/android/server/wifi/WifiDialogManager;

    invoke-virtual {v1, v0, v5, v7, v8}, Lcom/android/server/wifi/WifiDialogManager;->createP2pInvitationSentDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    move-result-object v0

    .line 1932
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->launchDialog()V

    .line 1933
    const-string v0, "Launched dialog."

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/16 v55, 0x0

    return v55

    :sswitch_fd1
    move-object v9, v13

    .line 620
    const-string v0, "aware-send-message"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 2800
    sget-object v0, Lcom/android/server/wifi/WifiShellCommand;->sDiscoverySession:Landroid/net/wifi/aware/DiscoverySession;

    if-nez v0, :cond_fe5

    .line 2801
    const-string v0, "null discover session"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v2, -0x1

    return v2

    .line 2804
    :cond_fe5
    sget-object v0, Lcom/android/server/wifi/WifiShellCommand;->sPeerHandle:Landroid/net/wifi/aware/PeerHandle;

    if-nez v0, :cond_ff0

    .line 2805
    const-string v0, "null peer handle"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v2, -0x1

    return v2

    .line 2808
    :cond_ff0
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 2809
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v2, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda15;

    invoke-direct {v2, v0}, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda15;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;)Z

    const/16 v55, 0x0

    return v55

    :sswitch_1001
    move-object v9, v13

    .line 620
    const-string v0, "get-overlay-config-values"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 2582
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v0}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object v0

    invoke-virtual {v0, v14}, Landroid/net/wifi/util/WifiResourceCache;->dump(Ljava/io/PrintWriter;)V

    const/16 v55, 0x0

    return v55

    :sswitch_1016
    move-object v9, v13

    .line 620
    const-string v0, "set-emergency-callback-mode"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 1644
    invoke-direct {v1, v11, v5}, Lcom/android/server/wifi/WifiShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 1645
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/ActiveModeWarden;->emergencyCallbackModeChanged(Z)V

    const/16 v55, 0x0

    return v55

    :sswitch_102b
    move-object v9, v13

    .line 620
    const-string v0, "stop-restricting-auto-join-to-subscription-id"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 1332
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-nez v0, :cond_1041

    .line 1333
    const-string v0, "This feature is only supported on SdkLevel S or later."

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v2, -0x1

    return v2

    .line 1336
    :cond_1041
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiServiceImpl;->stopRestrictingAutoJoinToSubscriptionId()V

    const/16 v55, 0x0

    return v55

    :sswitch_1049
    move-object v9, v13

    .line 620
    const-string v0, "list-scan-results"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 1191
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mScanRequestProxy:Lcom/android/server/wifi/ScanRequestProxy;

    .line 1192
    invoke-virtual {v0}, Lcom/android/server/wifi/ScanRequestProxy;->getScanResults()Ljava/util/List;

    move-result-object v0

    .line 1193
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1066

    .line 1194
    const-string v0, "No scan results"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :goto_1063
    const/16 v55, 0x0

    goto :goto_106e

    .line 1197
    :cond_1066
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 1196
    invoke-static {v14, v0, v1, v2}, Landroid/net/wifi/util/ScanResultUtil;->dumpScanResults(Ljava/io/PrintWriter;Ljava/util/List;J)V

    goto :goto_1063

    :goto_106e
    return v55

    :sswitch_106f
    move-object v9, v13

    move-object/from16 v5, v52

    .line 620
    const-string v0, "forget-network"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 1262
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 1263
    new-instance v2, Ljava/util/concurrent/CountDownLatch;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 1264
    new-instance v3, Lcom/android/server/wifi/WifiShellCommand$9;

    invoke-direct {v3, v1, v14, v2}, Lcom/android/server/wifi/WifiShellCommand$9;-><init>(Lcom/android/server/wifi/WifiShellCommand;Ljava/io/PrintWriter;Ljava/util/concurrent/CountDownLatch;)V

    .line 1277
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v1, v0, v3}, Lcom/android/server/wifi/WifiServiceImpl;->forget(ILandroid/net/wifi/IActionListener;)V

    const-wide/16 v0, 0x1f4

    .line 1279
    invoke-virtual {v2, v0, v1, v5}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    const/16 v55, 0x0

    return v55

    :sswitch_109a
    move-object v9, v13

    .line 620
    const-string v0, "set-poll-rssi-interval-msecs"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 631
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 632
    :goto_10a8
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getRemainingArgsCount()I

    move-result v2
    :try_end_10ac
    .catch Ljava/lang/IllegalArgumentException; {:try_start_f55 .. :try_end_10ac} :catch_414
    .catch Ljava/lang/Exception; {:try_start_f55 .. :try_end_10ac} :catch_119

    if-lez v2, :cond_10cf

    .line 635
    :try_start_10ae
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_10b6
    .catch Ljava/lang/NumberFormatException; {:try_start_10ae .. :try_end_10b6} :catch_10c8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_10ae .. :try_end_10b6} :catch_414
    .catch Ljava/lang/Exception; {:try_start_10ae .. :try_end_10b6} :catch_119

    const/4 v3, 0x1

    if-ge v2, v3, :cond_10c0

    .line 644
    :try_start_10b9
    const-string v0, "Invalid argument to \'set-poll-rssi-interval-msecs\' - must be a positive integer"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v2, -0x1

    return v2

    .line 650
    :cond_10c0
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_10a8

    .line 637
    :catch_10c8
    const-string v0, "Invalid argument to \'set-poll-rssi-interval-msecs\' - must be a positive integer"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v2, -0x1

    return v2

    .line 653
    :cond_10cf
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-eqz v2, :cond_1131

    const/4 v3, 0x1

    if-eq v2, v3, :cond_111c

    const/4 v3, 0x2

    if-eq v2, v3, :cond_10e2

    .line 678
    const-string v0, "Too many arguments, need at most two valid rssi polling intervals"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v2, -0x1

    return v2

    :cond_10e2
    const/4 v2, 0x0

    .line 662
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v3, 0x1

    .line 663
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-lt v2, v0, :cond_1101

    .line 665
    const-string v0, "Invalid argument to \'set-poll-rssi-interval-msecs\' - the long polling interval must be greater than the short polling interval"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v2, -0x1

    return v2

    .line 671
    :cond_1101
    iget-object v3, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v3, v2}, Lcom/android/server/wifi/WifiGlobals;->setPollRssiShortIntervalMillis(I)V

    .line 672
    iget-object v3, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v3, v0}, Lcom/android/server/wifi/WifiGlobals;->setPollRssiLongIntervalMillis(I)V

    .line 673
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/WifiGlobals;->setPollRssiIntervalMillis(I)V

    .line 674
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object v0

    const/4 v2, 0x0

    .line 675
    invoke-interface {v0, v2}, Lcom/android/server/wifi/ClientMode;->setLinkLayerStatsPollingInterval(I)V

    const/4 v2, 0x0

    goto :goto_1130

    .line 658
    :cond_111c
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {v1}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object v1

    const/4 v2, 0x0

    .line 659
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-interface {v1, v0}, Lcom/android/server/wifi/ClientMode;->setLinkLayerStatsPollingInterval(I)V

    :goto_1130
    return v2

    .line 655
    :cond_1131
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Need at least one valid rssi polling interval"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :sswitch_1139
    move-object v9, v13

    move-object/from16 v5, v52

    .line 620
    const-string v0, "set-connected-score"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 1594
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 1595
    new-instance v2, Ljava/util/concurrent/CountDownLatch;

    const/4 v3, 0x2

    invoke-direct {v2, v3}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 1596
    iget-object v3, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-virtual {v3}, Lcom/android/server/wifi/WifiServiceImpl;->clearWifiConnectedNetworkScorer()V

    .line 1597
    new-instance v3, Lcom/android/server/wifi/WifiShellCommand$WifiScorer;

    iget-object v4, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-direct {v3, v4, v2}, Lcom/android/server/wifi/WifiShellCommand$WifiScorer;-><init>(Lcom/android/server/wifi/WifiServiceImpl;Ljava/util/concurrent/CountDownLatch;)V

    .line 1598
    iget-object v4, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    new-instance v6, Landroid/os/Binder;

    invoke-direct {v6}, Landroid/os/Binder;-><init>()V

    invoke-virtual {v4, v6, v3}, Lcom/android/server/wifi/WifiServiceImpl;->setWifiConnectedNetworkScorer(Landroid/os/IBinder;Landroid/net/wifi/IWifiConnectedNetworkScorer;)Z

    move-result v4

    if-eqz v4, :cond_1170

    const-wide/16 v6, 0x3e8

    .line 1600
    invoke-virtual {v2, v6, v7, v5}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    .line 1602
    :cond_1170
    invoke-virtual {v3}, Lcom/android/server/wifi/WifiShellCommand$WifiScorer;->getSessionId()Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_11b8

    .line 1603
    invoke-virtual {v3}, Lcom/android/server/wifi/WifiShellCommand$WifiScorer;->getScoreUpdateObserver()Landroid/net/wifi/IScoreUpdateObserver;

    move-result-object v2

    if-nez v2, :cond_117d

    goto :goto_11b8

    .line 1609
    :cond_117d
    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v4, v39

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " for session id: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1610
    invoke-virtual {v3}, Lcom/android/server/wifi/WifiShellCommand$WifiScorer;->getSessionId()Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1609
    invoke-virtual {v14, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_119a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_10b9 .. :try_end_119a} :catch_414
    .catch Ljava/lang/Exception; {:try_start_10b9 .. :try_end_119a} :catch_119

    .line 1612
    :try_start_119a
    invoke-virtual {v3}, Lcom/android/server/wifi/WifiShellCommand$WifiScorer;->getScoreUpdateObserver()Landroid/net/wifi/IScoreUpdateObserver;

    move-result-object v2

    .line 1613
    invoke-virtual {v3}, Lcom/android/server/wifi/WifiShellCommand$WifiScorer;->getSessionId()Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 1612
    invoke-interface {v2, v3, v0}, Landroid/net/wifi/IScoreUpdateObserver;->notifyScoreUpdate(II)V
    :try_end_11a9
    .catch Landroid/os/RemoteException; {:try_start_119a .. :try_end_11a9} :catch_11ac
    .catch Ljava/lang/IllegalArgumentException; {:try_start_119a .. :try_end_11a9} :catch_414
    .catch Ljava/lang/Exception; {:try_start_119a .. :try_end_11a9} :catch_119

    const/16 v55, 0x0

    return v55

    .line 1615
    :catch_11ac
    :try_start_11ac
    const-string v0, "Failed to send the score update"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1616
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiServiceImpl;->clearWifiConnectedNetworkScorer()V

    const/4 v2, -0x1

    return v2

    .line 1604
    :cond_11b8
    :goto_11b8
    const-string v0, "Did not receive session id and/or the score update observer. Is the device connected to a wifi network?"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1606
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiServiceImpl;->clearWifiConnectedNetworkScorer()V

    const/4 v2, -0x1

    return v2

    :sswitch_11c4
    move-object v9, v13

    .line 620
    const-string v0, "reset-connected-score"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 1622
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiServiceImpl;->clearWifiConnectedNetworkScorer()V

    const/16 v55, 0x0

    return v55

    :sswitch_11d5
    move-object v9, v13

    .line 620
    const-string v0, "set-scan-throttling-enabled"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 2612
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    .line 2613
    invoke-direct {v1, v11, v5}, Lcom/android/server/wifi/WifiShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    .line 2612
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiServiceImpl;->setScanThrottleEnabled(Z)V

    const/16 v55, 0x0

    return v55

    :sswitch_11ea
    move-object v9, v13

    .line 620
    const-string v0, "clear-ssid-charsets"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 2201
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    invoke-virtual {v0}, Lcom/android/server/wifi/SsidTranslator;->clearMockLocaleCharsets()V

    const/16 v55, 0x0

    return v55

    :sswitch_11fb
    move-object v9, v13

    .line 620
    const-string v0, "set-verbose-logging"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 1297
    invoke-direct {v1, v11, v5}, Lcom/android/server/wifi/WifiShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 1298
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v2

    if-eqz v0, :cond_124e

    if-eqz v2, :cond_124e

    .line 1300
    const-string v3, "-l"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_124e

    .line 1301
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0
    :try_end_121c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_11ac .. :try_end_121c} :catch_414
    .catch Ljava/lang/Exception; {:try_start_11ac .. :try_end_121c} :catch_119

    .line 1303
    :try_start_121c
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_1228

    const/4 v6, 0x3

    if-le v2, v6, :cond_1226

    goto :goto_1228

    :cond_1226
    move v0, v2

    goto :goto_124e

    .line 1306
    :cond_1228
    :goto_1228
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v3, v38

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v14, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_1239
    .catch Ljava/lang/NumberFormatException; {:try_start_121c .. :try_end_1239} :catch_123b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_121c .. :try_end_1239} :catch_414
    .catch Ljava/lang/Exception; {:try_start_121c .. :try_end_1239} :catch_119

    const/4 v2, -0x1

    return v2

    .line 1310
    :catch_123b
    :try_start_123b
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v37

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v2, -0x1

    return v2

    .line 1314
    :cond_124e
    :goto_124e
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/WifiServiceImpl;->enableVerboseLogging(I)V

    const/16 v55, 0x0

    return v55

    :sswitch_1256
    move-object v9, v13

    .line 620
    const-string v0, "imsi-protection-exemption-set-user-approved-for-carrier"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 727
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0
    :try_end_1263
    .catch Ljava/lang/IllegalArgumentException; {:try_start_123b .. :try_end_1263} :catch_414
    .catch Ljava/lang/Exception; {:try_start_123b .. :try_end_1263} :catch_119

    .line 730
    :try_start_1263
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_1267
    .catch Ljava/lang/NumberFormatException; {:try_start_1263 .. :try_end_1267} :catch_1273
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1263 .. :try_end_1267} :catch_414
    .catch Ljava/lang/Exception; {:try_start_1263 .. :try_end_1267} :catch_119

    .line 737
    :try_start_1267
    invoke-direct {v1, v7, v6}, Lcom/android/server/wifi/WifiShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    .line 738
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 739
    invoke-virtual {v1, v2, v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->setHasUserApprovedImsiPrivacyExemptionForCarrier(ZI)V

    const/16 v55, 0x0

    return v55

    .line 732
    :catch_1273
    const-string v0, "Invalid argument to \'imsi-protection-exemption-set-user-approved-for-carrier\' - carrierId must be an Integer"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v2, -0x1

    return v2

    :sswitch_127a
    move-object v9, v13

    .line 620
    const-string v0, "interface-priority-interactive-mode"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 2098
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 2099
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    const v3, -0x4d6ada7d

    if-eq v2, v3, :cond_12be

    const v3, 0x5c13d641

    if-eq v2, v3, :cond_12af

    const v3, 0x639e22e8

    if-eq v2, v3, :cond_129d

    :cond_129a
    move-object/from16 v1, v36

    goto :goto_12ce

    :cond_129d
    const-string v2, "disable"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_129a

    .line 2104
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mInterfaceConflictManager:Lcom/android/server/wifi/InterfaceConflictManager;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {v0, v3, v2}, Lcom/android/server/wifi/InterfaceConflictManager;->setUserApprovalNeededOverride(ZZ)V

    :goto_12ac
    const/16 v55, 0x0

    goto :goto_12cd

    .line 2099
    :cond_12af
    const-string v2, "default"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_129a

    .line 2107
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mInterfaceConflictManager:Lcom/android/server/wifi/InterfaceConflictManager;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2}, Lcom/android/server/wifi/InterfaceConflictManager;->setUserApprovalNeededOverride(ZZ)V

    goto :goto_12ac

    .line 2099
    :cond_12be
    const-string v2, "enable"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_129a

    .line 2101
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mInterfaceConflictManager:Lcom/android/server/wifi/InterfaceConflictManager;

    const/4 v3, 0x1

    invoke-virtual {v0, v3, v3}, Lcom/android/server/wifi/InterfaceConflictManager;->setUserApprovalNeededOverride(ZZ)V

    goto :goto_12ac

    :goto_12cd
    return v55

    .line 2111
    :goto_12ce
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v2, -0x1

    return v2

    :sswitch_12d7
    move-object v9, v13

    .line 620
    const-string v0, "set-ssid-charset"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 2196
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 2197
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v2

    .line 2198
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    invoke-virtual {v1, v0, v2}, Lcom/android/server/wifi/SsidTranslator;->setMockLocaleCharset(Ljava/lang/String;Ljava/nio/charset/Charset;)V

    const/16 v55, 0x0

    return v55

    :sswitch_12f4
    move-object v9, v13

    .line 620
    const-string v0, "aware-stop-publish-subscribe"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 2814
    sget-object v0, Lcom/android/server/wifi/WifiShellCommand;->sDiscoverySession:Landroid/net/wifi/aware/DiscoverySession;

    if-nez v0, :cond_1308

    .line 2815
    const-string v0, "null publish/subscribe session"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v2, -0x1

    return v2

    .line 2818
    :cond_1308
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v1, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda16;

    invoke-direct {v1}, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda16;-><init>()V

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;)Z

    const/16 v55, 0x0

    return v55

    :sswitch_1315
    move-object v9, v13

    .line 620
    const-string v0, "take-bugreport"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 2204
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mDeviceConfig:Lcom/android/server/wifi/DeviceConfigFacade;

    invoke-virtual {v0}, Lcom/android/server/wifi/DeviceConfigFacade;->isInterfaceFailureBugreportEnabled()Z

    move-result v0

    if-eqz v0, :cond_132f

    .line 2205
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiDiagnostics:Lcom/android/server/wifi/WifiDiagnostics;

    const-string v1, "Wifi bugreport test"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiDiagnostics;->takeBugReport(Ljava/lang/String;Ljava/lang/String;)V

    :cond_132f
    const/16 v55, 0x0

    return v55

    :sswitch_1332
    move-object v9, v13

    .line 620
    const-string v0, "set-scan-always-available"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 1127
    invoke-direct {v1, v11, v5}, Lcom/android/server/wifi/WifiShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 1128
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    sget-object v2, Lcom/android/server/wifi/WifiShellCommand;->SHELL_PACKAGE_NAME:Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Lcom/android/server/wifi/WifiServiceImpl;->setScanAlwaysAvailable(ZLjava/lang/String;)V

    const/16 v55, 0x0

    return v55

    :sswitch_1349
    move-object v9, v13

    .line 620
    const-string v0, "dump-native-scans"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 3028
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 3029
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v3

    :goto_135a
    if-eqz v3, :cond_1369

    .line 3032
    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1364

    const/4 v4, 0x1

    goto :goto_136a

    .line 3036
    :cond_1364
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v3
    :try_end_1368
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1267 .. :try_end_1368} :catch_414
    .catch Ljava/lang/Exception; {:try_start_1267 .. :try_end_1368} :catch_119

    goto :goto_135a

    :cond_1369
    const/4 v4, 0x0

    .line 3041
    :goto_136a
    :try_start_136a
    iget-object v2, v1, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v2, v4}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V

    .line 3042
    iget-object v2, v1, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    const/4 v3, 0x0

    invoke-virtual {v2, v0, v3}, Lcom/android/server/wifi/nl80211/Nl80211Native;->getScanResults(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v0
    :try_end_1376
    .catchall {:try_start_136a .. :try_end_1376} :catchall_1390

    .line 3045
    :try_start_1376
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v1, v3}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V

    if-eqz v0, :cond_1388

    .line 3047
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1384

    goto :goto_1388

    .line 3052
    :cond_1384
    invoke-static {v14, v0}, Lcom/android/server/wifi/nl80211/NativeScanResult;->dumpList(Ljava/io/PrintWriter;Ljava/util/List;)V

    return v3

    .line 3048
    :cond_1388
    :goto_1388
    const-string v0, "No scan results"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/16 v55, 0x0

    return v55

    :catchall_1390
    move-exception v0

    .line 3045
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V

    .line 3046
    throw v0

    :sswitch_1398
    move-object v9, v13

    .line 620
    const-string v0, "set-restricted-network-debug"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 1448
    invoke-direct {v1, v11, v5}, Lcom/android/server/wifi/WifiShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 1449
    iget-object v2, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v3, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda26;

    invoke-direct {v3, v1, v0}, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda26;-><init>(Lcom/android/server/wifi/WifiShellCommand;Z)V

    const-string v0, "shell#set-restricted-request-debug"

    invoke-virtual {v2, v3, v0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    const/16 v55, 0x0

    return v55

    :sswitch_13b4
    move-object v9, v13

    .line 620
    const-string v0, "set-pno-scan"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 976
    invoke-direct {v1, v11, v5}, Lcom/android/server/wifi/WifiShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 977
    iget-object v2, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mContext:Landroid/net/wifi/WifiContext;

    .line 978
    invoke-virtual {v1}, Landroid/net/wifi/WifiContext;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    .line 977
    invoke-virtual {v2, v0, v3, v1}, Lcom/android/server/wifi/WifiServiceImpl;->setPnoScanEnabled(ZZLjava/lang/String;)V

    const/16 v55, 0x0

    return v55

    :sswitch_13d0
    move-object v9, v13

    .line 620
    const-string v0, "network-suggestions-set-user-approved"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 711
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 712
    invoke-direct {v1, v7, v6}, Lcom/android/server/wifi/WifiShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    .line 713
    iget-object v3, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v4, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda1;

    invoke-direct {v4, v1, v2, v0}, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/WifiShellCommand;ZLjava/lang/String;)V

    const-string v0, "shell#setHasUserApprovedForApp"

    invoke-virtual {v3, v4, v0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    const/16 v55, 0x0

    return v55

    :sswitch_13f0
    move-object v9, v13

    .line 620
    const-string v0, "enable-scanning"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 1717
    invoke-direct {v1, v11, v5}, Lcom/android/server/wifi/WifiShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 1719
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1414

    .line 1721
    const-string v3, "-h"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_140d

    const/4 v4, 0x1

    goto :goto_1415

    .line 1724
    :cond_140d
    const-string v0, "Invalid argument to \'enable-scanning\' - only allowed option is \'-h\'"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v2, -0x1

    return v2

    :cond_1414
    const/4 v4, 0x0

    .line 1729
    :goto_1415
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mScanRequestProxy:Lcom/android/server/wifi/ScanRequestProxy;

    invoke-virtual {v1, v0, v4}, Lcom/android/server/wifi/ScanRequestProxy;->enableScanning(ZZ)V

    const/16 v55, 0x0

    return v55

    :sswitch_141d
    move-object v9, v13

    .line 620
    const-string v0, "force-country-code"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 1080
    invoke-direct {v1, v11, v5}, Lcom/android/server/wifi/WifiShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1456

    .line 1082
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 1083
    invoke-static {v0}, Lcom/android/server/wifi/WifiCountryCode;->isValid(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_144e

    .line 1084
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v33

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " instead"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v2, -0x1

    return v2

    .line 1089
    :cond_144e
    iget-object v1, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiCountryCode:Lcom/android/server/wifi/WifiCountryCode;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/WifiCountryCode;->setOverrideCountryCode(Ljava/lang/String;)V

    const/16 v55, 0x0

    return v55

    .line 1092
    :cond_1456
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiCountryCode:Lcom/android/server/wifi/WifiCountryCode;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiCountryCode;->clearOverrideCountryCode()V

    const/16 v55, 0x0

    return v55

    :sswitch_145e
    move-object v9, v13

    .line 620
    const-string v0, "clear-pno-request"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 968
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-nez v0, :cond_1474

    .line 969
    const-string v0, "This feature is only supported on SdkLevel T or later."

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v2, -0x1

    return v2

    .line 972
    :cond_1474
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiServiceImpl;->clearExternalPnoScanRequest()V

    const/16 v55, 0x0

    return v55

    :sswitch_147c
    move-object v9, v13

    .line 620
    const-string v0, "set-coex-cell-channels"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 1573
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-nez v0, :cond_1490

    .line 1574
    invoke-virtual {v1, v9}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->handleDefaultCommands(Ljava/lang/String;)I

    move-result v0

    return v0

    .line 1576
    :cond_1490
    iget-object v0, v1, Lcom/android/server/wifi/WifiShellCommand;->mCoexManager:Lcom/android/server/wifi/coex/CoexManager;

    invoke-direct {v1}, Lcom/android/server/wifi/WifiShellCommand;->buildCoexCellChannels()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/coex/CoexManager;->setMockCellChannels(Ljava/util/List;)V
    :try_end_1499
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1376 .. :try_end_1499} :catch_414
    .catch Ljava/lang/Exception; {:try_start_1376 .. :try_end_1499} :catch_119

    const/16 v55, 0x0

    return v55

    :sswitch_149c
    move-object v9, v13

    .line 620
    :try_start_149d
    const-string v0, "aware-publish"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_417

    .line 2635
    sget-object v0, Lcom/android/server/wifi/WifiShellCommand;->sWifiAwareSession:Landroid/net/wifi/aware/WifiAwareSession;
    :try_end_14a7
    .catch Ljava/lang/IllegalArgumentException; {:try_start_149d .. :try_end_14a7} :catch_1523
    .catch Ljava/lang/Exception; {:try_start_149d .. :try_end_14a7} :catch_151e

    if-nez v0, :cond_14b8

    .line 2636
    :try_start_14a9
    const-string v0, "null aware session"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_14ae
    .catch Ljava/lang/IllegalArgumentException; {:try_start_14a9 .. :try_end_14ae} :catch_14b4
    .catch Ljava/lang/Exception; {:try_start_14a9 .. :try_end_14ae} :catch_14b0

    const/4 v2, -0x1

    return v2

    :catch_14b0
    move-exception v0

    const/4 v2, -0x1

    goto/16 :goto_11a

    :catch_14b4
    move-exception v0

    const/4 v2, -0x1

    goto/16 :goto_11f

    :cond_14b8
    const/4 v3, -0x1

    .line 2639
    :try_start_14b9
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2
    :try_end_14bd
    .catch Ljava/lang/IllegalArgumentException; {:try_start_14b9 .. :try_end_14bd} :catch_151a
    .catch Ljava/lang/Exception; {:try_start_14b9 .. :try_end_14bd} :catch_1516

    move v4, v3

    .line 2640
    :try_start_14be
    invoke-direct {v1, v7, v6}, Lcom/android/server/wifi/WifiShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3
    :try_end_14c2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_14be .. :try_end_14c2} :catch_1512
    .catch Ljava/lang/Exception; {:try_start_14be .. :try_end_14c2} :catch_150e

    move v5, v4

    .line 2641
    :try_start_14c3
    invoke-direct {v1, v7, v6}, Lcom/android/server/wifi/WifiShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    .line 2642
    invoke-direct {v1, v7, v6}, Lcom/android/server/wifi/WifiShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    .line 2643
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v7
    :try_end_14cf
    .catch Ljava/lang/IllegalArgumentException; {:try_start_14c3 .. :try_end_14cf} :catch_150a
    .catch Ljava/lang/Exception; {:try_start_14c3 .. :try_end_14cf} :catch_1506

    move v8, v5

    .line 2644
    :try_start_14d0
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v5

    .line 2645
    iget-object v10, v1, Lcom/android/server/wifi/WifiShellCommand;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda13;
    :try_end_14d8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_14d0 .. :try_end_14d8} :catch_1502
    .catch Ljava/lang/Exception; {:try_start_14d0 .. :try_end_14d8} :catch_14fe

    move v12, v8

    move-object v8, v14

    move/from16 v13, v55

    :try_start_14dc
    invoke-direct/range {v0 .. v8}, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda13;-><init>(Lcom/android/server/wifi/WifiShellCommand;Ljava/lang/String;ZZLjava/lang/String;ZLjava/lang/String;Ljava/io/PrintWriter;)V
    :try_end_14df
    .catch Ljava/lang/IllegalArgumentException; {:try_start_14dc .. :try_end_14df} :catch_14fa
    .catch Ljava/lang/Exception; {:try_start_14dc .. :try_end_14df} :catch_14f6

    move-object v1, v8

    .line 2712
    :try_start_14e0
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 2645
    invoke-virtual {v10, v0, v2}, Lcom/android/server/wifi/WifiThreadRunner;->call(Ljava/util/function/Supplier;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_14ef

    return v13

    :cond_14ef
    return v12

    :catch_14f0
    move-exception v0

    goto/16 :goto_2a57

    :catch_14f3
    move-exception v0

    goto/16 :goto_2a61

    :catch_14f6
    move-exception v0

    move-object v1, v8

    goto/16 :goto_2a57

    :catch_14fa
    move-exception v0

    move-object v1, v8

    goto/16 :goto_2a61

    :catch_14fe
    move-exception v0

    move v12, v8

    goto/16 :goto_11a

    :catch_1502
    move-exception v0

    move v12, v8

    goto/16 :goto_11f

    :catch_1506
    move-exception v0

    move v12, v5

    goto/16 :goto_11a

    :catch_150a
    move-exception v0

    move v12, v5

    goto/16 :goto_11f

    :catch_150e
    move-exception v0

    move v12, v4

    goto/16 :goto_11a

    :catch_1512
    move-exception v0

    move v12, v4

    goto/16 :goto_11f

    :catch_1516
    move-exception v0

    move v12, v3

    goto/16 :goto_11a

    :catch_151a
    move-exception v0

    move v12, v3

    goto/16 :goto_11f

    :catch_151e
    move-exception v0

    move-object v1, v14

    const/4 v12, -0x1

    goto/16 :goto_2a57

    :catch_1523
    move-exception v0

    move-object v1, v14

    const/4 v12, -0x1

    goto/16 :goto_2a61

    :sswitch_1528
    move/from16 v12, p1

    move-object v3, v1

    move-object v9, v13

    move-object v1, v14

    move/from16 v13, v55

    .line 620
    const-string v0, "query-interface"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_164b

    .line 2031
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0
    :try_end_153b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_14e0 .. :try_end_153b} :catch_14f3
    .catch Ljava/lang/Exception; {:try_start_14e0 .. :try_end_153b} :catch_14f0

    .line 2034
    :try_start_153b
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_153f
    .catch Ljava/lang/NumberFormatException; {:try_start_153b .. :try_end_153f} :catch_1639
    .catch Ljava/lang/IllegalArgumentException; {:try_start_153b .. :try_end_153f} :catch_14f3
    .catch Ljava/lang/Exception; {:try_start_153b .. :try_end_153f} :catch_14f0

    .line 2040
    :try_start_153f
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    .line 2042
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v4

    .line 2044
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v5

    const/16 v6, 0x82f

    if-eq v5, v6, :cond_1580

    const v6, 0x14200

    if-eq v5, v6, :cond_1576

    const v6, 0x3bc823e

    if-eq v5, v6, :cond_156c

    const v6, 0x78348fe9

    if-eq v5, v6, :cond_1562

    :cond_155e
    move-object/from16 v0, v28

    goto/16 :goto_1631

    :cond_1562
    const-string v5, "DIRECT"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_155e

    const/4 v5, 0x3

    goto :goto_1589

    :cond_156c
    const-string v5, "AWARE"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_155e

    const/4 v5, 0x4

    goto :goto_1589

    :cond_1576
    const-string v5, "STA"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_155e

    move v5, v13

    goto :goto_1589

    :cond_1580
    const-string v5, "AP"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_155e

    const/4 v5, 0x1

    .line 2063
    :goto_1589
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArg()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_15a3

    .line 2065
    const-string v7, "-new"

    invoke-static {v7, v6}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_1599

    const/4 v6, 0x1

    goto :goto_15a4

    :cond_1599
    move-object/from16 v7, v32

    .line 2068
    invoke-virtual {v7, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v12

    :cond_15a3
    move v6, v13

    .line 2072
    :goto_15a4
    iget-object v7, v3, Lcom/android/server/wifi/WifiShellCommand;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    new-instance v8, Landroid/os/WorkSource;

    invoke-direct {v8, v0, v2}, Landroid/os/WorkSource;-><init>(ILjava/lang/String;)V

    .line 2073
    invoke-virtual {v7, v5, v6, v8}, Lcom/android/server/wifi/HalDeviceManager;->reportImpactToCreateIface(IZLandroid/os/WorkSource;)Ljava/util/List;

    move-result-object v0

    .line 2075
    new-instance v2, Lcom/android/server/wifi/WifiShellCommand$13;

    invoke-direct {v2, v3}, Lcom/android/server/wifi/WifiShellCommand$13;-><init>(Lcom/android/server/wifi/WifiShellCommand;)V

    if-nez v0, :cond_15c0

    move-object/from16 v3, v31

    .line 2083
    invoke-virtual {v3, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_1630

    .line 2084
    :cond_15c0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-nez v3, :cond_15dd

    .line 2085
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v30

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " can be created without destroying any other interfaces"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_1630

    .line 2088
    :cond_15dd
    new-instance v3, Ljava/lang/StringBuilder;

    move-object/from16 v5, v29

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " can be created. Following interfaces will be destroyed:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2090
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_15f7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1630

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/Pair;

    .line 2091
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "    Type="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", WS="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_15f7

    :cond_1630
    :goto_1630
    return v13

    .line 2058
    :goto_1631
    invoke-virtual {v0, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v12

    .line 2036
    :catch_1639
    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v3, v27

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v12

    :cond_164b
    move-object v10, v3

    goto/16 :goto_2a52

    :sswitch_164e
    move/from16 v12, p1

    move-object v3, v1

    move-object v9, v13

    move-object v1, v14

    move/from16 v13, v55

    .line 620
    const-string v0, "get-last-caller-info"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_164b

    .line 787
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 788
    iget-object v2, v3, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    new-instance v4, Lcom/android/server/wifi/WifiShellCommand$3;

    invoke-direct {v4, v3, v0}, Lcom/android/server/wifi/WifiShellCommand$3;-><init>(Lcom/android/server/wifi/WifiShellCommand;I)V

    invoke-virtual {v2, v0, v4}, Lcom/android/server/wifi/WifiServiceImpl;->getLastCallerInfoForApi(ILandroid/net/wifi/ILastCallerListener;)V

    return v13

    :sswitch_1670
    move/from16 v12, p1

    move-object v3, v1

    move-object v9, v13

    move-object v1, v14

    move/from16 v13, v55

    .line 620
    const-string v0, "set-pno-request"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_164b

    .line 920
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-nez v0, :cond_168b

    .line 921
    const-string v0, "This feature is only supported on SdkLevel T or later."

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v12

    .line 924
    :cond_168b
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 926
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/wifi/WifiSsid;->fromString(Ljava/lang/String;)Landroid/net/wifi/WifiSsid;

    move-result-object v0

    .line 927
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_16bf

    .line 929
    const-string v4, "-f"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16b9

    .line 930
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    goto :goto_16c0

    .line 932
    :cond_16b9
    const-string v0, "Invalid argument to \'set-pno-request\' - only allowed option is \'-f\'"

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v12

    :cond_16bf
    move v4, v12

    :goto_16c0
    if-ne v4, v12, :cond_16c7

    .line 937
    new-array v2, v13, [I

    :goto_16c4
    move-object/from16 v18, v2

    goto :goto_16cc

    :cond_16c7
    filled-new-array {v4}, [I

    move-result-object v2

    goto :goto_16c4

    .line 938
    :goto_16cc
    new-instance v2, Lcom/android/server/wifi/WifiShellCommand$4;

    invoke-direct {v2, v3}, Lcom/android/server/wifi/WifiShellCommand$4;-><init>(Lcom/android/server/wifi/WifiShellCommand;)V

    .line 961
    new-instance v4, Ljava/lang/StringBuilder;

    move-object/from16 v5, v26

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 962
    iget-object v14, v3, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    new-instance v15, Landroid/os/Binder;

    invoke-direct {v15}, Landroid/os/Binder;-><init>()V

    const/4 v4, 0x1

    new-array v4, v4, [Landroid/net/wifi/WifiSsid;

    aput-object v0, v4, v13

    .line 963
    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v17

    iget-object v0, v3, Lcom/android/server/wifi/WifiShellCommand;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v0}, Landroid/net/wifi/WifiContext;->getOpPackageName()Ljava/lang/String;

    move-result-object v19

    iget-object v0, v3, Lcom/android/server/wifi/WifiShellCommand;->mContext:Landroid/net/wifi/WifiContext;

    .line 964
    invoke-virtual {v0}, Landroid/net/wifi/WifiContext;->getAttributionTag()Ljava/lang/String;

    move-result-object v20

    move-object/from16 v16, v2

    .line 962
    invoke-virtual/range {v14 .. v20}, Lcom/android/server/wifi/WifiServiceImpl;->setExternalPnoScanRequest(Landroid/os/IBinder;Landroid/net/wifi/IPnoScanResultsCallback;Ljava/util/List;[ILjava/lang/String;Ljava/lang/String;)V

    return v13

    :sswitch_1704
    move/from16 v12, p1

    move-object v3, v1

    move-object v9, v13

    move-object v1, v14

    move/from16 v13, v55

    .line 620
    const-string v0, "get-country-code"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_164b

    .line 1097
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v22

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v3, Lcom/android/server/wifi/WifiShellCommand;->mWifiCountryCode:Lcom/android/server/wifi/WifiCountryCode;

    .line 1098
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiCountryCode;->getCountryCode()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1097
    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v13

    :sswitch_172b
    move/from16 v12, p1

    move-object v3, v1

    move-object v9, v13

    move-object v1, v14

    move/from16 v13, v55

    .line 620
    const-string v0, "get-cached-scan-data"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_164b

    .line 2419
    iget-object v0, v3, Lcom/android/server/wifi/WifiShellCommand;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 2420
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiNative;->getCachedScanResultsFromAllClientIfaces()Landroid/net/wifi/WifiScanner$ScanData;

    move-result-object v0

    .line 2422
    invoke-virtual {v0}, Landroid/net/wifi/WifiScanner$ScanData;->getResults()[Landroid/net/wifi/ScanResult;

    move-result-object v2

    array-length v2, v2

    if-lez v2, :cond_175c

    .line 2423
    const-string v2, "Successfully get cached scan data: "

    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2424
    invoke-virtual {v0}, Landroid/net/wifi/WifiScanner$ScanData;->getResults()[Landroid/net/wifi/ScanResult;

    move-result-object v0

    array-length v2, v0

    move v4, v13

    :goto_1752
    if-ge v4, v2, :cond_1761

    aget-object v3, v0, v4

    .line 2425
    invoke-virtual {v1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_1752

    .line 2428
    :cond_175c
    const-string v0, "Cached scan data is empty"

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :cond_1761
    return v13

    :sswitch_1762
    move/from16 v12, p1

    move-object v3, v1

    move-object v9, v13

    move-object v1, v14

    move/from16 v13, v55

    .line 620
    const-string v0, "stop-faking-scans"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_164b

    .line 1714
    iget-object v0, v3, Lcom/android/server/wifi/WifiShellCommand;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiNative;->stopFakingScanDetails()V

    return v13

    :sswitch_1777
    move/from16 v12, p1

    move-object v3, v1

    move-object v9, v13

    move-object v1, v14

    move/from16 v13, v55

    .line 620
    const-string v0, "status"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_164b

    .line 1294
    invoke-direct {v3, v1}, Lcom/android/server/wifi/WifiShellCommand;->printStatus(Ljava/io/PrintWriter;)V

    return v13

    :sswitch_178a
    move/from16 v12, p1

    move-object v3, v1

    move-object v9, v13

    move-object v1, v14

    move/from16 v13, v55

    .line 620
    const-string v0, "get-wifi-supported-features"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_164b

    .line 1182
    iget-object v0, v3, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiServiceImpl;->getSupportedFeaturesString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v13

    :sswitch_17a3
    move/from16 v12, p1

    move-object v3, v1

    move-object v9, v13

    move-object v1, v14

    move/from16 v13, v55

    .line 620
    const-string v0, "set-mock-wifimodem-service"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_164b

    const/4 v5, 0x0

    .line 2484
    :goto_17b3
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_17d5

    .line 2485
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    const/16 v4, 0x5e6

    if-eq v2, v4, :cond_17c2

    goto :goto_17cf

    :cond_17c2
    const-string v2, "-s"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17cf

    .line 2487
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v5

    goto :goto_17b3

    .line 2491
    :cond_17cf
    :goto_17cf
    const-string v0, "set-mock-wifimodem-service requires \'-s\' option"

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v12

    .line 2495
    :cond_17d5
    iget-object v0, v3, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-virtual {v0, v5}, Lcom/android/server/wifi/WifiServiceImpl;->setMockWifiService(Ljava/lang/String;)V

    move-object/from16 v0, v42

    .line 2497
    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    return v13

    :sswitch_17e0
    move/from16 v12, p1

    move-object v3, v1

    move-object v9, v13

    move-object v1, v14

    move/from16 v13, v55

    .line 620
    const-string v0, "list-interface-names"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_164b

    .line 2905
    iget-object v0, v3, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->getInterfaceNames()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_17fd

    .line 2907
    const-string v0, "Failed to get interface names"

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v12

    .line 2910
    :cond_17fd
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1801
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1811

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 2911
    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_1801

    :cond_1811
    return v13

    :sswitch_1812
    move/from16 v12, p1

    move-object v3, v1

    move-object v9, v13

    move-object v1, v14

    move/from16 v13, v55

    .line 620
    const-string v0, "add-local-disconnection-status-listener"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_164b

    .line 1490
    iget-object v0, v3, Lcom/android/server/wifi/WifiShellCommand;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v2, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda3;

    invoke-direct {v2, v3}, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/WifiShellCommand;)V

    const-string v3, "shell#add-local-disconnection-status-listener"

    invoke-virtual {v0, v2, v3}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return v13

    :sswitch_182e
    move/from16 v12, p1

    move-object v3, v1

    move-object v9, v13

    move-object v1, v14

    move/from16 v13, v55

    .line 620
    const-string v0, "force-hi-perf-mode"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_164b

    .line 697
    invoke-direct {v3, v11, v5}, Lcom/android/server/wifi/WifiShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 698
    iget-object v2, v3, Lcom/android/server/wifi/WifiShellCommand;->mWifiLockManager:Lcom/android/server/wifi/WifiLockManager;

    invoke-virtual {v2, v0}, Lcom/android/server/wifi/WifiLockManager;->forceHiPerfMode(Z)Z

    move-result v0

    if-nez v0, :cond_184e

    .line 699
    const-string v0, "Command execution failed"

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :cond_184e
    return v13

    :sswitch_184f
    move/from16 v12, p1

    move-object v3, v1

    move-object v9, v13

    move-object v1, v14

    move/from16 v13, v55

    .line 620
    const-string v0, "get-device-wiphy-capabilities"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_164b

    .line 2915
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 2916
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v4

    :goto_1866
    if-eqz v4, :cond_1875

    .line 2919
    invoke-virtual {v4, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1870

    const/4 v4, 0x1

    goto :goto_1876

    .line 2923
    :cond_1870
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v4
    :try_end_1874
    .catch Ljava/lang/IllegalArgumentException; {:try_start_153f .. :try_end_1874} :catch_14f3
    .catch Ljava/lang/Exception; {:try_start_153f .. :try_end_1874} :catch_14f0

    goto :goto_1866

    :cond_1875
    move v4, v13

    .line 2927
    :goto_1876
    :try_start_1876
    iget-object v2, v3, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v2, v4}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V

    .line 2928
    iget-object v2, v3, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v2, v0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->getDeviceWiphyCapabilities(Ljava/lang/String;)Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;

    move-result-object v0
    :try_end_1881
    .catchall {:try_start_1876 .. :try_end_1881} :catchall_1892

    .line 2930
    :try_start_1881
    iget-object v2, v3, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v2, v13}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V

    if-nez v0, :cond_188e

    .line 2933
    const-string v0, "Failed to get device wiphy capabilities"

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v12

    .line 2936
    :cond_188e
    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    return v13

    :catchall_1892
    move-exception v0

    .line 2930
    iget-object v2, v3, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v2, v13}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V

    .line 2931
    throw v0

    :sswitch_1899
    move/from16 v12, p1

    move-object v3, v1

    move-object v9, v13

    move-object v1, v14

    move/from16 v13, v55

    .line 620
    const-string v0, "imsi-protection-exemption-clear-user-approved-for-carrier"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_164b

    .line 759
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0
    :try_end_18ac
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1881 .. :try_end_18ac} :catch_14f3
    .catch Ljava/lang/Exception; {:try_start_1881 .. :try_end_18ac} :catch_14f0

    .line 761
    :try_start_18ac
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 762
    iget-object v2, v3, Lcom/android/server/wifi/WifiShellCommand;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v5, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda12;

    invoke-direct {v5, v3, v0}, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda12;-><init>(Lcom/android/server/wifi/WifiShellCommand;I)V

    invoke-virtual {v4, v9}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v5, v0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z
    :try_end_18be
    .catch Ljava/lang/NumberFormatException; {:try_start_18ac .. :try_end_18be} :catch_18bf
    .catch Ljava/lang/IllegalArgumentException; {:try_start_18ac .. :try_end_18be} :catch_14f3
    .catch Ljava/lang/Exception; {:try_start_18ac .. :try_end_18be} :catch_14f0

    return v13

    .line 766
    :catch_18bf
    :try_start_18bf
    const-string v0, "Invalid argument to \'imsi-protection-exemption-clear-user-approved-for-carrier\' - \'carrierId\' must be an Integer"

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v12

    :sswitch_18c5
    move/from16 v12, p1

    move-object v3, v1

    move-object v9, v13

    move-object v1, v14

    move/from16 v13, v55

    .line 620
    const-string v0, "clear-all-suggestions"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_164b

    .line 1420
    iget-object v0, v3, Lcom/android/server/wifi/WifiShellCommand;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v2, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda25;

    invoke-direct {v2, v3}, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda25;-><init>(Lcom/android/server/wifi/WifiShellCommand;)V

    const-string v3, "shell#clear-all-suggestions"

    invoke-virtual {v0, v2, v3}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return v13

    :sswitch_18e1
    move/from16 v12, p1

    move-object v3, v1

    move-object v9, v13

    move-object v1, v14

    move/from16 v13, v55

    .line 620
    const-string v0, "get-allowed-channel"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_164b

    .line 2210
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2213
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0xf

    move v15, v4

    :goto_18fc
    if-eqz v2, :cond_1928

    .line 2215
    const-string v4, "-b"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1913

    .line 2216
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v15

    .line 2221
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v2

    goto :goto_18fc

    .line 2218
    :cond_1913
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Ignoring unknown option: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_1927
    .catch Ljava/lang/IllegalArgumentException; {:try_start_18bf .. :try_end_1927} :catch_14f3
    .catch Ljava/lang/Exception; {:try_start_18bf .. :try_end_1927} :catch_14f0

    return v12

    .line 2225
    :cond_1928
    :try_start_1928
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 2226
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v4

    if-eqz v4, :cond_19c4

    .line 2227
    const-string v4, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    iget-object v5, v3, Lcom/android/server/wifi/WifiShellCommand;->mContext:Landroid/net/wifi/WifiContext;

    .line 2228
    invoke-virtual {v5}, Landroid/net/wifi/WifiContext;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v5

    .line 2227
    invoke-virtual {v2, v4, v5}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 2235
    iget-object v4, v3, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    sget-object v20, Lcom/android/server/wifi/WifiShellCommand;->SHELL_PACKAGE_NAME:Ljava/lang/String;

    const/16 v17, 0xf

    const/16 v18, 0x1

    const/16 v19, 0x0

    move-object/from16 v21, v2

    move-object/from16 v16, v4

    invoke-virtual/range {v16 .. v21}, Lcom/android/server/wifi/WifiServiceImpl;->getUsableChannels(IIILjava/lang/String;Landroid/os/Bundle;)Ljava/util/List;
    :try_end_194f
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_1928 .. :try_end_194f} :catch_19d0
    .catch Ljava/lang/SecurityException; {:try_start_1928 .. :try_end_194f} :catch_19ca
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1928 .. :try_end_194f} :catch_14f3
    .catch Ljava/lang/Exception; {:try_start_1928 .. :try_end_194f} :catch_14f0

    move-object/from16 v19, v21

    .line 2239
    :try_start_1951
    sget-object v2, Lcom/android/server/wifi/WifiShellCommand;->OP_MODE_LIST:[I

    array-length v4, v2

    move v5, v13

    :goto_1955
    if-ge v5, v4, :cond_1a0b

    aget v16, v2, v5

    .line 2240
    iget-object v14, v3, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    sget-object v18, Lcom/android/server/wifi/WifiShellCommand;->SHELL_PACKAGE_NAME:Ljava/lang/String;

    const/16 v17, 0x0

    .line 2241
    invoke-virtual/range {v14 .. v19}, Lcom/android/server/wifi/WifiServiceImpl;->getUsableChannels(IIILjava/lang/String;Landroid/os/Bundle;)Ljava/util/List;

    move-result-object v6

    move/from16 v7, v16

    .line 2244
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_196a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1951 .. :try_end_196a} :catch_19af
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_1951 .. :try_end_196a} :catch_19d0
    .catch Ljava/lang/SecurityException; {:try_start_1951 .. :try_end_196a} :catch_19ca
    .catch Ljava/lang/Exception; {:try_start_1951 .. :try_end_196a} :catch_14f0

    .line 2245
    :try_start_196a
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_196e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_198b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/net/wifi/WifiAvailableChannel;

    .line 2246
    invoke-virtual {v6}, Landroid/net/wifi/WifiAvailableChannel;->getFrequencyMhz()I

    move-result v6

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " "

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_196e

    :catch_1987
    move-object v0, v8

    goto :goto_19d0

    :catch_1989
    move-object v0, v8

    goto :goto_19af

    .line 2248
    :cond_198b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Allowed ch in "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {v3, v7}, Lcom/android/server/wifi/WifiShellCommand;->getOpModeName(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " mode:\n"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_19ab
    .catch Ljava/lang/IllegalArgumentException; {:try_start_196a .. :try_end_19ab} :catch_1989
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_196a .. :try_end_19ab} :catch_1987
    .catch Ljava/lang/SecurityException; {:try_start_196a .. :try_end_19ab} :catch_19ca
    .catch Ljava/lang/Exception; {:try_start_196a .. :try_end_19ab} :catch_14f0

    add-int/lit8 v5, v5, 0x1

    move-object v0, v8

    goto :goto_1955

    .line 2252
    :catch_19af
    :goto_19af
    :try_start_19af
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Invalid band: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v12

    .line 2230
    :cond_19c4
    new-instance v2, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v2}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v2
    :try_end_19ca
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_19af .. :try_end_19ca} :catch_19d0
    .catch Ljava/lang/SecurityException; {:try_start_19af .. :try_end_19ca} :catch_19ca
    .catch Ljava/lang/IllegalArgumentException; {:try_start_19af .. :try_end_19ca} :catch_14f3
    .catch Ljava/lang/Exception; {:try_start_19af .. :try_end_19ca} :catch_14f0

    .line 2269
    :catch_19ca
    :try_start_19ca
    const-string v0, "Permission is required."

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v12

    .line 2256
    :catch_19d0
    :goto_19d0
    iget-object v2, v3, Lcom/android/server/wifi/WifiShellCommand;->mContext:Landroid/net/wifi/WifiContext;

    const-class v3, Landroid/net/wifi/WifiScanner;

    invoke-virtual {v2, v3}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/WifiScanner;
    :try_end_19da
    .catch Ljava/lang/IllegalArgumentException; {:try_start_19ca .. :try_end_19da} :catch_14f3
    .catch Ljava/lang/Exception; {:try_start_19ca .. :try_end_19da} :catch_14f0

    .line 2258
    :try_start_19da
    invoke-virtual {v2, v15}, Landroid/net/wifi/WifiScanner;->getAvailableChannels(I)Ljava/util/List;

    move-result-object v2

    .line 2260
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_19e2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_19f7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 2261
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_19e2

    .line 2263
    :cond_19f7
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Allowed ch in all modes:\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_1a0b
    .catch Ljava/lang/SecurityException; {:try_start_19da .. :try_end_1a0b} :catch_1a0c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_19da .. :try_end_1a0b} :catch_14f3
    .catch Ljava/lang/Exception; {:try_start_19da .. :try_end_1a0b} :catch_14f0

    :cond_1a0b
    return v13

    .line 2265
    :catch_1a0c
    :try_start_1a0c
    const-string v0, "Permission is required."

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v12

    :sswitch_1a12
    move/from16 v12, p1

    move-object v3, v1

    move-object v9, v13

    move-object v1, v14

    move/from16 v13, v55

    .line 620
    const-string v0, "get-max-scan-ssids"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_164b

    .line 2940
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 2941
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v4

    :goto_1a29
    if-eqz v4, :cond_1a38

    .line 2944
    invoke-virtual {v4, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1a33

    const/4 v4, 0x1

    goto :goto_1a39

    .line 2948
    :cond_1a33
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v4
    :try_end_1a37
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1a0c .. :try_end_1a37} :catch_14f3
    .catch Ljava/lang/Exception; {:try_start_1a0c .. :try_end_1a37} :catch_14f0

    goto :goto_1a29

    :cond_1a38
    move v4, v13

    .line 2952
    :goto_1a39
    :try_start_1a39
    iget-object v2, v3, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v2, v4}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V

    .line 2953
    iget-object v2, v3, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v2, v0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->getMaxSsidsPerScan(Ljava/lang/String;)I

    move-result v0
    :try_end_1a44
    .catchall {:try_start_1a39 .. :try_end_1a44} :catchall_1a4d

    .line 2955
    :try_start_1a44
    iget-object v2, v3, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v2, v13}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V

    .line 2957
    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(I)V

    return v13

    :catchall_1a4d
    move-exception v0

    .line 2955
    iget-object v2, v3, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v2, v13}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V

    .line 2956
    throw v0

    :sswitch_1a54
    move/from16 v12, p1

    move-object v3, v1

    move-object v9, v13

    move-object v1, v14

    move/from16 v13, v55

    .line 620
    const-string v0, "set-wifi-enabled"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_164b

    .line 1112
    invoke-direct {v3, v11, v5}, Lcom/android/server/wifi/WifiShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 1113
    iget-object v2, v3, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    sget-object v3, Lcom/android/server/wifi/WifiShellCommand;->SHELL_PACKAGE_NAME:Ljava/lang/String;

    invoke-virtual {v2, v3, v0}, Lcom/android/server/wifi/WifiServiceImpl;->setWifiEnabled(Ljava/lang/String;Z)Z

    return v13

    :sswitch_1a6f
    move/from16 v12, p1

    move-object v3, v1

    move-object v9, v13

    move-object v1, v14

    move/from16 v13, v55

    .line 620
    const-string v0, "aware-teardown"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_164b

    .line 2870
    sget-object v0, Lcom/android/server/wifi/WifiShellCommand;->sWifiAwareSession:Landroid/net/wifi/aware/WifiAwareSession;

    if-nez v0, :cond_1a88

    .line 2871
    const-string v0, "null aware session"

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v12

    .line 2874
    :cond_1a88
    iget-object v0, v3, Lcom/android/server/wifi/WifiShellCommand;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v2, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda19;

    invoke-direct {v2}, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda19;-><init>()V

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;)Z

    return v13

    :sswitch_1a93
    move/from16 v12, p1

    move-object v3, v1

    move-object v9, v13

    move-object v1, v14

    move/from16 v13, v55

    .line 620
    const-string v0, "list-networks"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_164b

    .line 1204
    iget-object v0, v3, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    sget-object v2, Lcom/android/server/wifi/WifiShellCommand;->SHELL_PACKAGE_NAME:Ljava/lang/String;

    const/4 v5, 0x0

    .line 1205
    invoke-virtual {v0, v2, v5, v13}, Lcom/android/server/wifi/WifiServiceImpl;->getConfiguredNetworks(Ljava/lang/String;Ljava/lang/String;Z)Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    move-result-object v0

    if-eqz v0, :cond_1b08

    .line 1206
    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;->getList()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1ab8

    goto :goto_1b08

    .line 1209
    :cond_1ab8
    const-string v2, "Network Id      SSID                         Security type"

    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1210
    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;->getList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1ac5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1b0d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/WifiConfiguration;

    .line 1211
    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration;->getSecurityParamsList()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v3

    new-instance v4, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda23;

    invoke-direct {v4}, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda23;-><init>()V

    .line 1212
    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v3

    const-string v4, "/"

    .line 1215
    invoke-static {v4}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 1216
    const-string v4, "%-12d %-32s %-4s"

    iget v5, v2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 1217
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-object v2, v2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-static {v2}, Landroid/net/wifi/WifiInfo;->sanitizeSsid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v5, v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    .line 1216
    invoke-static {v4, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_1ac5

    .line 1207
    :cond_1b08
    :goto_1b08
    const-string v0, "No networks"

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :cond_1b0d
    return v13

    :sswitch_1b0e
    move/from16 v12, p1

    move-object v3, v1

    move-object v9, v13

    move-object v1, v14

    move/from16 v13, v55

    .line 620
    const-string v0, "start-nl80211-scan"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_164b

    .line 3102
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v15

    .line 3104
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3105
    new-instance v4, Landroid/os/Bundle;

    invoke-direct {v4}, Landroid/os/Bundle;-><init>()V

    .line 3107
    new-instance v5, Landroid/util/ArraySet;

    invoke-direct {v5}, Landroid/util/ArraySet;-><init>()V

    .line 3109
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v6

    move v7, v13

    const/16 v16, 0x2

    :goto_1b37
    if-eqz v6, :cond_1c58

    .line 3111
    invoke-virtual {v6}, Ljava/lang/Object;->hashCode()I

    move-result v8

    const/16 v10, 0x5d9

    if-eq v8, v10, :cond_1c0d

    const/16 v10, 0x5db

    if-eq v8, v10, :cond_1be5

    const/16 v10, 0x5e1

    if-eq v8, v10, :cond_1bdd

    const/16 v10, 0x5e5

    if-eq v8, v10, :cond_1bce

    const/16 v10, 0x5e7

    if-eq v8, v10, :cond_1b74

    const/16 v10, 0x5e9

    if-eq v8, v10, :cond_1b57

    goto/16 :goto_1c43

    :cond_1b57
    const-string v8, "-v"

    invoke-virtual {v6, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1c43

    .line 3140
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v6
    :try_end_1b63
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1a44 .. :try_end_1b63} :catch_14f3
    .catch Ljava/lang/Exception; {:try_start_1a44 .. :try_end_1b63} :catch_14f0

    .line 3142
    :try_start_1b63
    const-string v8, "android.net.wifi.nl80211.extra.SCANNING_PARAM_VENDOR_IES"

    .line 3144
    invoke-static {v6}, Llibcore/util/HexEncoding;->decode(Ljava/lang/String;)[B

    move-result-object v6

    .line 3142
    invoke-virtual {v4, v8, v6}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V
    :try_end_1b6c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1b63 .. :try_end_1b6c} :catch_1b6e
    .catch Ljava/lang/Exception; {:try_start_1b63 .. :try_end_1b6c} :catch_14f0

    goto/16 :goto_1c3d

    .line 3146
    :catch_1b6e
    :try_start_1b6e
    const-string v0, "Invalid hex string for vendor IEs."

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v12

    .line 3111
    :cond_1b74
    const-string v8, "-t"

    invoke-virtual {v6, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1c43

    .line 3114
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    .line 3115
    invoke-virtual {v6}, Ljava/lang/Object;->hashCode()I

    move-result v8

    const v10, -0x46b8bd0a

    if-eq v8, v10, :cond_1bac

    const v10, -0x28fe3fa6

    if-eq v8, v10, :cond_1ba2

    const v10, 0x31ec0313

    if-eq v8, v10, :cond_1b98

    goto :goto_1bb9

    :cond_1b98
    const-string v8, "low_latency"

    invoke-virtual {v6, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1bb9

    move v6, v13

    goto :goto_1bb5

    :cond_1ba2
    const-string v8, "low_power"

    invoke-virtual {v6, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1bb9

    const/4 v6, 0x1

    goto :goto_1bb5

    :cond_1bac
    const-string v8, "high_accuracy"

    invoke-virtual {v6, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1bb9

    const/4 v6, 0x2

    :goto_1bb5
    move/from16 v16, v6

    goto/16 :goto_1c3d

    .line 3126
    :cond_1bb9
    :goto_1bb9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid scan type: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v12

    .line 3111
    :cond_1bce
    const-string v8, "-r"

    invoke-virtual {v6, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1c43

    .line 3137
    const-string v6, "android.net.wifi.nl80211.SCANNING_PARAM_ENABLE_6GHZ_RNR"

    const/4 v8, 0x1

    invoke-virtual {v4, v6, v8}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    goto :goto_1c3d

    .line 3111
    :cond_1bdd
    invoke-virtual {v6, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1c43

    const/4 v7, 0x1

    goto :goto_1c3d

    :cond_1be5
    const-string v8, "-h"

    invoke-virtual {v6, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1c43

    .line 3132
    :goto_1bed
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->peekNextArg()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_1c3d

    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->peekNextArg()Ljava/lang/String;

    move-result-object v6

    const-string v8, "-"

    invoke-virtual {v6, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_1c3d

    .line 3134
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v6

    sget-object v8, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v6, v8}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v6

    .line 3133
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1bed

    .line 3111
    :cond_1c0d
    const-string v8, "-f"

    invoke-virtual {v6, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1c43

    .line 3151
    :goto_1c15
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->peekNextArg()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_1c3d

    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->peekNextArg()Ljava/lang/String;

    move-result-object v6

    const-string v8, "-"

    invoke-virtual {v6, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6
    :try_end_1c25
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1b6e .. :try_end_1c25} :catch_14f3
    .catch Ljava/lang/Exception; {:try_start_1b6e .. :try_end_1c25} :catch_14f0

    if-nez v6, :cond_1c3d

    .line 3153
    :try_start_1c27
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_1c36
    .catch Ljava/lang/NumberFormatException; {:try_start_1c27 .. :try_end_1c36} :catch_1c37
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1c27 .. :try_end_1c36} :catch_14f3
    .catch Ljava/lang/Exception; {:try_start_1c27 .. :try_end_1c36} :catch_14f0

    goto :goto_1c15

    .line 3155
    :catch_1c37
    :try_start_1c37
    const-string v0, "Invalid frequency argument, must be an integer."

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v12

    .line 3166
    :cond_1c3d
    :goto_1c3d
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v6

    goto/16 :goto_1b37

    .line 3162
    :cond_1c43
    :goto_1c43
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid option: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_1c57
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1c37 .. :try_end_1c57} :catch_14f3
    .catch Ljava/lang/Exception; {:try_start_1c37 .. :try_end_1c57} :catch_14f0

    return v12

    .line 3171
    :cond_1c58
    :try_start_1c58
    iget-object v2, v3, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v2, v7}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V

    .line 3172
    iget-object v14, v3, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    move-object/from16 v18, v0

    move-object/from16 v19, v4

    move-object/from16 v17, v5

    invoke-virtual/range {v14 .. v19}, Lcom/android/server/wifi/nl80211/Nl80211Native;->startScan(Ljava/lang/String;ILjava/util/Set;Ljava/util/List;Landroid/os/Bundle;)I

    move-result v0
    :try_end_1c69
    .catchall {:try_start_1c58 .. :try_end_1c69} :catchall_1ca4

    .line 3175
    :try_start_1c69
    iget-object v2, v3, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v2, v13}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V

    const/16 v2, -0x9

    if-eq v0, v2, :cond_1c8d

    const/4 v2, -0x8

    if-eq v0, v2, :cond_1c8a

    const/4 v2, -0x6

    if-eq v0, v2, :cond_1c87

    if-eq v0, v12, :cond_1c84

    if-eqz v0, :cond_1c81

    .line 3195
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_1c8f

    .line 3192
    :cond_1c81
    const-string v0, "SUCCEEDED"

    goto :goto_1c8f

    .line 3189
    :cond_1c84
    const-string v0, "UNSPECIFIED"

    goto :goto_1c8f

    .line 3183
    :cond_1c87
    const-string v0, "BUSY"

    goto :goto_1c8f

    .line 3186
    :cond_1c8a
    const-string v0, "NO_DEVICE"

    goto :goto_1c8f

    .line 3180
    :cond_1c8d
    const-string v0, "INVALID_ARGS"

    .line 3198
    :goto_1c8f
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Result: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v13

    :catchall_1ca4
    move-exception v0

    .line 3175
    iget-object v2, v3, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v2, v13}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V

    .line 3176
    throw v0

    :sswitch_1cab
    move/from16 v12, p1

    move-object v3, v1

    move-object v9, v13

    move-object v1, v14

    move/from16 v13, v55

    .line 620
    const-string v0, "set-emergency-scan-request"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_164b

    .line 1654
    invoke-direct {v3, v11, v5}, Lcom/android/server/wifi/WifiShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 1655
    iget-object v2, v3, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-virtual {v2, v0}, Lcom/android/server/wifi/WifiServiceImpl;->setEmergencyScanRequestInProgress(Z)V

    return v13

    :sswitch_1cc4
    move/from16 v12, p1

    move-object v3, v1

    move-object v9, v13

    move-object v1, v14

    move-object/from16 v8, v51

    move/from16 v13, v55

    .line 620
    const-string v0, "add-fake-scan"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_164b

    .line 1663
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1cea

    .line 1664
    invoke-virtual {v0, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1cea

    .line 1666
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Llibcore/util/HexEncoding;->decode(Ljava/lang/String;)[B

    move-result-object v0

    goto :goto_1cf4

    .line 1667
    :cond_1cea
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 1665
    :goto_1cf4
    invoke-static {v0}, Landroid/net/wifi/WifiSsid;->fromBytes([B)Landroid/net/wifi/WifiSsid;

    move-result-object v28

    .line 1668
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 1669
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v30

    .line 1672
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2
    :try_end_1d04
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1c69 .. :try_end_1d04} :catch_14f3
    .catch Ljava/lang/Exception; {:try_start_1c69 .. :try_end_1d04} :catch_14f0

    .line 1674
    :try_start_1d04
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4
    :try_end_1d08
    .catch Ljava/lang/NumberFormatException; {:try_start_1d04 .. :try_end_1d08} :catch_1d6a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1d04 .. :try_end_1d08} :catch_14f3
    .catch Ljava/lang/Exception; {:try_start_1d04 .. :try_end_1d08} :catch_14f0

    if-gtz v4, :cond_1d1b

    .line 1682
    :try_start_1d0a
    new-instance v5, Ljava/lang/StringBuilder;

    move-object/from16 v6, v25

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1685
    :cond_1d1b
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2
    :try_end_1d1f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1d0a .. :try_end_1d1f} :catch_14f3
    .catch Ljava/lang/Exception; {:try_start_1d0a .. :try_end_1d1f} :catch_14f0

    .line 1687
    :try_start_1d1f
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v31
    :try_end_1d23
    .catch Ljava/lang/NumberFormatException; {:try_start_1d1f .. :try_end_1d23} :catch_1d58
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1d1f .. :try_end_1d23} :catch_14f3
    .catch Ljava/lang/Exception; {:try_start_1d1f .. :try_end_1d23} :catch_14f0

    .line 1694
    :try_start_1d23
    new-instance v2, Landroid/net/wifi/ScanResult$InformationElement;

    .line 1697
    invoke-virtual/range {v28 .. v28}, Landroid/net/wifi/WifiSsid;->getBytes()[B

    move-result-object v5

    invoke-direct {v2, v13, v13, v5}, Landroid/net/wifi/ScanResult$InformationElement;-><init>(II[B)V

    const/4 v8, 0x1

    .line 1698
    new-array v5, v8, [Landroid/net/wifi/ScanResult$InformationElement;

    aput-object v2, v5, v13

    .line 1700
    new-instance v26, Lcom/android/server/wifi/ScanDetail;

    new-instance v2, Lcom/android/server/wifi/hotspot2/NetworkDetail;

    const/4 v6, 0x0

    invoke-direct {v2, v0, v5, v6, v4}, Lcom/android/server/wifi/hotspot2/NetworkDetail;-><init>(Ljava/lang/String;[Landroid/net/wifi/ScanResult$InformationElement;Ljava/util/List;I)V

    .line 1702
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    const-wide/16 v10, 0x3e8

    mul-long v33, v6, v10

    const/16 v36, 0x0

    const/16 v37, 0x0

    move-object/from16 v29, v0

    move-object/from16 v27, v2

    move/from16 v32, v4

    move-object/from16 v35, v5

    invoke-direct/range {v26 .. v37}, Lcom/android/server/wifi/ScanDetail;-><init>(Lcom/android/server/wifi/hotspot2/NetworkDetail;Landroid/net/wifi/WifiSsid;Ljava/lang/String;Ljava/lang/String;IIJ[Landroid/net/wifi/ScanResult$InformationElement;Ljava/util/List;[B)V

    move-object/from16 v0, v26

    .line 1703
    iget-object v2, v3, Lcom/android/server/wifi/WifiShellCommand;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v2, v0}, Lcom/android/server/wifi/WifiNative;->addFakeScanDetail(Lcom/android/server/wifi/ScanDetail;)V

    return v13

    .line 1689
    :catch_1d58
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v3, v24

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v12

    .line 1676
    :catch_1d6a
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v3, v23

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v12

    :sswitch_1d7c
    move/from16 v12, p1

    move-object v3, v1

    move-object v9, v13

    move-object v1, v14

    move/from16 v13, v55

    .line 620
    const-string v0, "remove-all-suggestions"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_164b

    .line 1415
    iget-object v0, v3, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    new-instance v2, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    .line 1416
    sget-object v3, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-direct {v2, v3}, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;-><init>(Ljava/util/List;)V

    sget-object v3, Lcom/android/server/wifi/WifiShellCommand;->SHELL_PACKAGE_NAME:Ljava/lang/String;

    const/4 v4, 0x2

    .line 1415
    invoke-virtual {v0, v2, v3, v4}, Lcom/android/server/wifi/WifiServiceImpl;->removeNetworkSuggestions(Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;Ljava/lang/String;I)I

    return v13

    :sswitch_1d9b
    move/from16 v12, p1

    move-object v3, v1

    move-object v9, v13

    move-object v1, v14

    move/from16 v13, v55

    .line 620
    const-string v0, "get-poll-rssi-interval-msecs"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_164b

    .line 684
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v20

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v3, Lcom/android/server/wifi/WifiShellCommand;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 685
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiGlobals;->getPollRssiIntervalMillis()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 684
    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 686
    iget-object v0, v3, Lcom/android/server/wifi/WifiShellCommand;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->isAdjustPollRssiIntervalEnabled()Z

    move-result v0

    if-eqz v0, :cond_1e0c

    iget-object v0, v3, Lcom/android/server/wifi/WifiShellCommand;->mDeviceConfig:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 687
    invoke-virtual {v0}, Lcom/android/server/wifi/DeviceConfigFacade;->isAdjustPollRssiIntervalEnabled()Z

    move-result v0

    if-eqz v0, :cond_1e0c

    iget-object v0, v3, Lcom/android/server/wifi/WifiShellCommand;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 688
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->isPollRssiIntervalOverridden()Z

    move-result v0

    if-nez v0, :cond_1e0c

    .line 689
    const-string v0, "Auto adjustment of poll rssi is enabled"

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 690
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v19

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v3, Lcom/android/server/wifi/WifiShellCommand;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 691
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiGlobals;->getPollRssiShortIntervalMillis()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 690
    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 692
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v17

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v3, Lcom/android/server/wifi/WifiShellCommand;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 693
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiGlobals;->getPollRssiLongIntervalMillis()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 692
    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :cond_1e0c
    return v13

    :sswitch_1e0d
    move/from16 v12, p1

    move-object v3, v1

    move-object v9, v13

    move-object v1, v14

    move/from16 v13, v55

    .line 620
    const-string v0, "get-mock-wifimodem-service"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_164b

    .line 2500
    iget-object v0, v3, Lcom/android/server/wifi/WifiShellCommand;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiNative;->getMockWifiServiceName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    return v13

    :sswitch_1e26
    move/from16 v12, p1

    move-object v3, v1

    move-object v9, v13

    move-object v1, v14

    move/from16 v13, v55

    .line 620
    const-string v0, "stop-nl80211-pno-scan"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_164b

    .line 3324
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 3327
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v4

    :goto_1e3d
    if-eqz v4, :cond_1e4c

    .line 3329
    invoke-virtual {v4, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1e47

    const/4 v4, 0x1

    goto :goto_1e4d

    .line 3333
    :cond_1e47
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v4
    :try_end_1e4b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1d23 .. :try_end_1e4b} :catch_14f3
    .catch Ljava/lang/Exception; {:try_start_1d23 .. :try_end_1e4b} :catch_14f0

    goto :goto_1e3d

    :cond_1e4c
    move v4, v13

    .line 3336
    :goto_1e4d
    :try_start_1e4d
    iget-object v2, v3, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v2, v4}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V

    .line 3337
    iget-object v2, v3, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v2, v0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->stopPnoScan(Ljava/lang/String;)Z
    :try_end_1e57
    .catchall {:try_start_1e4d .. :try_end_1e57} :catchall_1e5d

    .line 3339
    :try_start_1e57
    iget-object v0, v3, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v0, v13}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V

    return v13

    :catchall_1e5d
    move-exception v0

    iget-object v2, v3, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v2, v13}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V

    .line 3340
    throw v0

    :sswitch_1e64
    move/from16 v12, p1

    move-object v3, v1

    move-object v9, v13

    move-object v1, v14

    move-object/from16 v5, v52

    move/from16 v13, v55

    .line 620
    const-string v0, "start-dpp-configurator-initiator"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_164b

    .line 2182
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v8, 0x1

    invoke-direct {v0, v8}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 2183
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v18

    .line 2184
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v19

    .line 2185
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v17

    .line 2186
    iget-object v14, v3, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    new-instance v15, Landroid/os/Binder;

    invoke-direct {v15}, Landroid/os/Binder;-><init>()V

    sget-object v16, Lcom/android/server/wifi/WifiShellCommand;->SHELL_PACKAGE_NAME:Ljava/lang/String;

    new-instance v2, Lcom/android/server/wifi/WifiShellCommand$DppCallbackProxy;

    invoke-direct {v2, v1, v0}, Lcom/android/server/wifi/WifiShellCommand$DppCallbackProxy;-><init>(Ljava/io/PrintWriter;Ljava/util/concurrent/CountDownLatch;)V

    move-object/from16 v20, v2

    invoke-virtual/range {v14 .. v20}, Lcom/android/server/wifi/WifiServiceImpl;->startDppAsConfiguratorInitiator(Landroid/os/IBinder;Ljava/lang/String;Ljava/lang/String;IILandroid/net/wifi/IDppCallback;)V

    const-wide/16 v2, 0x2710

    .line 2189
    invoke-virtual {v0, v2, v3, v5}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    return v13

    :sswitch_1ea8
    move/from16 v12, p1

    move-object v3, v1

    move-object v9, v13

    move-object v1, v14

    move-object/from16 v5, v52

    move/from16 v13, v55

    .line 620
    const-string v0, "start-softap"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_164b

    .line 1023
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v8, 0x1

    invoke-direct {v0, v8}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 1024
    invoke-direct {v3, v1}, Lcom/android/server/wifi/WifiShellCommand;->buildSoftApConfiguration(Ljava/io/PrintWriter;)Landroid/net/wifi/SoftApConfiguration;

    move-result-object v2

    .line 1025
    new-instance v4, Lcom/android/server/wifi/WifiShellCommand$SoftApCallbackProxy;

    invoke-direct {v4, v3, v1, v0}, Lcom/android/server/wifi/WifiShellCommand$SoftApCallbackProxy;-><init>(Lcom/android/server/wifi/WifiShellCommand;Ljava/io/PrintWriter;Ljava/util/concurrent/CountDownLatch;)V

    .line 1027
    iget-object v6, v3, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-virtual {v6, v4}, Lcom/android/server/wifi/WifiServiceImpl;->registerSoftApCallback(Landroid/net/wifi/ISoftApCallback;)V

    .line 1034
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastB()Z

    move-result v6

    if-eqz v6, :cond_1efb

    .line 1035
    iget-object v6, v3, Lcom/android/server/wifi/WifiShellCommand;->mContext:Landroid/net/wifi/WifiContext;

    const-class v7, Landroid/net/TetheringManager;

    invoke-virtual {v6, v7}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/net/TetheringManager;

    new-instance v7, Landroid/net/TetheringManager$TetheringRequest$Builder;

    invoke-direct {v7, v13}, Landroid/net/TetheringManager$TetheringRequest$Builder;-><init>(I)V

    .line 1037
    invoke-virtual {v7, v2}, Landroid/net/TetheringManager$TetheringRequest$Builder;->setSoftApConfiguration(Landroid/net/wifi/SoftApConfiguration;)Landroid/net/TetheringManager$TetheringRequest$Builder;

    move-result-object v2

    .line 1038
    invoke-virtual {v2}, Landroid/net/TetheringManager$TetheringRequest$Builder;->build()Landroid/net/TetheringManager$TetheringRequest;

    move-result-object v2

    iget-object v7, v3, Lcom/android/server/wifi/WifiShellCommand;->mContext:Landroid/net/wifi/WifiContext;

    .line 1039
    invoke-virtual {v7}, Landroid/net/wifi/WifiContext;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v7

    new-instance v8, Lcom/android/server/wifi/WifiShellCommand$6;

    invoke-direct {v8, v3}, Lcom/android/server/wifi/WifiShellCommand$6;-><init>(Lcom/android/server/wifi/WifiShellCommand;)V

    .line 1035
    invoke-virtual {v6, v2, v7, v8}, Landroid/net/TetheringManager;->startTethering(Landroid/net/TetheringManager$TetheringRequest;Ljava/util/concurrent/Executor;Landroid/net/TetheringManager$StartTetheringCallback;)V

    :cond_1ef8
    :goto_1ef8
    const-wide/16 v6, 0x2710

    goto :goto_1f0b

    .line 1052
    :cond_1efb
    iget-object v6, v3, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    sget-object v7, Lcom/android/server/wifi/WifiShellCommand;->SHELL_PACKAGE_NAME:Ljava/lang/String;

    invoke-virtual {v6, v2, v7}, Lcom/android/server/wifi/WifiServiceImpl;->startTetheredHotspot(Landroid/net/wifi/SoftApConfiguration;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1ef8

    .line 1053
    const-string v2, "Soft AP failed to start. Please check config parameters"

    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_1ef8

    .line 1058
    :goto_1f0b
    invoke-virtual {v0, v6, v7, v5}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    .line 1059
    iget-object v0, v3, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-virtual {v0, v4}, Lcom/android/server/wifi/WifiServiceImpl;->unregisterSoftApCallback(Landroid/net/wifi/ISoftApCallback;)V

    return v13

    :sswitch_1f14
    move/from16 v12, p1

    move-object v3, v1

    move-object v9, v13

    move-object v1, v14

    move/from16 v13, v55

    .line 620
    const-string v0, "aware-attach"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_164b

    .line 2616
    sget-object v0, Lcom/android/server/wifi/WifiShellCommand;->sWifiAwareSession:Landroid/net/wifi/aware/WifiAwareSession;

    if-eqz v0, :cond_1f28

    return v13

    .line 2619
    :cond_1f28
    iget-object v0, v3, Lcom/android/server/wifi/WifiShellCommand;->mWifiAwareManager:Landroid/net/wifi/aware/WifiAwareManager;

    if-nez v0, :cond_1f32

    .line 2620
    const-string v0, "aware not support"

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v12

    .line 2623
    :cond_1f32
    iget-object v0, v3, Lcom/android/server/wifi/WifiShellCommand;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v2, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda11;

    invoke-direct {v2, v3}, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda11;-><init>(Lcom/android/server/wifi/WifiShellCommand;)V

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;)Z

    return v13

    :sswitch_1f3d
    move/from16 v12, p1

    move-object v3, v1

    move-object v9, v13

    move-object v1, v14

    move/from16 v13, v55

    .line 620
    const-string v0, "aware-request-network"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_164b

    .line 2838
    sget-object v0, Lcom/android/server/wifi/WifiShellCommand;->sDiscoverySession:Landroid/net/wifi/aware/DiscoverySession;

    if-nez v0, :cond_1f56

    .line 2839
    const-string v0, "null publish/subscribe session"

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v12

    .line 2842
    :cond_1f56
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 2843
    iget-object v2, v3, Lcom/android/server/wifi/WifiShellCommand;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v4, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda18;

    invoke-direct {v4, v3, v0}, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda18;-><init>(Lcom/android/server/wifi/WifiShellCommand;Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;)Z

    return v13

    :sswitch_1f65
    move/from16 v12, p1

    move-object v3, v1

    move-object v9, v13

    move-object v1, v14

    move/from16 v13, v55

    .line 620
    const-string v0, "teardown-client-interface"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_164b

    .line 3007
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 3008
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v4

    :goto_1f7c
    if-eqz v4, :cond_1f8b

    .line 3011
    invoke-virtual {v4, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1f86

    const/4 v4, 0x1

    goto :goto_1f8c

    .line 3015
    :cond_1f86
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v4
    :try_end_1f8a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1e57 .. :try_end_1f8a} :catch_14f3
    .catch Ljava/lang/Exception; {:try_start_1e57 .. :try_end_1f8a} :catch_14f0

    goto :goto_1f7c

    :cond_1f8b
    move v4, v13

    .line 3019
    :goto_1f8c
    :try_start_1f8c
    iget-object v2, v3, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v2, v4}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V

    .line 3020
    iget-object v2, v3, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v2, v0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->tearDownClientInterface(Ljava/lang/String;)Z

    move-result v0
    :try_end_1f97
    .catchall {:try_start_1f8c .. :try_end_1f97} :catchall_1fb8

    .line 3022
    :try_start_1f97
    iget-object v2, v3, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v2, v13}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V

    .line 3024
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Teardown interface "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v0, :cond_1fab

    const-string v0, "succeeded"

    goto :goto_1fad

    :cond_1fab
    const-string v0, "failed"

    :goto_1fad
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v13

    :catchall_1fb8
    move-exception v0

    .line 3022
    iget-object v2, v3, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v2, v13}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V

    .line 3023
    throw v0

    :sswitch_1fbf
    move/from16 v12, p1

    move-object v3, v1

    move-object v9, v13

    move-object v1, v14

    move/from16 v13, v55

    .line 620
    const-string v0, "get-nl80211-channels-mhz"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_164b

    .line 3056
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 3057
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v4

    :goto_1fd6
    if-eqz v4, :cond_1fe5

    .line 3060
    invoke-virtual {v4, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1fe0

    const/4 v2, 0x1

    goto :goto_1fe6

    .line 3064
    :cond_1fe0
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v4

    goto :goto_1fd6

    :cond_1fe5
    move v2, v13

    .line 3068
    :goto_1fe6
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v4

    const/16 v5, 0x32

    if-eq v4, v5, :cond_202a

    const/16 v5, 0x6ba

    if-eq v4, v5, :cond_201f

    const v5, 0x18431

    if-eq v4, v5, :cond_2015

    const/16 v5, 0x35

    if-eq v4, v5, :cond_200b

    const/16 v5, 0x36

    if-eq v4, v5, :cond_2000

    goto :goto_2052

    :cond_2000
    const-string v4, "6"

    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2052

    const/16 v0, 0x8

    goto :goto_2033

    :cond_200b
    const-string v4, "5"

    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2052

    const/4 v0, 0x2

    goto :goto_2033

    :cond_2015
    const-string v4, "dfs"

    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2052

    const/4 v0, 0x4

    goto :goto_2033

    :cond_201f
    const-string v4, "60"

    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2052

    const/16 v0, 0x10

    goto :goto_2033

    :cond_202a
    const-string v4, "2"

    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_2030
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1f97 .. :try_end_2030} :catch_14f3
    .catch Ljava/lang/Exception; {:try_start_1f97 .. :try_end_2030} :catch_14f0

    if-eqz v4, :cond_2052

    const/4 v0, 0x1

    .line 3092
    :goto_2033
    :try_start_2033
    iget-object v4, v3, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v4, v2}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V

    .line 3093
    iget-object v2, v3, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v2, v0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->getChannelsMhzForBand(I)[I

    move-result-object v0
    :try_end_203e
    .catchall {:try_start_2033 .. :try_end_203e} :catchall_204b

    .line 3095
    :try_start_203e
    iget-object v2, v3, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v2, v13}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V

    .line 3098
    invoke-static {v0}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v13

    :catchall_204b
    move-exception v0

    .line 3095
    iget-object v2, v3, Lcom/android/server/wifi/WifiShellCommand;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v2, v13}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setUseNl80211Override(Z)V

    .line 3096
    throw v0

    .line 3085
    :cond_2052
    :goto_2052
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unsupported band "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ". Expected 2|5|dfs|6|60"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v12

    :sswitch_206c
    move/from16 v12, p1

    move-object v3, v1

    move-object v9, v13

    move-object v1, v14

    move-object/from16 v0, v42

    move/from16 v13, v55

    .line 620
    const-string v2, "force-overlay-config-value"

    invoke-virtual {v9, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_164b

    .line 2512
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    .line 2513
    iget-object v4, v3, Lcom/android/server/wifi/WifiShellCommand;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v4}, Lcom/android/server/wifi/WifiInjector;->getWifiPermissionsUtil()Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-result-object v4

    .line 2514
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v6

    invoke-virtual {v4, v6}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSettingsPermission(I)Z

    move-result v4

    if-nez v4, :cond_20a8

    .line 2515
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v3, v35

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " Missing NETWORK_SETTINGS permission"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v12

    .line 2519
    :cond_20a8
    iget-object v2, v3, Lcom/android/server/wifi/WifiShellCommand;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v2}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object v2

    .line 2520
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v4

    .line 2521
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v6

    .line 2522
    invoke-direct {v3, v11, v5}, Lcom/android/server/wifi/WifiShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    .line 2523
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v7

    sparse-switch v7, :sswitch_data_2cac

    goto/16 :goto_214c

    :sswitch_20c3
    const-string v7, "integer-array"

    invoke-virtual {v4, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_214c

    if-eqz v5, :cond_20e7

    .line 2563
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->peekRemainingArgs()[Ljava/lang/String;

    move-result-object v3

    .line 2564
    array-length v4, v3

    new-array v4, v4, [I

    move v5, v13

    .line 2565
    :goto_20d5
    array-length v7, v3

    if-ge v5, v7, :cond_20e3

    .line 2566
    aget-object v7, v3, v5

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    aput v7, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_20d5

    .line 2569
    :cond_20e3
    invoke-virtual {v2, v6, v4}, Landroid/net/wifi/util/WifiResourceCache;->overrideIntArrayValue(Ljava/lang/String;[I)V

    goto :goto_2148

    .line 2571
    :cond_20e7
    invoke-virtual {v2, v6}, Landroid/net/wifi/util/WifiResourceCache;->restoreIntArrayValue(Ljava/lang/String;)V

    goto :goto_2148

    .line 2523
    :sswitch_20eb
    const-string v7, "integer"

    invoke-virtual {v4, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_214c

    if-eqz v5, :cond_2101

    .line 2536
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 2537
    invoke-virtual {v2, v6, v3}, Landroid/net/wifi/util/WifiResourceCache;->overrideIntegerValue(Ljava/lang/String;I)V

    goto :goto_2148

    .line 2539
    :cond_2101
    invoke-virtual {v2, v6}, Landroid/net/wifi/util/WifiResourceCache;->restoreIntegerValue(Ljava/lang/String;)V

    goto :goto_2148

    .line 2523
    :sswitch_2105
    const-string v7, "bool"

    invoke-virtual {v4, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_214c

    if-eqz v5, :cond_2119

    .line 2527
    const-string v4, "false"

    invoke-direct {v3, v0, v4}, Lcom/android/server/wifi/WifiShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    .line 2528
    invoke-virtual {v2, v6, v3}, Landroid/net/wifi/util/WifiResourceCache;->overrideBooleanValue(Ljava/lang/String;Z)V

    goto :goto_2148

    .line 2530
    :cond_2119
    invoke-virtual {v2, v6}, Landroid/net/wifi/util/WifiResourceCache;->restoreBooleanValue(Ljava/lang/String;)V

    goto :goto_2148

    .line 2523
    :sswitch_211d
    const-string v7, "string"

    invoke-virtual {v4, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_214c

    if-eqz v5, :cond_212f

    .line 2545
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v3

    .line 2546
    invoke-virtual {v2, v6, v3}, Landroid/net/wifi/util/WifiResourceCache;->overrideStringValue(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2148

    .line 2548
    :cond_212f
    invoke-virtual {v2, v6}, Landroid/net/wifi/util/WifiResourceCache;->restoreStringValue(Ljava/lang/String;)V

    goto :goto_2148

    .line 2523
    :sswitch_2133
    const-string v7, "string-array"

    invoke-virtual {v4, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_214c

    if-eqz v5, :cond_2145

    .line 2554
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->peekRemainingArgs()[Ljava/lang/String;

    move-result-object v3

    .line 2555
    invoke-virtual {v2, v6, v3}, Landroid/net/wifi/util/WifiResourceCache;->overrideStringArrayValue(Ljava/lang/String;[Ljava/lang/String;)V

    goto :goto_2148

    .line 2557
    :cond_2145
    invoke-virtual {v2, v6}, Landroid/net/wifi/util/WifiResourceCache;->restoreStringArrayValue(Ljava/lang/String;)V

    .line 2579
    :goto_2148
    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v13

    .line 2575
    :cond_214c
    :goto_214c
    const-string v0, "require a valid type of the overlay"

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    return v12

    :sswitch_2152
    move/from16 v12, p1

    move-object v3, v1

    move-object v9, v13

    move-object v1, v14

    move/from16 v13, v55

    .line 620
    const-string v0, "aware-subscribe"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_164b

    .line 2716
    sget-object v0, Lcom/android/server/wifi/WifiShellCommand;->sWifiAwareSession:Landroid/net/wifi/aware/WifiAwareSession;

    if-nez v0, :cond_216b

    .line 2717
    const-string v0, "null aware session"

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v12

    .line 2720
    :cond_216b
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    .line 2721
    invoke-direct {v3, v7, v6}, Lcom/android/server/wifi/WifiShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 2722
    invoke-direct {v3, v7, v6}, Lcom/android/server/wifi/WifiShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    .line 2723
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v5

    .line 2724
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v6

    .line 2725
    iget-object v8, v3, Lcom/android/server/wifi/WifiShellCommand;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    move v3, v0

    new-instance v0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda14;
    :try_end_2184
    .catch Ljava/lang/IllegalArgumentException; {:try_start_203e .. :try_end_2184} :catch_14f3
    .catch Ljava/lang/Exception; {:try_start_203e .. :try_end_2184} :catch_14f0

    move-object v7, v1

    move-object/from16 v1, p0

    :try_start_2187
    invoke-direct/range {v0 .. v7}, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda14;-><init>(Lcom/android/server/wifi/WifiShellCommand;Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/io/PrintWriter;)V
    :try_end_218a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2187 .. :try_end_218a} :catch_219f
    .catch Ljava/lang/Exception; {:try_start_2187 .. :try_end_218a} :catch_219b

    move-object v1, v7

    .line 2796
    :try_start_218b
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 2725
    invoke-virtual {v8, v0, v2}, Lcom/android/server/wifi/WifiThreadRunner;->call(Ljava/util/function/Supplier;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_219a

    return v13

    :cond_219a
    return v12

    :catch_219b
    move-exception v0

    move-object v1, v7

    goto/16 :goto_2a57

    :catch_219f
    move-exception v0

    move-object v1, v7

    goto/16 :goto_2a61

    :sswitch_21a3
    move/from16 v12, p1

    move-object v10, v1

    move-object v9, v13

    move-object v1, v14

    move/from16 v13, v55

    .line 620
    const-string v0, "start-scan"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a52

    .line 1201
    iget-object v0, v10, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    sget-object v2, Lcom/android/server/wifi/WifiShellCommand;->SHELL_PACKAGE_NAME:Ljava/lang/String;

    const/4 v5, 0x0

    invoke-virtual {v0, v2, v5}, Lcom/android/server/wifi/WifiServiceImpl;->startScan(Ljava/lang/String;Ljava/lang/String;)Z

    return v13

    :sswitch_21bb
    move/from16 v12, p1

    move-object v10, v1

    move-object v9, v13

    move-object v1, v14

    move-object/from16 v5, v52

    move/from16 v13, v55

    .line 620
    const-string v0, "start-lohs"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a52

    .line 982
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v3, 0x2

    invoke-direct {v0, v3}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 983
    invoke-direct {v10, v1}, Lcom/android/server/wifi/WifiShellCommand;->buildSoftApConfiguration(Ljava/io/PrintWriter;)Landroid/net/wifi/SoftApConfiguration;

    move-result-object v18

    .line 984
    new-instance v15, Lcom/android/server/wifi/WifiShellCommand$5;

    invoke-direct {v15, v10, v1, v0}, Lcom/android/server/wifi/WifiShellCommand$5;-><init>(Lcom/android/server/wifi/WifiShellCommand;Ljava/io/PrintWriter;Ljava/util/concurrent/CountDownLatch;)V

    .line 1004
    new-instance v2, Lcom/android/server/wifi/WifiShellCommand$SoftApCallbackProxy;

    invoke-direct {v2, v10, v1, v0}, Lcom/android/server/wifi/WifiShellCommand$SoftApCallbackProxy;-><init>(Lcom/android/server/wifi/WifiShellCommand;Ljava/io/PrintWriter;Ljava/util/concurrent/CountDownLatch;)V

    .line 1006
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 1007
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v4

    if-eqz v4, :cond_21f6

    .line 1008
    const-string v4, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    iget-object v6, v10, Lcom/android/server/wifi/WifiShellCommand;->mContext:Landroid/net/wifi/WifiContext;

    .line 1009
    invoke-virtual {v6}, Landroid/net/wifi/WifiContext;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v6

    .line 1008
    invoke-virtual {v3, v4, v6}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 1011
    :cond_21f6
    iget-object v4, v10, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-virtual {v4, v2, v3}, Lcom/android/server/wifi/WifiServiceImpl;->registerLocalOnlyHotspotSoftApCallback(Landroid/net/wifi/ISoftApCallback;Landroid/os/Bundle;)V

    .line 1012
    iget-object v14, v10, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    sget-object v16, Lcom/android/server/wifi/WifiShellCommand;->SHELL_PACKAGE_NAME:Ljava/lang/String;

    const/16 v17, 0x0

    const/16 v20, 0x0

    move-object/from16 v19, v3

    invoke-virtual/range {v14 .. v20}, Lcom/android/server/wifi/WifiServiceImpl;->startLocalOnlyHotspot(Landroid/net/wifi/ILocalOnlyHotspotCallback;Ljava/lang/String;Ljava/lang/String;Landroid/net/wifi/SoftApConfiguration;Landroid/os/Bundle;Z)I

    move-result v3

    move-object/from16 v4, v19

    if-eqz v3, :cond_2212

    .line 1015
    const-string v3, "Lohs failed to start. Please check config parameters"

    invoke-virtual {v1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :cond_2212
    const-wide/16 v6, 0x2710

    .line 1018
    invoke-virtual {v0, v6, v7, v5}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    .line 1019
    iget-object v0, v10, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-virtual {v0, v2, v4}, Lcom/android/server/wifi/WifiServiceImpl;->unregisterLocalOnlyHotspotSoftApCallback(Landroid/net/wifi/ISoftApCallback;Landroid/os/Bundle;)V

    return v13

    :sswitch_221d
    move/from16 v12, p1

    move-object v10, v1

    move-object v9, v13

    move-object v1, v14

    move/from16 v13, v55

    .line 620
    const-string v0, "remove-restricted-request"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a52

    .line 1469
    iget-object v0, v10, Lcom/android/server/wifi/WifiShellCommand;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v2, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda28;

    invoke-direct {v2, v10}, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda28;-><init>(Lcom/android/server/wifi/WifiShellCommand;)V

    const-string v3, "shell#remove-restricted-request"

    invoke-virtual {v0, v2, v3}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    .line 1472
    const-string v0, "ClientModeImplTest"

    const-string v2, "removed restricted network request"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_223f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_218b .. :try_end_223f} :catch_14f3
    .catch Ljava/lang/Exception; {:try_start_218b .. :try_end_223f} :catch_14f0

    return v13

    :sswitch_2240
    move-object v10, v1

    move-object v6, v12

    move-object v9, v13

    move-object v1, v14

    move-object/from16 v7, v53

    move/from16 v13, v55

    move-object/from16 v4, v56

    move/from16 v12, p1

    .line 620
    :try_start_224c
    const-string v0, "launch-dialog-p2p-invitation-received"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a52

    .line 1937
    invoke-virtual {v10}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v15

    .line 1942
    invoke-virtual {v10}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v0

    move v2, v13

    move/from16 v16, v2

    move/from16 v17, v16

    move/from16 v20, v17

    move/from16 v21, v20

    const/16 v18, 0x0

    const/16 v19, 0x0

    :goto_2269
    if-eqz v0, :cond_2357

    .line 1947
    const-string v5, "-p"

    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_227b

    move/from16 p1, v12

    move/from16 v55, v13

    const/16 v16, 0x1

    goto/16 :goto_234d

    .line 1949
    :cond_227b
    const-string v5, "-k"

    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_228b

    move/from16 p1, v12

    move/from16 v55, v13

    const/16 v17, 0x1

    goto/16 :goto_234d

    .line 1951
    :cond_228b
    const-string v5, "-d"

    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_2291
    .catch Ljava/lang/IllegalArgumentException; {:try_start_224c .. :try_end_2291} :catch_2302
    .catch Ljava/lang/Exception; {:try_start_224c .. :try_end_2291} :catch_22fd

    if-eqz v5, :cond_229f

    .line 1952
    :try_start_2293
    invoke-virtual {v10}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0
    :try_end_2297
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2293 .. :try_end_2297} :catch_14f3
    .catch Ljava/lang/Exception; {:try_start_2293 .. :try_end_2297} :catch_14f0

    move-object/from16 v18, v0

    :goto_2299
    move/from16 p1, v12

    move/from16 v55, v13

    goto/16 :goto_234d

    .line 1953
    :cond_229f
    :try_start_229f
    invoke-virtual {v0, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_22a3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_229f .. :try_end_22a3} :catch_2302
    .catch Ljava/lang/Exception; {:try_start_229f .. :try_end_22a3} :catch_22fd

    if-eqz v5, :cond_22ac

    .line 1954
    :try_start_22a5
    invoke-virtual {v10}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0
    :try_end_22a9
    .catch Ljava/lang/IllegalArgumentException; {:try_start_22a5 .. :try_end_22a9} :catch_14f3
    .catch Ljava/lang/Exception; {:try_start_22a5 .. :try_end_22a9} :catch_14f0

    move-object/from16 v19, v0

    goto :goto_2299

    .line 1955
    :cond_22ac
    :try_start_22ac
    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2325

    .line 1956
    invoke-virtual {v10}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0
    :try_end_22b6
    .catch Ljava/lang/IllegalArgumentException; {:try_start_22ac .. :try_end_22b6} :catch_2302
    .catch Ljava/lang/Exception; {:try_start_22ac .. :try_end_22b6} :catch_22fd

    .line 1958
    :try_start_22b6
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_22ba
    .catch Ljava/lang/NumberFormatException; {:try_start_22b6 .. :try_end_22ba} :catch_230e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_22b6 .. :try_end_22ba} :catch_2302
    .catch Ljava/lang/Exception; {:try_start_22b6 .. :try_end_22ba} :catch_22fd

    .line 1966
    :try_start_22ba
    iget-object v5, v10, Lcom/android/server/wifi/WifiShellCommand;->mContext:Landroid/net/wifi/WifiContext;

    const-class v8, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v5, v8}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/hardware/display/DisplayManager;

    .line 1967
    invoke-virtual {v5}, Landroid/hardware/display/DisplayManager;->getDisplays()[Landroid/view/Display;

    move-result-object v5

    .line 1968
    array-length v8, v5

    move v11, v13

    :goto_22ca
    if-ge v11, v8, :cond_2307

    aget-object v14, v5, v11
    :try_end_22ce
    .catch Ljava/lang/IllegalArgumentException; {:try_start_22ba .. :try_end_22ce} :catch_2302
    .catch Ljava/lang/Exception; {:try_start_22ba .. :try_end_22ce} :catch_22fd

    move/from16 p1, v12

    .line 1969
    :try_start_22d0
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v55, v13

    const-string v13, "Display: id="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Landroid/view/Display;->getDisplayId()I

    move-result v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v13, ", info="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1970
    invoke-virtual {v14}, Landroid/view/Display;->getDeviceProductInfo()Landroid/hardware/display/DeviceProductInfo;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 1969
    invoke-virtual {v1, v12}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 v11, v11, 0x1

    move/from16 v12, p1

    move/from16 v13, v55

    goto :goto_22ca

    :catch_22fd
    move-exception v0

    move/from16 p1, v12

    goto/16 :goto_2a57

    :catch_2302
    move-exception v0

    move/from16 p1, v12

    goto/16 :goto_2a61

    :cond_2307
    move/from16 p1, v12

    move/from16 v55, v13

    move/from16 v21, v0

    goto :goto_234d

    :catch_230e
    move/from16 p1, v12

    .line 1960
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid <display-id> argument to \'launch-dialog-p2p-invitation-received\' - must be an integer: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return p1

    :cond_2325
    move/from16 p1, v12

    move/from16 v55, v13

    .line 1972
    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_233b

    .line 1973
    invoke-virtual {v10}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    move/from16 v20, v0

    const/4 v2, 0x1

    goto :goto_234d

    .line 1976
    :cond_233b
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1978
    :goto_234d
    invoke-virtual {v10}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v0

    move/from16 v12, p1

    move/from16 v13, v55

    goto/16 :goto_2269

    :cond_2357
    move/from16 p1, v12

    move/from16 v55, v13

    .line 1980
    new-instance v0, Ljava/util/concurrent/ArrayBlockingQueue;

    const/4 v3, 0x1

    invoke-direct {v0, v3}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    .line 1981
    new-instance v3, Lcom/android/server/wifi/WifiShellCommand$12;

    invoke-direct {v3, v10, v0}, Lcom/android/server/wifi/WifiShellCommand$12;-><init>(Lcom/android/server/wifi/WifiShellCommand;Ljava/util/concurrent/ArrayBlockingQueue;)V

    .line 1994
    iget-object v14, v10, Lcom/android/server/wifi/WifiShellCommand;->mWifiDialogManager:Lcom/android/server/wifi/WifiDialogManager;

    iget-object v4, v10, Lcom/android/server/wifi/WifiShellCommand;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    move-object/from16 v22, v3

    move-object/from16 v23, v4

    .line 1995
    invoke-virtual/range {v14 .. v23}, Lcom/android/server/wifi/WifiDialogManager;->createP2pInvitationReceivedDialog(Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;IILcom/android/server/wifi/WifiDialogManager$P2pInvitationReceivedDialogCallback;Lcom/android/server/wifi/WifiThreadRunner;)Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    move-result-object v3

    move/from16 v13, v20

    .line 2005
    invoke-virtual {v3}, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->launchDialog()V

    if-eqz v2, :cond_23a7

    .line 2007
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Launched dialog with "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " millisecond timeout. Waiting for user response..."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2009
    invoke-virtual {v1}, Ljava/io/PrintWriter;->flush()V

    .line 2010
    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_23a3

    .line 2012
    const-string v0, "No response received."

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_23c7

    .line 2014
    :cond_23a3
    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_23c7

    .line 2017
    :cond_23a7
    const-string v2, "Launched dialog. Waiting up to 15 seconds for user response before dismissing..."

    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2019
    invoke-virtual {v1}, Ljava/io/PrintWriter;->flush()V

    .line 2020
    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0xf

    invoke-virtual {v0, v4, v5, v2}, Ljava/util/concurrent/ArrayBlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_23c4

    .line 2022
    const-string v0, "No response received. Dismissing dialog."

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2023
    invoke-virtual {v3}, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->dismissDialog()V

    goto :goto_23c7

    .line 2025
    :cond_23c4
    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :goto_23c7
    return v55

    :sswitch_23c8
    move-object v10, v1

    move-object v9, v13

    move-object v1, v14

    .line 620
    const-string v0, "get-wifi-watchdog"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a52

    .line 1107
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v16

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v10, Lcom/android/server/wifi/WifiShellCommand;->mWifiLastResortWatchdog:Lcom/android/server/wifi/WifiLastResortWatchdog;

    .line 1108
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiLastResortWatchdog;->getWifiWatchdogFeature()Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1107
    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v55

    :sswitch_23eb
    move-object v10, v1

    move-object v9, v13

    move-object v1, v14

    .line 620
    const-string v0, "add-restricted-request"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a52

    .line 1458
    new-instance v0, Landroid/net/NetworkRequest$Builder;

    invoke-direct {v0}, Landroid/net/NetworkRequest$Builder;-><init>()V

    const/4 v3, 0x1

    .line 1459
    invoke-virtual {v0, v3}, Landroid/net/NetworkRequest$Builder;->addTransportType(I)Landroid/net/NetworkRequest$Builder;

    const/16 v2, 0xd

    .line 1460
    invoke-virtual {v0, v2}, Landroid/net/NetworkRequest$Builder;->removeCapability(I)Landroid/net/NetworkRequest$Builder;

    .line 1461
    invoke-virtual {v0}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object v0

    .line 1462
    iget-object v2, v10, Lcom/android/server/wifi/WifiShellCommand;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v3, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda27;

    invoke-direct {v3, v10, v0}, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda27;-><init>(Lcom/android/server/wifi/WifiShellCommand;Landroid/net/NetworkRequest;)V

    const-string v0, "shell#add-restricted-request"

    invoke-virtual {v2, v3, v0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    .line 1465
    const-string v0, "ClientModeImplTest"

    const-string v2, "added restricted network request"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v55

    :sswitch_241c
    move-object v10, v1

    move-object v9, v13

    move-object v1, v14

    .line 620
    const-string v0, "list-suggestions-from-app"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a52

    .line 1436
    invoke-virtual {v10}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 1437
    iget-object v2, v10, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    .line 1438
    invoke-virtual {v2, v0}, Lcom/android/server/wifi/WifiServiceImpl;->getNetworkSuggestions(Ljava/lang/String;)Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;->getList()Ljava/util/List;

    move-result-object v0

    .line 1439
    invoke-direct {v10, v1, v0}, Lcom/android/server/wifi/WifiShellCommand;->printWifiNetworkSuggestions(Ljava/io/PrintWriter;Ljava/util/Collection;)V

    return v55

    :sswitch_2439
    move-object v10, v1

    move-object v9, v13

    move-object v1, v14

    .line 620
    const-string v0, "configure-afc-server"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a52

    .line 2432
    invoke-virtual {v10}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 2434
    const-string v2, "http"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2456

    .line 2435
    const-string v0, "The required URL first argument is not a valid server URL for a HTTP request."

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return p1

    .line 2440
    :cond_2456
    invoke-virtual {v10}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v2

    .line 2441
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    if-eqz v2, :cond_2497

    .line 2442
    const-string v5, "-r"

    invoke-virtual {v2, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2497

    .line 2444
    invoke-virtual {v10}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArg()Ljava/lang/String;

    move-result-object v2

    :goto_246d
    if-eqz v2, :cond_249c

    .line 2447
    invoke-virtual {v10}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArg()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_247d

    .line 2450
    invoke-interface {v3, v2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2461
    invoke-virtual {v10}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArg()Ljava/lang/String;

    move-result-object v2

    goto :goto_246d

    .line 2454
    :cond_247d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "No value provided for the corresponding key "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ". There must be an even number of request property arguments provided after the -r option."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return p1

    .line 2465
    :cond_2497
    const-string v2, "No -r option was provided as second argument so the HTTP request will have no request properties."

    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2469
    :cond_249c
    iget-object v2, v10, Lcom/android/server/wifi/WifiShellCommand;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v5, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda10;

    invoke-direct {v5, v10, v0, v3}, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda10;-><init>(Lcom/android/server/wifi/WifiShellCommand;Ljava/lang/String;Ljava/util/Map;)V

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v5, v4}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    .line 2473
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "The URL is set to "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2474
    const-string v0, "The request properties are set to: "

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2476
    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_24d6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_250b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 2477
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Key: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", Value: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2478
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2477
    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_24d6

    :cond_250b
    return v55

    :sswitch_250c
    move-object v10, v1

    move-object v9, v13

    move-object v1, v14

    .line 620
    const-string v0, "set-ipreach-disconnect"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a52

    .line 622
    invoke-direct {v10, v11, v5}, Lcom/android/server/wifi/WifiShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 623
    iget-object v2, v10, Lcom/android/server/wifi/WifiShellCommand;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v2, v0}, Lcom/android/server/wifi/WifiGlobals;->setIpReachabilityDisconnectEnabled(Z)V

    return v55

    :sswitch_2521
    move-object v10, v1

    move-object v9, v13

    move-object v1, v14

    .line 620
    const-string v0, "remove-connectivity-diagnostic-callback"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a52

    .line 1483
    iget-object v0, v10, Lcom/android/server/wifi/WifiShellCommand;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v2, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda2;

    invoke-direct {v2, v10}, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/WifiShellCommand;)V

    const-string v3, "shell#remove-connectivity-diagnostic-callback"

    invoke-virtual {v0, v2, v3}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return v55

    :sswitch_2539
    move-object v10, v1

    move-object v9, v13

    move-object v1, v14

    .line 620
    const-string v0, "connect-network"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a52

    .line 1223
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v3, 0x1

    invoke-direct {v0, v3}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 1224
    new-instance v13, Lcom/android/server/wifi/WifiShellCommand$7;

    invoke-direct {v13, v10, v1, v0}, Lcom/android/server/wifi/WifiShellCommand$7;-><init>(Lcom/android/server/wifi/WifiShellCommand;Ljava/io/PrintWriter;Ljava/util/concurrent/CountDownLatch;)V

    .line 1237
    invoke-direct {v10, v1}, Lcom/android/server/wifi/WifiShellCommand;->buildWifiConfiguration(Ljava/io/PrintWriter;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v11

    .line 1238
    iget-object v10, v10, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    sget-object v14, Lcom/android/server/wifi/WifiShellCommand;->SHELL_PACKAGE_NAME:Ljava/lang/String;

    new-instance v15, Landroid/os/Bundle;

    invoke-direct {v15}, Landroid/os/Bundle;-><init>()V

    const/4 v12, -0x1

    invoke-virtual/range {v10 .. v15}, Lcom/android/server/wifi/WifiServiceImpl;->connect(Landroid/net/wifi/WifiConfiguration;ILandroid/net/wifi/IActionListener;Ljava/lang/String;Landroid/os/Bundle;)V

    return v55

    :sswitch_2561
    move-object v10, v1

    move-object v6, v12

    move-object v9, v13

    move-object v1, v14

    move-object/from16 v8, v51

    move-object/from16 v5, v52

    move-object/from16 v7, v53

    move-object/from16 v4, v56

    .line 620
    const-string v0, "launch-dialog-simple"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a52

    .line 1733
    iget-object v0, v10, Lcom/android/server/wifi/WifiShellCommand;->mWifiDialogManager:Lcom/android/server/wifi/WifiDialogManager;

    .line 1734
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiDialogManager;->createSimpleDialogBuilder()Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    move-result-object v0

    .line 1735
    invoke-virtual {v10}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v11

    const-wide/16 v12, 0x3a98

    :goto_2581
    if-eqz v11, :cond_264b

    .line 1738
    invoke-virtual {v11}, Ljava/lang/Object;->hashCode()I

    move-result v14

    const/16 v15, 0x5d6

    if-eq v14, v15, :cond_2622

    const/16 v15, 0x5dc

    if-eq v14, v15, :cond_2614

    const/16 v15, 0x5e7

    if-eq v14, v15, :cond_2604

    const/16 v15, 0x5eb

    if-eq v14, v15, :cond_25f6

    const/16 v15, 0x5ec

    if-eq v14, v15, :cond_25e6

    packed-switch v14, :pswitch_data_2cc2

    goto/16 :goto_2633

    :pswitch_25a0
    invoke-virtual {v11, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_2633

    .line 1758
    invoke-virtual {v10}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->setNegativeButtonText(Ljava/lang/String;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    goto/16 :goto_2645

    .line 1738
    :pswitch_25af
    invoke-virtual {v11, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_2633

    .line 1743
    invoke-virtual {v10}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->setMessage(Ljava/lang/String;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    goto/16 :goto_2645

    .line 1738
    :pswitch_25be
    const-string v14, "-l"

    invoke-virtual {v11, v14}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_2633

    .line 1747
    invoke-virtual {v10}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v11

    .line 1748
    invoke-virtual {v10}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v14

    .line 1749
    invoke-virtual {v10}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v15

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v15

    .line 1746
    invoke-virtual {v0, v11, v14, v15}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->setMessageUrl(Ljava/lang/String;II)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    goto :goto_2645

    .line 1738
    :cond_25e6
    const-string v14, "-y"

    invoke-virtual {v11, v14}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_2633

    .line 1755
    invoke-virtual {v10}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->setPositiveButtonText(Ljava/lang/String;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    goto :goto_2645

    .line 1738
    :cond_25f6
    invoke-virtual {v11, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_2633

    .line 1761
    invoke-virtual {v10}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->setNeutralButtonText(Ljava/lang/String;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    goto :goto_2645

    .line 1738
    :cond_2604
    const-string v14, "-t"

    invoke-virtual {v11, v14}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_2633

    .line 1740
    invoke-virtual {v10}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->setTitle(Ljava/lang/String;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    goto :goto_2645

    .line 1738
    :cond_2614
    invoke-virtual {v11, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_2633

    .line 1752
    invoke-direct {v10}, Lcom/android/server/wifi/WifiShellCommand;->buildDialogList()Ljava/util/List;

    move-result-object v11

    invoke-virtual {v0, v11}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->setListItems(Ljava/util/List;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    goto :goto_2645

    .line 1738
    :cond_2622
    invoke-virtual {v11, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_2633

    .line 1764
    invoke-virtual {v10}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    int-to-long v11, v11

    move-wide v12, v11

    goto :goto_2645

    .line 1767
    :cond_2633
    :goto_2633
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v1, v11}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1770
    :goto_2645
    invoke-virtual {v10}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v11

    goto/16 :goto_2581

    .line 1772
    :cond_264b
    new-instance v2, Ljava/util/concurrent/ArrayBlockingQueue;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    .line 1773
    new-instance v3, Lcom/android/server/wifi/WifiShellCommand$10;

    invoke-direct {v3, v10, v2}, Lcom/android/server/wifi/WifiShellCommand$10;-><init>(Lcom/android/server/wifi/WifiShellCommand;Ljava/util/concurrent/ArrayBlockingQueue;)V

    .line 1795
    iget-object v4, v10, Lcom/android/server/wifi/WifiShellCommand;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    invoke-virtual {v0, v3, v4}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->setCallback(Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;Lcom/android/server/wifi/WifiThreadRunner;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    .line 1796
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->build()Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    move-result-object v0

    .line 1797
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->launchDialog()V

    .line 1798
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Launched dialog. Waiting up to "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " ms for user response before dismissing..."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1800
    invoke-virtual {v2, v12, v13, v5}, Ljava/util/concurrent/ArrayBlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-nez v2, :cond_268c

    .line 1803
    const-string v2, "No response received. Dismissing dialog."

    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1804
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->dismissDialog()V

    goto :goto_268f

    .line 1806
    :cond_268c
    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :goto_268f
    return v55

    :sswitch_2690
    move-object v10, v1

    move-object v9, v13

    move-object v1, v14

    .line 620
    const-string v0, "remove-local-disconnection-status-listener"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a52

    .line 1498
    iget-object v0, v10, Lcom/android/server/wifi/WifiShellCommand;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v2, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda4;

    invoke-direct {v2, v10}, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/wifi/WifiShellCommand;)V

    const-string v3, "shell#remove-local-disconnection-status-listener"

    invoke-virtual {v0, v2, v3}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return v55

    :sswitch_26a8
    move-object v10, v1

    move-object v9, v13

    move-object v1, v14

    .line 620
    const-string v0, "get-coex-cell-channels"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a52

    .line 1587
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-nez v0, :cond_26be

    .line 1588
    invoke-virtual {v10, v9}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->handleDefaultCommands(Ljava/lang/String;)I

    move-result v0

    return v0

    .line 1590
    :cond_26be
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v21

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v10, Lcom/android/server/wifi/WifiShellCommand;->mCoexManager:Lcom/android/server/wifi/coex/CoexManager;

    invoke-virtual {v2}, Lcom/android/server/wifi/coex/CoexManager;->getCellChannels()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v55

    :sswitch_26d6
    move-object v10, v1

    move-object v9, v13

    move-object v1, v14

    .line 620
    const-string v0, "list-suggestions"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a52

    .line 1424
    iget-object v0, v10, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    sget-object v2, Lcom/android/server/wifi/WifiShellCommand;->SHELL_PACKAGE_NAME:Ljava/lang/String;

    .line 1425
    invoke-virtual {v0, v2}, Lcom/android/server/wifi/WifiServiceImpl;->getNetworkSuggestions(Ljava/lang/String;)Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;->getList()Ljava/util/List;

    move-result-object v0

    .line 1426
    invoke-direct {v10, v1, v0}, Lcom/android/server/wifi/WifiShellCommand;->printWifiNetworkSuggestions(Ljava/io/PrintWriter;Ljava/util/Collection;)V

    return v55

    :sswitch_26f1
    move-object v10, v1

    move-object v9, v13

    move-object v1, v14

    move-object/from16 v0, v42

    .line 620
    const-string v2, "set-mock-wifimodem-methods"

    invoke-virtual {v9, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2a52

    .line 2503
    invoke-virtual {v10}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    .line 2504
    iget-object v3, v10, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-virtual {v3, v2}, Lcom/android/server/wifi/WifiServiceImpl;->setMockWifiMethods(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_270e

    .line 2505
    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    return v55

    .line 2507
    :cond_270e
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v3, v34

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    return p1

    :sswitch_2720
    move-object v10, v1

    move-object v9, v13

    move-object v1, v14

    .line 620
    const-string v0, "network-suggestions-set-as-carrier-provider"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a52

    .line 1626
    invoke-virtual {v10}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 1627
    invoke-direct {v10, v7, v6}, Lcom/android/server/wifi/WifiShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    .line 1628
    iget-object v3, v10, Lcom/android/server/wifi/WifiShellCommand;->mWifiNetworkSuggestionsManager:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    .line 1629
    invoke-virtual {v3, v0, v2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->setAppWorkingAsCrossCarrierProvider(Ljava/lang/String;Z)V

    return v55

    :sswitch_2739
    move-object v10, v1

    move-object v9, v13

    move-object v1, v14

    .line 620
    const-string v0, "network-suggestions-has-user-approved"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a52

    .line 720
    invoke-virtual {v10}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 721
    iget-object v2, v10, Lcom/android/server/wifi/WifiShellCommand;->mWifiNetworkSuggestionsManager:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    .line 722
    invoke-virtual {v2, v0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->hasUserApprovedForApp(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2751

    move-object v6, v7

    .line 723
    :cond_2751
    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v55

    :sswitch_2755
    move-object v10, v1

    move-object v9, v13

    move-object v1, v14

    .line 620
    const-string v0, "remove-suggestion"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a52

    .line 1380
    invoke-virtual {v10}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 1381
    invoke-virtual {v10}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArg()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2774

    .line 1383
    const-string v3, "lingering"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2774

    const/4 v2, 0x1

    goto :goto_2775

    :cond_2774
    const/4 v2, 0x2

    .line 1386
    :goto_2775
    iget-object v3, v10, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    sget-object v4, Lcom/android/server/wifi/WifiShellCommand;->SHELL_PACKAGE_NAME:Ljava/lang/String;

    .line 1387
    invoke-virtual {v3, v4}, Lcom/android/server/wifi/WifiServiceImpl;->getNetworkSuggestions(Ljava/lang/String;)Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;->getList()Ljava/util/List;

    move-result-object v3

    .line 1388
    invoke-interface {v3}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v3

    new-instance v4, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda24;

    invoke-direct {v4, v0}, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda24;-><init>(Ljava/lang/String;)V

    .line 1389
    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 1390
    invoke-interface {v0}, Ljava/util/stream/Stream;->findAny()Ljava/util/Optional;

    move-result-object v0

    const/4 v5, 0x0

    .line 1391
    invoke-virtual {v0, v5}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiNetworkSuggestion;

    if-nez v0, :cond_27a1

    .line 1393
    const-string v0, "No matching suggestion to remove"

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return p1

    .line 1396
    :cond_27a1
    iget-object v3, v10, Lcom/android/server/wifi/WifiShellCommand;->mWifiService:Lcom/android/server/wifi/WifiServiceImpl;

    new-instance v4, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    .line 1397
    invoke-static {v0}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-direct {v4, v5}, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;-><init>(Ljava/util/List;)V

    sget-object v5, Lcom/android/server/wifi/WifiShellCommand;->SHELL_PACKAGE_NAME:Ljava/lang/String;

    .line 1396
    invoke-virtual {v3, v4, v5, v2}, Lcom/android/server/wifi/WifiServiceImpl;->removeNetworkSuggestions(Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;Ljava/lang/String;I)I

    .line 1400
    invoke-virtual {v0}, Landroid/net/wifi/WifiNetworkSuggestion;->isUntrusted()Z

    move-result v2

    if-nez v2, :cond_27c9

    .line 1401
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v2

    if-eqz v2, :cond_27f9

    .line 1402
    invoke-virtual {v0}, Landroid/net/wifi/WifiNetworkSuggestion;->isOemPaid()Z

    move-result v2

    if-nez v2, :cond_27c9

    invoke-virtual {v0}, Landroid/net/wifi/WifiNetworkSuggestion;->isOemPrivate()Z

    move-result v2

    if-eqz v2, :cond_27f9

    .line 1403
    :cond_27c9
    sget-object v2, Lcom/android/server/wifi/WifiShellCommand;->sActiveRequests:Ljava/util/Map;

    .line 1404
    invoke-virtual {v0}, Landroid/net/wifi/WifiNetworkSuggestion;->getSsid()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Pair;

    if-nez v0, :cond_27dd

    .line 1406
    const-string v0, "No matching request to remove"

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return p1

    .line 1409
    :cond_27dd
    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v3, v18

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1410
    iget-object v2, v10, Lcom/android/server/wifi/WifiShellCommand;->mConnectivityManager:Landroid/net/ConnectivityManager;

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Landroid/net/ConnectivityManager$NetworkCallback;

    invoke-virtual {v2, v0}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    :cond_27f9
    return v55

    :sswitch_27fa
    move-object v10, v1

    move-object v9, v13

    move-object v1, v14

    .line 620
    const-string v0, "list-all-suggestions"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a52

    .line 1430
    iget-object v0, v10, Lcom/android/server/wifi/WifiShellCommand;->mWifiNetworkSuggestionsManager:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    .line 1431
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getAllNetworkSuggestions()Ljava/util/Set;

    move-result-object v0

    .line 1432
    invoke-direct {v10, v1, v0}, Lcom/android/server/wifi/WifiShellCommand;->printWifiNetworkSuggestions(Ljava/io/PrintWriter;Ljava/util/Collection;)V

    return v55

    :sswitch_280f
    move-object v10, v1

    move-object v9, v13

    move-object v1, v14

    move-object/from16 v5, v52

    move-object/from16 v7, v53

    .line 620
    const-string v0, "set-afc-channel-allowance"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a52

    .line 2289
    new-instance v0, Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;

    invoke-direct {v0}, Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;-><init>()V

    .line 2293
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v0, Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;->availableAfcFrequencyInfos:Ljava/util/List;

    .line 2294
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v0, Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;->availableAfcChannelInfos:Ljava/util/List;

    move/from16 v2, v55

    move v3, v2

    .line 2297
    :goto_2834
    invoke-virtual {v10}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_295c

    .line 2298
    invoke-virtual {v6}, Ljava/lang/Object;->hashCode()I

    move-result v8

    const/16 v11, 0x5d6

    if-eq v8, v11, :cond_28e0

    const/16 v11, 0x5d8

    if-eq v8, v11, :cond_28c4

    const/16 v3, 0x5d9

    if-eq v8, v3, :cond_284c

    goto/16 :goto_2956

    :cond_284c
    const-string v3, "-f"

    invoke-virtual {v6, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2956

    .line 2311
    invoke-virtual {v10}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v3

    .line 2313
    const-string v6, "none"

    invoke-virtual {v3, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2861

    goto :goto_28c0

    .line 2318
    :cond_2861
    const-string v6, ":"

    invoke-virtual {v3, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 2319
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    iput-object v6, v0, Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;->availableAfcFrequencyInfos:Ljava/util/List;

    move/from16 v6, v55

    .line 2321
    :goto_2870
    array-length v8, v3

    if-ge v6, v8, :cond_28c0

    .line 2322
    aget-object v8, v3, v6

    const-string v11, ","

    invoke-virtual {v8, v11}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    .line 2324
    array-length v11, v8

    const/4 v12, 0x3

    if-ne v11, v12, :cond_28a8

    .line 2330
    new-instance v11, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcFrequencyInfo;

    invoke-direct {v11}, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcFrequencyInfo;-><init>()V

    .line 2333
    aget-object v12, v8, v55

    .line 2334
    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v12

    iput v12, v11, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcFrequencyInfo;->startFrequencyMhz:I

    const/16 v54, 0x1

    .line 2335
    aget-object v12, v8, v54

    .line 2336
    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v12

    iput v12, v11, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcFrequencyInfo;->endFrequencyMhz:I

    const/16 v50, 0x2

    .line 2337
    aget-object v8, v8, v50

    .line 2338
    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    iput v8, v11, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcFrequencyInfo;->maxPsdDbmPerMhz:I

    .line 2340
    iget-object v8, v0, Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;->availableAfcFrequencyInfos:Ljava/util/List;

    .line 2341
    invoke-interface {v8, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_2870

    .line 2325
    :cond_28a8
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Each frequency in the available frequency list should have 3 values, but found one with "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v3, v8

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_28c0
    :goto_28c0
    const/4 v3, 0x1

    :goto_28c1
    const/4 v12, 0x3

    goto/16 :goto_2834

    .line 2298
    :cond_28c4
    const-string v2, "-e"

    invoke-virtual {v6, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2956

    .line 2300
    invoke-virtual {v10}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 2304
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    mul-int/lit16 v2, v2, 0x3e8

    int-to-long v13, v2

    add-long/2addr v11, v13

    iput-wide v11, v0, Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;->availabilityExpireTimeMs:J

    const/4 v2, 0x1

    goto :goto_28c1

    .line 2298
    :cond_28e0
    invoke-virtual {v6, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2956

    .line 2348
    invoke-virtual {v10}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v3

    .line 2350
    const-string v6, "none"

    invoke-virtual {v3, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_28f4

    :cond_28f2
    const/4 v12, 0x3

    goto :goto_2953

    .line 2355
    :cond_28f4
    const-string v6, ":"

    invoke-virtual {v3, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 2356
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    iput-object v6, v0, Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;->availableAfcChannelInfos:Ljava/util/List;

    move/from16 v6, v55

    .line 2358
    :goto_2903
    array-length v8, v3

    if-ge v6, v8, :cond_28f2

    .line 2359
    aget-object v8, v3, v6

    const-string v11, ","

    invoke-virtual {v8, v11}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    .line 2361
    array-length v11, v8

    const/4 v12, 0x3

    if-ne v11, v12, :cond_293b

    .line 2367
    new-instance v11, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcChannelInfo;

    invoke-direct {v11}, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcChannelInfo;-><init>()V

    .line 2370
    aget-object v13, v8, v55

    .line 2371
    invoke-static {v13}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v13

    iput v13, v11, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcChannelInfo;->globalOperatingClass:I

    const/16 v54, 0x1

    .line 2372
    aget-object v13, v8, v54

    invoke-static {v13}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v13

    iput v13, v11, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcChannelInfo;->channelCfi:I

    const/16 v50, 0x2

    .line 2373
    aget-object v8, v8, v50

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    iput v8, v11, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcChannelInfo;->maxEirpDbm:I

    .line 2375
    iget-object v8, v0, Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;->availableAfcChannelInfos:Ljava/util/List;

    invoke-interface {v8, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_2903

    .line 2362
    :cond_293b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Each channel in the available channel list should have 3 values, but found one with "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v3, v8

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :goto_2953
    const/4 v3, 0x1

    goto/16 :goto_2834

    .line 2381
    :cond_2956
    :goto_2956
    const-string v0, "Unrecognized command line argument."

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return p1

    :cond_295c
    if-nez v2, :cond_2964

    .line 2387
    const-string v0, "Please include the -e flag to set the seconds until the availability expires."

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return p1

    :cond_2964
    if-nez v3, :cond_296c

    .line 2392
    const-string v0, "Please include at least one of the -f or -c flags to set the frequency or channel availability."

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return p1

    .line 2397
    :cond_296c
    new-instance v2, Ljava/util/concurrent/ArrayBlockingQueue;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    .line 2398
    iget-object v3, v10, Lcom/android/server/wifi/WifiShellCommand;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v6, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda9;

    invoke-direct {v6, v10, v0, v2}, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda9;-><init>(Lcom/android/server/wifi/WifiShellCommand;Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;Ljava/util/concurrent/ArrayBlockingQueue;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v6, v0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    const-wide/16 v3, 0xbb8

    .line 2409
    invoke-virtual {v2, v3, v4, v5}, Ljava/util/concurrent/ArrayBlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_299b

    .line 2411
    const-string v0, "Setting the allowed AFC channels and frequencies timed out."

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_299e

    .line 2413
    :cond_299b
    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :goto_299e
    return v55

    :sswitch_299f
    move-object v10, v1

    move-object v9, v13

    move-object v1, v14

    .line 620
    const-string v0, "force-softap-band"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a52

    .line 800
    invoke-direct {v10, v11, v5}, Lcom/android/server/wifi/WifiShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_29f1

    .line 802
    invoke-virtual {v10}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 803
    const-string v2, "2"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_29c8

    .line 804
    iget-object v0, v10, Lcom/android/server/wifi/WifiShellCommand;->mWifiApConfigStore:Lcom/android/server/wifi/WifiApConfigStore;

    move/from16 v2, p1

    move/from16 v13, v55

    const/4 v3, 0x1

    invoke-virtual {v0, v3, v13, v2}, Lcom/android/server/wifi/WifiApConfigStore;->enableForceSoftApBandOrChannel(III)V

    :goto_29c6
    const/4 v13, 0x0

    goto :goto_29e9

    .line 807
    :cond_29c8
    const-string v2, "5"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_29d9

    .line 808
    iget-object v0, v10, Lcom/android/server/wifi/WifiShellCommand;->mWifiApConfigStore:Lcom/android/server/wifi/WifiApConfigStore;

    const/4 v2, -0x1

    const/4 v3, 0x2

    const/4 v13, 0x0

    invoke-virtual {v0, v3, v13, v2}, Lcom/android/server/wifi/WifiApConfigStore;->enableForceSoftApBandOrChannel(III)V

    goto :goto_29c6

    .line 811
    :cond_29d9
    const-string v2, "6"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_29ea

    .line 812
    iget-object v0, v10, Lcom/android/server/wifi/WifiShellCommand;->mWifiApConfigStore:Lcom/android/server/wifi/WifiApConfigStore;

    const/4 v2, 0x4

    const/4 v3, -0x1

    const/4 v13, 0x0

    invoke-virtual {v0, v2, v13, v3}, Lcom/android/server/wifi/WifiApConfigStore;->enableForceSoftApBandOrChannel(III)V

    :goto_29e9
    return v13

    .line 816
    :cond_29ea
    const-string v0, "Invalid argument to \'force-softap-band enabled\' - must be a valid band integer (2|5|6)"

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v2, -0x1

    return v2

    .line 822
    :cond_29f1
    iget-object v0, v10, Lcom/android/server/wifi/WifiShellCommand;->mWifiApConfigStore:Lcom/android/server/wifi/WifiApConfigStore;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiApConfigStore;->disableForceSoftApBandOrChannel()V

    const/16 v55, 0x0

    return v55

    :sswitch_29f9
    move-object v10, v1

    move-object v9, v13

    move-object v1, v14

    .line 620
    const-string v0, "remove-all-requests"

    invoke-virtual {v9, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a52

    .line 1534
    sget-object v0, Lcom/android/server/wifi/WifiShellCommand;->sActiveRequests:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2a13

    .line 1535
    const-string v0, "No active requests"

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v2, -0x1

    return v2

    .line 1539
    :cond_2a13
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2a1b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2a4a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/Pair;

    .line 1540
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Removing request: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1541
    iget-object v3, v10, Lcom/android/server/wifi/WifiShellCommand;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v4, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda7;

    invoke-direct {v4, v10, v2}, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/wifi/WifiShellCommand;Landroid/util/Pair;)V

    const-string v2, "shell#remove-request"

    invoke-virtual {v3, v4, v2}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    goto :goto_2a1b

    .line 1545
    :cond_2a4a
    sget-object v0, Lcom/android/server/wifi/WifiShellCommand;->sActiveRequests:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    const/16 v55, 0x0

    return v55

    .line 3470
    :cond_2a52
    :goto_2a52
    invoke-virtual {v10, v9}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->handleDefaultCommands(Ljava/lang/String;)I

    move-result v0
    :try_end_2a56
    .catch Ljava/lang/IllegalArgumentException; {:try_start_22d0 .. :try_end_2a56} :catch_14f3
    .catch Ljava/lang/Exception; {:try_start_22d0 .. :try_end_2a56} :catch_14f0

    return v0

    .line 3476
    :goto_2a57
    const-string v2, "Exception while executing WifiShellCommand: "

    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3477
    invoke-virtual {v0, v1}, Ljava/lang/Exception;->printStackTrace(Ljava/io/PrintWriter;)V

    :goto_2a5f
    const/4 v2, -0x1

    return v2

    .line 3473
    :goto_2a61
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Invalid args for "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_2a5f

    nop

    :sswitch_data_2a7c
    .sparse-switch
        -0x7ef62ee7 -> :sswitch_29f9
        -0x7cc82239 -> :sswitch_299f
        -0x7b5efe8c -> :sswitch_280f
        -0x7767b26c -> :sswitch_27fa
        -0x77257d13 -> :sswitch_2755
        -0x75908637 -> :sswitch_2739
        -0x74ad3987 -> :sswitch_2720
        -0x7435949e -> :sswitch_26f1
        -0x7227c3c0 -> :sswitch_26d6
        -0x7177b37c -> :sswitch_26a8
        -0x715c795d -> :sswitch_2690
        -0x7153c2c3 -> :sswitch_2561
        -0x703fd3b5 -> :sswitch_2539
        -0x6fe9c142 -> :sswitch_2521
        -0x6eee8858 -> :sswitch_250c
        -0x6d6997a7 -> :sswitch_2439
        -0x6c32cf95 -> :sswitch_241c
        -0x680d2437 -> :sswitch_23eb
        -0x65293872 -> :sswitch_23c8
        -0x64e8dbf5 -> :sswitch_2240
        -0x611becfa -> :sswitch_221d
        -0x60886fa7 -> :sswitch_21bb
        -0x60856ef8 -> :sswitch_21a3
        -0x5b2fa365 -> :sswitch_2152
        -0x5a5d40db -> :sswitch_206c
        -0x5907a5d6 -> :sswitch_1fbf
        -0x5905d5a0 -> :sswitch_1f65
        -0x56b4d07f -> :sswitch_1f3d
        -0x54a5e76c -> :sswitch_1f14
        -0x543a0e5c -> :sswitch_1ea8
        -0x53172395 -> :sswitch_1e64
        -0x50f8272b -> :sswitch_1e26
        -0x4d15ff0f -> :sswitch_1e0d
        -0x4b91631a -> :sswitch_1d9b
        -0x4a1ff686 -> :sswitch_1d7c
        -0x49dcdc37 -> :sswitch_1cc4
        -0x48d0183a -> :sswitch_1cab
        -0x47ed6fa7 -> :sswitch_1b0e
        -0x46876fac -> :sswitch_1a93
        -0x460cc76d -> :sswitch_1a6f
        -0x4506afec -> :sswitch_1a54
        -0x44094398 -> :sswitch_1a12
        -0x43a1a299 -> :sswitch_18e1
        -0x427feabd -> :sswitch_18c5
        -0x41475965 -> :sswitch_1899
        -0x3dacb78c -> :sswitch_184f
        -0x3bf65c23 -> :sswitch_182e
        -0x38e303c0 -> :sswitch_1812
        -0x37f9817b -> :sswitch_17e0
        -0x36e6199b -> :sswitch_17a3
        -0x35b1c943 -> :sswitch_178a
        -0x3532300e -> :sswitch_1777
        -0x3481a53a -> :sswitch_1762
        -0x3066405a -> :sswitch_172b
        -0x2fb08925 -> :sswitch_1704
        -0x2f28edf8 -> :sswitch_1670
        -0x27a02170 -> :sswitch_164e
        -0x2604f18c -> :sswitch_1528
        -0x25dd4360 -> :sswitch_149c
        -0x2332f408 -> :sswitch_147c
        -0x226b7c8d -> :sswitch_145e
        -0x225a4a9a -> :sswitch_141d
        -0x21074645 -> :sswitch_13f0
        -0x1e211a6f -> :sswitch_13d0
        -0x1e1e7e5c -> :sswitch_13b4
        -0x1c1d78f3 -> :sswitch_1398
        -0x173b8867 -> :sswitch_1349
        -0x15dc6950 -> :sswitch_1332
        -0x146d791e -> :sswitch_1315
        -0x129832b0 -> :sswitch_12f4
        -0xf5a4b7b -> :sswitch_12d7
        -0xb4468dd -> :sswitch_127a
        -0xa1150d0 -> :sswitch_1256
        -0x92ac157 -> :sswitch_11fb
        -0x8c860c7 -> :sswitch_11ea
        -0x6afba40 -> :sswitch_11d5
        -0x3f745b0 -> :sswitch_11c4
        -0x2ee2c9d -> :sswitch_1139
        -0x1c50aa6 -> :sswitch_109a
        -0x1401db2 -> :sswitch_106f
        0x20ffd75 -> :sswitch_1049
        0x3f3d210 -> :sswitch_102b
        0x8b49684 -> :sswitch_1016
        0xe053819 -> :sswitch_1001
        0x10919dd1 -> :sswitch_fd1
        0x13b8aec2 -> :sswitch_f13
        0x13dd6f3e -> :sswitch_eae
        0x15293f82 -> :sswitch_ea0
        0x1dcf2234 -> :sswitch_e8f
        0x21000a46 -> :sswitch_e4f
        0x220a3cd9 -> :sswitch_e31
        0x273261bc -> :sswitch_e15
        0x2791b1e5 -> :sswitch_dea
        0x27ebaed3 -> :sswitch_db6
        0x2941b6f1 -> :sswitch_da5
        0x2b8d9ae8 -> :sswitch_d90
        0x2c3c6c53 -> :sswitch_ced
        0x2f244f37 -> :sswitch_cc9
        0x32eaaf68 -> :sswitch_ca2
        0x3533beb0 -> :sswitch_bea
        0x3ec5b707 -> :sswitch_b82
        0x3ffc985c -> :sswitch_b71
        0x40e6ba66 -> :sswitch_b58
        0x4260a431 -> :sswitch_a40
        0x42aa30b9 -> :sswitch_a06
        0x42ccb834 -> :sswitch_9e5
        0x42ec7606 -> :sswitch_9d0
        0x43584531 -> :sswitch_9c2
        0x451681b0 -> :sswitch_99d
        0x456e650e -> :sswitch_988
        0x45f71d63 -> :sswitch_945
        0x479a558d -> :sswitch_928
        0x4ab03259 -> :sswitch_7dd
        0x4bb2cf8f -> :sswitch_772
        0x4e400725 -> :sswitch_755
        0x4e9c936d -> :sswitch_6e4
        0x52992b39 -> :sswitch_650
        0x53be0413 -> :sswitch_603
        0x541e8930 -> :sswitch_5ea
        0x544b9c0a -> :sswitch_5d8
        0x54e8ff71 -> :sswitch_5c0
        0x5721c256 -> :sswitch_5a4
        0x5b1021eb -> :sswitch_588
        0x5e6590b9 -> :sswitch_572
        0x613d4288 -> :sswitch_4d7
        0x62cd2f9a -> :sswitch_4c2
        0x66243119 -> :sswitch_4b1
        0x67355a04 -> :sswitch_491
        0x6f9ad35d -> :sswitch_41f
        0x72898502 -> :sswitch_3ef
        0x73f76875 -> :sswitch_21f
        0x75c8f641 -> :sswitch_208
        0x79c0cbea -> :sswitch_1cd
        0x7be182de -> :sswitch_1a9
        0x7dcc8de6 -> :sswitch_138
        0x7ea1cd84 -> :sswitch_122
        0x7f8622a9 -> :sswitch_107
    .end sparse-switch

    :pswitch_data_2ca2
    .packed-switch 0x5df
        :pswitch_84b
        :pswitch_835
        :pswitch_823
    .end packed-switch

    :sswitch_data_2cac
    .sparse-switch
        -0x3d122a63 -> :sswitch_2133
        -0x352a9fef -> :sswitch_211d
        0x2e3aea -> :sswitch_2105
        0x74b5813e -> :sswitch_20eb
        0x7ee9a10a -> :sswitch_20c3
    .end sparse-switch

    :pswitch_data_2cc2
    .packed-switch 0x5df
        :pswitch_25be
        :pswitch_25af
        :pswitch_25a0
    .end packed-switch
.end method

.method public onHelp()V
    .registers 3

    .line 4733
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    .line 4734
    const-string v1, "Wi-Fi (wifi) commands:"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4735
    const-string v1, "  help or -h"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4736
    const-string v1, "    Print this help text."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4737
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiShellCommand;->onHelpNonPrivileged(Ljava/io/PrintWriter;)V

    .line 4738
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    if-nez v1, :cond_1f

    .line 4739
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiShellCommand;->onHelpPrivileged(Ljava/io/PrintWriter;)V

    .line 4741
    :cond_1f
    invoke-virtual {v0}, Ljava/io/PrintWriter;->println()V

    return-void
.end method
