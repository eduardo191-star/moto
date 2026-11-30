.class Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl$1;
.super Landroid/database/ContentObserver;
.source "EnhancedDataRoamingChangedListenerImpl.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;


# direct methods
.method constructor <init>(Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;Landroid/os/Handler;)V
    .registers 3

    .line 46
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl$1;->this$0:Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(ZLandroid/net/Uri;)V
    .registers 4

    .line 49
    new-instance p1, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnEnhancedDataRoamingChanged;

    iget-object p2, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl$1;->this$0:Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;

    invoke-static {p2}, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;->-$$Nest$fgetmDataRoamingByApp(Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;)Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;

    move-result-object p2

    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl$1;->this$0:Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;

    invoke-static {v0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;->-$$Nest$fgetmDao(Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    move-result-object v0

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl$1;->this$0:Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;

    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;->-$$Nest$fgetmLogger(Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;)Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-result-object p0

    invoke-direct {p1, p2, v0, p0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnEnhancedDataRoamingChanged;-><init>(Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnEnhancedDataRoamingChanged;->execute()V

    return-void
.end method
