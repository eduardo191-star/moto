.class Lcom/android/server/wifi/ActiveModeWarden$5;
.super Landroid/database/ContentObserver;
.source "ActiveModeWarden.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/ActiveModeWarden;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ActiveModeWarden;Landroid/os/Handler;)V
    .registers 3

    .line 814
    iput-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$5;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 2

    .line 817
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$5;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {p0}, Lcom/android/server/wifi/ActiveModeWarden;->handleSatelliteModeChange()V

    return-void
.end method
