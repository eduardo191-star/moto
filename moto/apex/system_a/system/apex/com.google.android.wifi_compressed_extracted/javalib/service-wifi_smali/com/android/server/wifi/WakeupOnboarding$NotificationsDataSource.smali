.class Lcom/android/server/wifi/WakeupOnboarding$NotificationsDataSource;
.super Ljava/lang/Object;
.source "WakeupOnboarding.java"

# interfaces
.implements Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WakeupOnboarding;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WakeupOnboarding;)V
    .registers 2

    .line 214
    iput-object p1, p0, Lcom/android/server/wifi/WakeupOnboarding$NotificationsDataSource;->this$0:Lcom/android/server/wifi/WakeupOnboarding;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WakeupOnboarding;Lcom/android/server/wifi/WakeupOnboarding-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WakeupOnboarding$NotificationsDataSource;-><init>(Lcom/android/server/wifi/WakeupOnboarding;)V

    return-void
.end method


# virtual methods
.method public getData()Ljava/lang/Integer;
    .registers 1

    .line 218
    iget-object p0, p0, Lcom/android/server/wifi/WakeupOnboarding$NotificationsDataSource;->this$0:Lcom/android/server/wifi/WakeupOnboarding;

    invoke-static {p0}, Lcom/android/server/wifi/WakeupOnboarding;->-$$Nest$fgetmTotalNotificationsShown(Lcom/android/server/wifi/WakeupOnboarding;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getData()Ljava/lang/Object;
    .registers 1

    .line 214
    invoke-virtual {p0}, Lcom/android/server/wifi/WakeupOnboarding$NotificationsDataSource;->getData()Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public setData(Ljava/lang/Integer;)V
    .registers 2

    .line 223
    iget-object p0, p0, Lcom/android/server/wifi/WakeupOnboarding$NotificationsDataSource;->this$0:Lcom/android/server/wifi/WakeupOnboarding;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p0, p1}, Lcom/android/server/wifi/WakeupOnboarding;->-$$Nest$fputmTotalNotificationsShown(Lcom/android/server/wifi/WakeupOnboarding;I)V

    return-void
.end method

.method public bridge synthetic setData(Ljava/lang/Object;)V
    .registers 2

    .line 214
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WakeupOnboarding$NotificationsDataSource;->setData(Ljava/lang/Integer;)V

    return-void
.end method
