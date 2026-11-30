.class public Lcom/fingerprints/extension/FpcExtService;
.super Ljava/lang/Object;
.source "FpcExtService.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# static fields
.field private static instance:Lcom/fingerprints/extension/FpcExtService;

.field private static mFpcExtensionService:Lcom/fingerprints/fpc/extension/IFpcExtension;


# instance fields
.field private mCallbackMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/fingerprints/extension/IFpcExtServiceCallback;",
            ">;"
        }
    .end annotation
.end field

.field private mFpcExtensionCallback:Lcom/fingerprints/fpc/extension/IFpcExtensionCallback;

.field private mLogger:Lcom/fingerprints/extension/util/Logger;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 25
    const/4 v0, 0x0

    sput-object v0, Lcom/fingerprints/extension/FpcExtService;->mFpcExtensionService:Lcom/fingerprints/fpc/extension/IFpcExtension;

    return-void
.end method

.method private constructor <init>()V
    .registers 3

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    new-instance v0, Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/fingerprints/extension/util/Logger;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/fingerprints/extension/FpcExtService;->mLogger:Lcom/fingerprints/extension/util/Logger;

    .line 27
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/fingerprints/extension/FpcExtService;->mCallbackMap:Ljava/util/Map;

    .line 47
    new-instance v0, Lcom/fingerprints/extension/FpcExtService$1;

    invoke-direct {v0, p0}, Lcom/fingerprints/extension/FpcExtService$1;-><init>(Lcom/fingerprints/extension/FpcExtService;)V

    iput-object v0, p0, Lcom/fingerprints/extension/FpcExtService;->mFpcExtensionCallback:Lcom/fingerprints/fpc/extension/IFpcExtensionCallback;

    .line 42
    sget-object v0, Lcom/fingerprints/extension/FpcExtService;->mFpcExtensionService:Lcom/fingerprints/fpc/extension/IFpcExtension;

    if-nez v0, :cond_2a

    .line 43
    invoke-direct {p0}, Lcom/fingerprints/extension/FpcExtService;->getExtensionService()Lcom/fingerprints/fpc/extension/IFpcExtension;

    move-result-object v0

    sput-object v0, Lcom/fingerprints/extension/FpcExtService;->mFpcExtensionService:Lcom/fingerprints/fpc/extension/IFpcExtension;

    .line 45
    :cond_2a
    return-void
.end method

.method static synthetic access$000(Lcom/fingerprints/extension/FpcExtService;)Lcom/fingerprints/extension/util/Logger;
    .registers 2
    .param p0, "x0"    # Lcom/fingerprints/extension/FpcExtService;

    .line 23
    iget-object v0, p0, Lcom/fingerprints/extension/FpcExtService;->mLogger:Lcom/fingerprints/extension/util/Logger;

    return-object v0
.end method

.method static synthetic access$100(Lcom/fingerprints/extension/FpcExtService;)Ljava/util/Map;
    .registers 2
    .param p0, "x0"    # Lcom/fingerprints/extension/FpcExtService;

    .line 23
    iget-object v0, p0, Lcom/fingerprints/extension/FpcExtService;->mCallbackMap:Ljava/util/Map;

    return-object v0
.end method

.method private getExtensionService()Lcom/fingerprints/fpc/extension/IFpcExtension;
    .registers 4

    .line 84
    sget-object v0, Lcom/fingerprints/extension/FpcExtService;->mFpcExtensionService:Lcom/fingerprints/fpc/extension/IFpcExtension;

    if-nez v0, :cond_3d

    .line 85
    iget-object v0, p0, Lcom/fingerprints/extension/FpcExtService;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "reconnecting to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/fingerprints/fpc/extension/IFpcExtension;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/fingerprints/fpc/extension/IFpcExtension;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/default"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/fingerprints/extension/FpcExtService;->getSystemService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/fingerprints/fpc/extension/IFpcExtension$Stub;->asInterface(Landroid/os/IBinder;)Lcom/fingerprints/fpc/extension/IFpcExtension;

    move-result-object v0

    sput-object v0, Lcom/fingerprints/extension/FpcExtService;->mFpcExtensionService:Lcom/fingerprints/fpc/extension/IFpcExtension;

    .line 89
    :cond_3d
    sget-object v0, Lcom/fingerprints/extension/FpcExtService;->mFpcExtensionService:Lcom/fingerprints/fpc/extension/IFpcExtension;

    if-nez v0, :cond_5d

    .line 90
    iget-object v0, p0, Lcom/fingerprints/extension/FpcExtService;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unable get service "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/fingerprints/fpc/extension/IFpcExtension;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->e(Ljava/lang/String;)V

    .line 91
    const/4 v0, 0x0

    return-object v0

    .line 95
    :cond_5d
    :try_start_5d
    invoke-interface {v0}, Lcom/fingerprints/fpc/extension/IFpcExtension;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, p0, v1}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 96
    sget-object v0, Lcom/fingerprints/extension/FpcExtService;->mFpcExtensionService:Lcom/fingerprints/fpc/extension/IFpcExtension;

    iget-object v1, p0, Lcom/fingerprints/extension/FpcExtService;->mFpcExtensionCallback:Lcom/fingerprints/fpc/extension/IFpcExtensionCallback;

    invoke-interface {v0, v1}, Lcom/fingerprints/fpc/extension/IFpcExtension;->setCallback(Lcom/fingerprints/fpc/extension/IFpcExtensionCallback;)I
    :try_end_6c
    .catch Landroid/os/RemoteException; {:try_start_5d .. :try_end_6c} :catch_6d

    .line 99
    goto :goto_75

    .line 97
    :catch_6d
    move-exception v0

    .line 98
    .local v0, "e":Landroid/os/RemoteException;
    iget-object v1, p0, Lcom/fingerprints/extension/FpcExtService;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v2, "Unable linkToDeath"

    invoke-virtual {v1, v2, v0}, Lcom/fingerprints/extension/util/Logger;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 101
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_75
    sget-object v0, Lcom/fingerprints/extension/FpcExtService;->mFpcExtensionService:Lcom/fingerprints/fpc/extension/IFpcExtension;

    return-object v0
.end method

.method public static getInstance()Lcom/fingerprints/extension/FpcExtService;
    .registers 1

    .line 30
    sget-object v0, Lcom/fingerprints/extension/FpcExtService;->instance:Lcom/fingerprints/extension/FpcExtService;

    if-nez v0, :cond_b

    .line 31
    new-instance v0, Lcom/fingerprints/extension/FpcExtService;

    invoke-direct {v0}, Lcom/fingerprints/extension/FpcExtService;-><init>()V

    sput-object v0, Lcom/fingerprints/extension/FpcExtService;->instance:Lcom/fingerprints/extension/FpcExtService;

    .line 34
    :cond_b
    sget-object v0, Lcom/fingerprints/extension/FpcExtService;->mFpcExtensionService:Lcom/fingerprints/fpc/extension/IFpcExtension;

    if-nez v0, :cond_11

    .line 35
    const/4 v0, 0x0

    return-object v0

    .line 38
    :cond_11
    sget-object v0, Lcom/fingerprints/extension/FpcExtService;->instance:Lcom/fingerprints/extension/FpcExtService;

    return-object v0
.end method

.method private getSystemService(Ljava/lang/String;)Landroid/os/IBinder;
    .registers 8
    .param p1, "name"    # Ljava/lang/String;

    .line 71
    const/4 v0, 0x0

    .line 73
    .local v0, "invoke":Ljava/lang/Object;
    :try_start_1
    const-string v1, "android.os.ServiceManager"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 74
    .local v1, "sm":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-string v2, "getService"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 75
    .local v2, "getService":Ljava/lang/reflect/Method;
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1e} :catch_20

    move-object v0, v3

    .line 78
    .end local v1    # "sm":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v2    # "getService":Ljava/lang/reflect/Method;
    goto :goto_24

    .line 76
    :catch_20
    move-exception v1

    .line 77
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 80
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_24
    move-object v1, v0

    check-cast v1, Landroid/os/IBinder;

    return-object v1
.end method


# virtual methods
.method public binderDied()V
    .registers 4

    .line 122
    const/4 v0, 0x0

    sput-object v0, Lcom/fingerprints/extension/FpcExtService;->mFpcExtensionService:Lcom/fingerprints/fpc/extension/IFpcExtension;

    .line 123
    iget-object v0, p0, Lcom/fingerprints/extension/FpcExtService;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "FpcExtension service died"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 124
    iget-object v0, p0, Lcom/fingerprints/extension/FpcExtService;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_14
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 125
    .local v1, "key":Ljava/lang/String;
    iget-object v2, p0, Lcom/fingerprints/extension/FpcExtService;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/fingerprints/extension/IFpcExtServiceCallback;

    .line 126
    .local v2, "callback":Lcom/fingerprints/extension/IFpcExtServiceCallback;
    if-eqz v2, :cond_2d

    .line 127
    invoke-interface {v2}, Lcom/fingerprints/extension/IFpcExtServiceCallback;->onServiceDied()V

    .line 129
    .end local v1    # "key":Ljava/lang/String;
    .end local v2    # "callback":Lcom/fingerprints/extension/IFpcExtServiceCallback;
    :cond_2d
    goto :goto_14

    .line 130
    :cond_2e
    return-void
.end method

.method public request(I[B)I
    .registers 7
    .param p1, "i"    # I
    .param p2, "params"    # [B

    .line 109
    const/4 v0, -0x1

    .line 111
    .local v0, "result":I
    :try_start_1
    sget-object v1, Lcom/fingerprints/extension/FpcExtService;->mFpcExtensionService:Lcom/fingerprints/fpc/extension/IFpcExtension;

    invoke-interface {v1, p1, p2}, Lcom/fingerprints/fpc/extension/IFpcExtension;->request(I[B)I

    move-result v1
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_7} :catch_9

    move v0, v1

    .line 115
    goto :goto_14

    .line 112
    :catch_9
    move-exception v1

    .line 113
    .local v1, "e":Landroid/os/RemoteException;
    iget-object v2, p0, Lcom/fingerprints/extension/FpcExtService;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v3, "failed request"

    invoke-virtual {v2, v3}, Lcom/fingerprints/extension/util/Logger;->e(Ljava/lang/String;)V

    .line 114
    invoke-virtual {v1}, Landroid/os/RemoteException;->printStackTrace()V

    .line 117
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_14
    return v0
.end method

.method public setCallback(Ljava/lang/String;Lcom/fingerprints/extension/IFpcExtServiceCallback;)V
    .registers 4
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "callback"    # Lcom/fingerprints/extension/IFpcExtServiceCallback;

    .line 105
    iget-object v0, p0, Lcom/fingerprints/extension/FpcExtService;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    return-void
.end method
