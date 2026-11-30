.class Lcom/android/server/wifi/WakeupController$IsActiveDataSource;
.super Ljava/lang/Object;
.source "WakeupController.java"

# interfaces
.implements Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WakeupController;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WakeupController;)V
    .registers 2

    .line 589
    iput-object p1, p0, Lcom/android/server/wifi/WakeupController$IsActiveDataSource;->this$0:Lcom/android/server/wifi/WakeupController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WakeupController;Lcom/android/server/wifi/WakeupController-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WakeupController$IsActiveDataSource;-><init>(Lcom/android/server/wifi/WakeupController;)V

    return-void
.end method


# virtual methods
.method public getData()Ljava/lang/Boolean;
    .registers 1

    .line 593
    iget-object p0, p0, Lcom/android/server/wifi/WakeupController$IsActiveDataSource;->this$0:Lcom/android/server/wifi/WakeupController;

    invoke-static {p0}, Lcom/android/server/wifi/WakeupController;->-$$Nest$fgetmIsActive(Lcom/android/server/wifi/WakeupController;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getData()Ljava/lang/Object;
    .registers 1

    .line 589
    invoke-virtual {p0}, Lcom/android/server/wifi/WakeupController$IsActiveDataSource;->getData()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public setData(Ljava/lang/Boolean;)V
    .registers 2

    .line 598
    iget-object p0, p0, Lcom/android/server/wifi/WakeupController$IsActiveDataSource;->this$0:Lcom/android/server/wifi/WakeupController;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-static {p0, p1}, Lcom/android/server/wifi/WakeupController;->-$$Nest$fputmIsActive(Lcom/android/server/wifi/WakeupController;Z)V

    return-void
.end method

.method public bridge synthetic setData(Ljava/lang/Object;)V
    .registers 2

    .line 589
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WakeupController$IsActiveDataSource;->setData(Ljava/lang/Boolean;)V

    return-void
.end method
