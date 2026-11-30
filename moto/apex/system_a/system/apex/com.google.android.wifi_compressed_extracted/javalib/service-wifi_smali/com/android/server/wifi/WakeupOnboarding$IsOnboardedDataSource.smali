.class Lcom/android/server/wifi/WakeupOnboarding$IsOnboardedDataSource;
.super Ljava/lang/Object;
.source "WakeupOnboarding.java"

# interfaces
.implements Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WakeupOnboarding;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WakeupOnboarding;)V
    .registers 2

    .line 201
    iput-object p1, p0, Lcom/android/server/wifi/WakeupOnboarding$IsOnboardedDataSource;->this$0:Lcom/android/server/wifi/WakeupOnboarding;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WakeupOnboarding;Lcom/android/server/wifi/WakeupOnboarding-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WakeupOnboarding$IsOnboardedDataSource;-><init>(Lcom/android/server/wifi/WakeupOnboarding;)V

    return-void
.end method


# virtual methods
.method public getData()Ljava/lang/Boolean;
    .registers 1

    .line 205
    iget-object p0, p0, Lcom/android/server/wifi/WakeupOnboarding$IsOnboardedDataSource;->this$0:Lcom/android/server/wifi/WakeupOnboarding;

    invoke-static {p0}, Lcom/android/server/wifi/WakeupOnboarding;->-$$Nest$fgetmIsOnboarded(Lcom/android/server/wifi/WakeupOnboarding;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getData()Ljava/lang/Object;
    .registers 1

    .line 201
    invoke-virtual {p0}, Lcom/android/server/wifi/WakeupOnboarding$IsOnboardedDataSource;->getData()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public setData(Ljava/lang/Boolean;)V
    .registers 2

    .line 210
    iget-object p0, p0, Lcom/android/server/wifi/WakeupOnboarding$IsOnboardedDataSource;->this$0:Lcom/android/server/wifi/WakeupOnboarding;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-static {p0, p1}, Lcom/android/server/wifi/WakeupOnboarding;->-$$Nest$fputmIsOnboarded(Lcom/android/server/wifi/WakeupOnboarding;Z)V

    return-void
.end method

.method public bridge synthetic setData(Ljava/lang/Object;)V
    .registers 2

    .line 201
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WakeupOnboarding$IsOnboardedDataSource;->setData(Ljava/lang/Boolean;)V

    return-void
.end method
