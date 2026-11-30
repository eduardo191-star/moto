.class public Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataOnChangeSimState;
.super Ljava/lang/Object;
.source "SetMobileDataOnChangeSimState.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "SetMobileDataOnChangeSimState"


# instance fields
.field private final mNetworkControl:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;)V
    .registers 2

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataOnChangeSimState;->mNetworkControl:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;

    return-void
.end method

.method private convertStateToBoolean(I)Z
    .registers 2

    .line 0
    const/4 p0, 0x1

    if-ne p1, p0, :cond_4

    goto :goto_5

    :cond_4
    const/4 p0, 0x0

    :goto_5
    return p0
.end method


# virtual methods
.method public execute(I)V
    .registers 3

    .line 24
    :try_start_0
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataOnChangeSimState;->mNetworkControl:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataOnChangeSimState;->convertStateToBoolean(I)Z

    move-result p0

    invoke-interface {v0, p0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;->setMobileDataState(Z)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_a

    return-void

    :catch_a
    move-exception p0

    .line 26
    sget-object p1, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataOnChangeSimState;->TAG:Ljava/lang/String;

    const-string v0, "Network Control:SetMobileDataOnChangeSimState - Error reaply policy."

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method
