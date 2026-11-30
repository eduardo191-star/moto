.class Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/entrypoints/EsimOneProfileStateChangedListenerImpl$SimStateChangedReceiver;
.super Landroid/content/BroadcastReceiver;
.source "EsimOneProfileStateChangedListenerImpl.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/entrypoints/EsimOneProfileStateChangedListenerImpl;


# direct methods
.method private constructor <init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/entrypoints/EsimOneProfileStateChangedListenerImpl;)V
    .registers 2

    .line 56
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/entrypoints/EsimOneProfileStateChangedListenerImpl$SimStateChangedReceiver;->this$0:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/entrypoints/EsimOneProfileStateChangedListenerImpl;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/entrypoints/EsimOneProfileStateChangedListenerImpl;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/entrypoints/EsimOneProfileStateChangedListenerImpl$SimStateChangedReceiver-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/entrypoints/EsimOneProfileStateChangedListenerImpl$SimStateChangedReceiver;-><init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/entrypoints/EsimOneProfileStateChangedListenerImpl;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 59
    new-instance p1, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/usecases/OnChangeEsimOneProfileState;

    iget-object p2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/entrypoints/EsimOneProfileStateChangedListenerImpl$SimStateChangedReceiver;->this$0:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/entrypoints/EsimOneProfileStateChangedListenerImpl;

    invoke-static {p2}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/entrypoints/EsimOneProfileStateChangedListenerImpl;->-$$Nest$fgetmMotoDevicePolicyDataDAO(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/entrypoints/EsimOneProfileStateChangedListenerImpl;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    move-result-object p2

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/entrypoints/EsimOneProfileStateChangedListenerImpl$SimStateChangedReceiver;->this$0:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/entrypoints/EsimOneProfileStateChangedListenerImpl;

    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/entrypoints/EsimOneProfileStateChangedListenerImpl;->-$$Nest$fgetmEsimOneProfile(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/entrypoints/EsimOneProfileStateChangedListenerImpl;)Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/interfaces/EsimOneProfile;

    move-result-object p0

    invoke-direct {p1, p2, p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/usecases/OnChangeEsimOneProfileState;-><init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/interfaces/EsimOneProfile;)V

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/usecases/OnChangeEsimOneProfileState;->execute()V

    return-void
.end method
