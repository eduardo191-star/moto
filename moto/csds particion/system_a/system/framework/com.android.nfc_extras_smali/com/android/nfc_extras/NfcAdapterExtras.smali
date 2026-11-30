.class public final Lcom/android/nfc_extras/NfcAdapterExtras;
.super Ljava/lang/Object;
.source "NfcAdapterExtras.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/nfc_extras/NfcAdapterExtras$CardEmulationRoute;
    }
.end annotation


# static fields
.field public static final ACTION_RF_FIELD_OFF_DETECTED:Ljava/lang/String; = "com.android.nfc_extras.action.RF_FIELD_OFF_DETECTED"

.field public static final ACTION_RF_FIELD_ON_DETECTED:Ljava/lang/String; = "com.android.nfc_extras.action.RF_FIELD_ON_DETECTED"

.field private static final ROUTE_OFF:Lcom/android/nfc_extras/NfcAdapterExtras$CardEmulationRoute;

.field private static final TAG:Ljava/lang/String; = "NfcAdapterExtras"

.field private static final sNfcExtras:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Landroid/nfc/NfcAdapter;",
            "Lcom/android/nfc_extras/NfcAdapterExtras;",
            ">;"
        }
    .end annotation
.end field

.field private static sService:Landroid/nfc/INfcAdapterExtras;


# instance fields
.field private final mAdapter:Landroid/nfc/NfcAdapter;

.field private final mEmbeddedEe:Lcom/android/nfc_extras/NfcExecutionEnvironment;

.field final mPackageName:Ljava/lang/String;

.field private final mRouteOnWhenScreenOn:Lcom/android/nfc_extras/NfcAdapterExtras$CardEmulationRoute;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 67
    new-instance v0, Lcom/android/nfc_extras/NfcAdapterExtras$CardEmulationRoute;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/nfc_extras/NfcAdapterExtras$CardEmulationRoute;-><init>(ILcom/android/nfc_extras/NfcExecutionEnvironment;)V

    sput-object v0, Lcom/android/nfc_extras/NfcAdapterExtras;->ROUTE_OFF:Lcom/android/nfc_extras/NfcAdapterExtras$CardEmulationRoute;

    .line 71
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/nfc_extras/NfcAdapterExtras;->sNfcExtras:Ljava/util/HashMap;

    return-void
.end method

.method private constructor <init>(Landroid/nfc/NfcAdapter;)V
    .registers 5
    .param p1, "adapter"    # Landroid/nfc/NfcAdapter;

    .line 142
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 143
    iput-object p1, p0, Lcom/android/nfc_extras/NfcAdapterExtras;->mAdapter:Landroid/nfc/NfcAdapter;

    .line 144
    invoke-static {p1}, Lcom/android/nfc_extras/NfcAdapterExtras;->getContextFromNfcAdapter(Landroid/nfc/NfcAdapter;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/nfc_extras/NfcAdapterExtras;->mPackageName:Ljava/lang/String;

    .line 145
    new-instance v0, Lcom/android/nfc_extras/NfcExecutionEnvironment;

    invoke-direct {v0, p0}, Lcom/android/nfc_extras/NfcExecutionEnvironment;-><init>(Lcom/android/nfc_extras/NfcAdapterExtras;)V

    iput-object v0, p0, Lcom/android/nfc_extras/NfcAdapterExtras;->mEmbeddedEe:Lcom/android/nfc_extras/NfcExecutionEnvironment;

    .line 146
    new-instance v0, Lcom/android/nfc_extras/NfcAdapterExtras$CardEmulationRoute;

    const/4 v1, 0x2

    iget-object v2, p0, Lcom/android/nfc_extras/NfcAdapterExtras;->mEmbeddedEe:Lcom/android/nfc_extras/NfcExecutionEnvironment;

    invoke-direct {v0, v1, v2}, Lcom/android/nfc_extras/NfcAdapterExtras$CardEmulationRoute;-><init>(ILcom/android/nfc_extras/NfcExecutionEnvironment;)V

    iput-object v0, p0, Lcom/android/nfc_extras/NfcAdapterExtras;->mRouteOnWhenScreenOn:Lcom/android/nfc_extras/NfcAdapterExtras$CardEmulationRoute;

    .line 148
    return-void
.end method

.method private static attemptDeadServiceRecoveryOnNfcAdapter(Landroid/nfc/NfcAdapter;Ljava/lang/Exception;)V
    .registers 8
    .param p0, "adapter"    # Landroid/nfc/NfcAdapter;
    .param p1, "e"    # Ljava/lang/Exception;

    .line 190
    :try_start_0
    const-class v0, Landroid/nfc/NfcAdapter;

    const-string v1, "attemptDeadServiceRecovery"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/lang/Exception;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 192
    .local v0, "method":Ljava/lang/reflect/Method;
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 193
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1a
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_1a} :catch_1c
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_1a} :catch_1c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_1a} :catch_1c
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_1a} :catch_1c
    .catch Ljava/lang/IllegalAccessError; {:try_start_0 .. :try_end_1a} :catch_1c
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_1a} :catch_1c

    .line 197
    nop

    .end local v0    # "method":Ljava/lang/reflect/Method;
    goto :goto_24

    .line 194
    :catch_1c
    move-exception v0

    .line 196
    .local v0, "ex":Ljava/lang/Throwable;
    const-string v1, "NfcAdapterExtras"

    const-string v2, "Unable to attempt dead service recovery on NfcAdapter"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 198
    .end local v0    # "ex":Ljava/lang/Throwable;
    :goto_24
    return-void
.end method

.method public static get(Landroid/nfc/NfcAdapter;)Lcom/android/nfc_extras/NfcAdapterExtras;
    .registers 5
    .param p0, "adapter"    # Landroid/nfc/NfcAdapter;

    .line 123
    invoke-static {p0}, Lcom/android/nfc_extras/NfcAdapterExtras;->getContextFromNfcAdapter(Landroid/nfc/NfcAdapter;)Landroid/content/Context;

    move-result-object v0

    .line 124
    .local v0, "context":Landroid/content/Context;
    if-eqz v0, :cond_2a

    .line 129
    const-class v1, Lcom/android/nfc_extras/NfcAdapterExtras;

    monitor-enter v1

    .line 130
    :try_start_9
    sget-object v2, Lcom/android/nfc_extras/NfcAdapterExtras;->sService:Landroid/nfc/INfcAdapterExtras;

    if-nez v2, :cond_10

    .line 131
    invoke-static {p0}, Lcom/android/nfc_extras/NfcAdapterExtras;->initService(Landroid/nfc/NfcAdapter;)V

    .line 133
    :cond_10
    sget-object v2, Lcom/android/nfc_extras/NfcAdapterExtras;->sNfcExtras:Ljava/util/HashMap;

    invoke-virtual {v2, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/nfc_extras/NfcAdapterExtras;

    .line 134
    .local v2, "extras":Lcom/android/nfc_extras/NfcAdapterExtras;
    if-nez v2, :cond_25

    .line 135
    new-instance v3, Lcom/android/nfc_extras/NfcAdapterExtras;

    invoke-direct {v3, p0}, Lcom/android/nfc_extras/NfcAdapterExtras;-><init>(Landroid/nfc/NfcAdapter;)V

    move-object v2, v3

    .line 136
    sget-object v3, Lcom/android/nfc_extras/NfcAdapterExtras;->sNfcExtras:Ljava/util/HashMap;

    invoke-virtual {v3, p0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 138
    :cond_25
    monitor-exit v1

    return-object v2

    .line 139
    .end local v2    # "extras":Lcom/android/nfc_extras/NfcAdapterExtras;
    :catchall_27
    move-exception v2

    monitor-exit v1
    :try_end_29
    .catchall {:try_start_9 .. :try_end_29} :catchall_27

    throw v2

    .line 125
    :cond_2a
    new-instance v1, Ljava/lang/UnsupportedOperationException;

    const-string v2, "You must pass a context to your NfcAdapter to use the NFC extras APIs"

    invoke-direct {v1, v2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static getContextFromNfcAdapter(Landroid/nfc/NfcAdapter;)Landroid/content/Context;
    .registers 5
    .param p0, "adapter"    # Landroid/nfc/NfcAdapter;

    .line 103
    :try_start_0
    const-class v0, Landroid/nfc/NfcAdapter;

    const-string v1, "getContext"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 104
    .local v0, "method":Ljava/lang/reflect/Method;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 105
    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;
    :try_end_17
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_17} :catch_18
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_17} :catch_18
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_17} :catch_18
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_17} :catch_18
    .catch Ljava/lang/IllegalAccessError; {:try_start_0 .. :try_end_17} :catch_18
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_17} :catch_18

    return-object v1

    .line 106
    .end local v0    # "method":Ljava/lang/reflect/Method;
    :catch_18
    move-exception v0

    .line 108
    .local v0, "e":Ljava/lang/Throwable;
    const-string v1, "NfcAdapterExtras"

    const-string v2, "Unable to get context from NfcAdapter"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    .end local v0    # "e":Ljava/lang/Throwable;
    const/4 v0, 0x0

    return-object v0
.end method

.method private static getNfcAdapterExtrasInterfaceFromNfcAdapter(Landroid/nfc/NfcAdapter;)Landroid/nfc/INfcAdapterExtras;
    .registers 5
    .param p0, "adapter"    # Landroid/nfc/NfcAdapter;

    .line 82
    :try_start_0
    const-class v0, Landroid/nfc/NfcAdapter;

    const-string v1, "getNfcAdapterExtrasInterface"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 83
    .local v0, "method":Ljava/lang/reflect/Method;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 84
    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/nfc/INfcAdapterExtras;
    :try_end_17
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_17} :catch_18
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_17} :catch_18
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_17} :catch_18
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_17} :catch_18
    .catch Ljava/lang/IllegalAccessError; {:try_start_0 .. :try_end_17} :catch_18
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_17} :catch_18

    return-object v1

    .line 85
    .end local v0    # "method":Ljava/lang/reflect/Method;
    :catch_18
    move-exception v0

    .line 87
    .local v0, "e":Ljava/lang/Throwable;
    const-string v1, "NfcAdapterExtras"

    const-string v2, "Unable to get context from NfcAdapter"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    .end local v0    # "e":Ljava/lang/Throwable;
    const/4 v0, 0x0

    return-object v0
.end method

.method private static initService(Landroid/nfc/NfcAdapter;)V
    .registers 2
    .param p0, "adapter"    # Landroid/nfc/NfcAdapter;

    .line 94
    invoke-static {p0}, Lcom/android/nfc_extras/NfcAdapterExtras;->getNfcAdapterExtrasInterfaceFromNfcAdapter(Landroid/nfc/NfcAdapter;)Landroid/nfc/INfcAdapterExtras;

    move-result-object v0

    .line 95
    .local v0, "service":Landroid/nfc/INfcAdapterExtras;
    if-eqz v0, :cond_8

    .line 97
    sput-object v0, Lcom/android/nfc_extras/NfcAdapterExtras;->sService:Landroid/nfc/INfcAdapterExtras;

    .line 99
    :cond_8
    return-void
.end method


# virtual methods
.method attemptDeadServiceRecovery(Ljava/lang/Exception;)V
    .registers 4
    .param p1, "e"    # Ljava/lang/Exception;

    .line 204
    const-string v0, "NfcAdapterExtras"

    const-string v1, "NFC Adapter Extras dead - attempting to recover"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    iget-object v0, p0, Lcom/android/nfc_extras/NfcAdapterExtras;->mAdapter:Landroid/nfc/NfcAdapter;

    invoke-static {v0, p1}, Lcom/android/nfc_extras/NfcAdapterExtras;->attemptDeadServiceRecoveryOnNfcAdapter(Landroid/nfc/NfcAdapter;Ljava/lang/Exception;)V

    .line 206
    iget-object v0, p0, Lcom/android/nfc_extras/NfcAdapterExtras;->mAdapter:Landroid/nfc/NfcAdapter;

    invoke-static {v0}, Lcom/android/nfc_extras/NfcAdapterExtras;->initService(Landroid/nfc/NfcAdapter;)V

    .line 207
    return-void
.end method

.method public authenticate([B)V
    .registers 4
    .param p1, "token"    # [B

    .line 273
    :try_start_0
    sget-object v0, Lcom/android/nfc_extras/NfcAdapterExtras;->sService:Landroid/nfc/INfcAdapterExtras;

    iget-object v1, p0, Lcom/android/nfc_extras/NfcAdapterExtras;->mPackageName:Ljava/lang/String;

    invoke-interface {v0, v1, p1}, Landroid/nfc/INfcAdapterExtras;->authenticate(Ljava/lang/String;[B)V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_7} :catch_8

    .line 276
    goto :goto_c

    .line 274
    :catch_8
    move-exception v0

    .line 275
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {p0, v0}, Lcom/android/nfc_extras/NfcAdapterExtras;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 277
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_c
    return-void
.end method

.method public getCardEmulationRoute()Lcom/android/nfc_extras/NfcAdapterExtras$CardEmulationRoute;
    .registers 3

    .line 221
    :try_start_0
    sget-object v0, Lcom/android/nfc_extras/NfcAdapterExtras;->sService:Landroid/nfc/INfcAdapterExtras;

    iget-object v1, p0, Lcom/android/nfc_extras/NfcAdapterExtras;->mPackageName:Ljava/lang/String;

    invoke-interface {v0, v1}, Landroid/nfc/INfcAdapterExtras;->getCardEmulationRoute(Ljava/lang/String;)I

    move-result v0

    .line 222
    .local v0, "route":I
    const/4 v1, 0x1

    if-ne v0, v1, :cond_e

    .line 223
    sget-object v1, Lcom/android/nfc_extras/NfcAdapterExtras;->ROUTE_OFF:Lcom/android/nfc_extras/NfcAdapterExtras$CardEmulationRoute;

    goto :goto_10

    .line 224
    :cond_e
    iget-object v1, p0, Lcom/android/nfc_extras/NfcAdapterExtras;->mRouteOnWhenScreenOn:Lcom/android/nfc_extras/NfcAdapterExtras$CardEmulationRoute;
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_10} :catch_11

    .line 222
    :goto_10
    return-object v1

    .line 225
    .end local v0    # "route":I
    :catch_11
    move-exception v0

    .line 226
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {p0, v0}, Lcom/android/nfc_extras/NfcAdapterExtras;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 227
    sget-object v1, Lcom/android/nfc_extras/NfcAdapterExtras;->ROUTE_OFF:Lcom/android/nfc_extras/NfcAdapterExtras$CardEmulationRoute;

    return-object v1
.end method

.method public getDriverName()Ljava/lang/String;
    .registers 3

    .line 289
    :try_start_0
    sget-object v0, Lcom/android/nfc_extras/NfcAdapterExtras;->sService:Landroid/nfc/INfcAdapterExtras;

    iget-object v1, p0, Lcom/android/nfc_extras/NfcAdapterExtras;->mPackageName:Ljava/lang/String;

    invoke-interface {v0, v1}, Landroid/nfc/INfcAdapterExtras;->getDriverName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_8} :catch_9

    return-object v0

    .line 290
    :catch_9
    move-exception v0

    .line 291
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {p0, v0}, Lcom/android/nfc_extras/NfcAdapterExtras;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 292
    const-string v1, ""

    return-object v1
.end method

.method public getEmbeddedExecutionEnvironment()Lcom/android/nfc_extras/NfcExecutionEnvironment;
    .registers 2

    .line 259
    iget-object v0, p0, Lcom/android/nfc_extras/NfcAdapterExtras;->mEmbeddedEe:Lcom/android/nfc_extras/NfcExecutionEnvironment;

    return-object v0
.end method

.method getService()Landroid/nfc/INfcAdapterExtras;
    .registers 2

    .line 210
    sget-object v0, Lcom/android/nfc_extras/NfcAdapterExtras;->sService:Landroid/nfc/INfcAdapterExtras;

    return-object v0
.end method

.method public setCardEmulationRoute(Lcom/android/nfc_extras/NfcAdapterExtras$CardEmulationRoute;)V
    .registers 5
    .param p1, "route"    # Lcom/android/nfc_extras/NfcAdapterExtras$CardEmulationRoute;

    .line 243
    :try_start_0
    sget-object v0, Lcom/android/nfc_extras/NfcAdapterExtras;->sService:Landroid/nfc/INfcAdapterExtras;

    iget-object v1, p0, Lcom/android/nfc_extras/NfcAdapterExtras;->mPackageName:Ljava/lang/String;

    iget v2, p1, Lcom/android/nfc_extras/NfcAdapterExtras$CardEmulationRoute;->route:I

    invoke-interface {v0, v1, v2}, Landroid/nfc/INfcAdapterExtras;->setCardEmulationRoute(Ljava/lang/String;I)V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_9} :catch_a

    .line 246
    goto :goto_e

    .line 244
    :catch_a
    move-exception v0

    .line 245
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {p0, v0}, Lcom/android/nfc_extras/NfcAdapterExtras;->attemptDeadServiceRecovery(Ljava/lang/Exception;)V

    .line 247
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_e
    return-void
.end method
