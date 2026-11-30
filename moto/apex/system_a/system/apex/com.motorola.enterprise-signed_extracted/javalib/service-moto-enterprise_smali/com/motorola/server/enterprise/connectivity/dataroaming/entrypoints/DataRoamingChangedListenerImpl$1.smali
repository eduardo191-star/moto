.class Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl$1;
.super Landroid/database/ContentObserver;
.source "DataRoamingChangedListenerImpl.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;


# direct methods
.method constructor <init>(Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;Landroid/os/Handler;)V
    .registers 3

    .line 46
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl$1;->this$0:Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(ZLandroid/net/Uri;)V
    .registers 4

    .line 49
    new-instance p1, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnDataRoamingChanged;

    iget-object p2, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl$1;->this$0:Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;

    invoke-static {p2}, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;->-$$Nest$fgetmDataRoamingByApp(Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;)Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;

    move-result-object p2

    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl$1;->this$0:Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;

    invoke-static {v0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;->-$$Nest$fgetmDao(Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    move-result-object v0

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl$1;->this$0:Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;

    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;->-$$Nest$fgetmLogger(Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;)Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-result-object p0

    invoke-direct {p1, p2, v0, p0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnDataRoamingChanged;-><init>(Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnDataRoamingChanged;->execute()V

    return-void
.end method
