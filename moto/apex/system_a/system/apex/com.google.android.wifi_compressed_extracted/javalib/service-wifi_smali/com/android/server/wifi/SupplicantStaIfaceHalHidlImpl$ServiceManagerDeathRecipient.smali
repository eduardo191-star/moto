.class Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$ServiceManagerDeathRecipient;
.super Ljava/lang/Object;
.source "SupplicantStaIfaceHalHidlImpl.java"

# interfaces
.implements Landroid/os/IHwBinder$DeathRecipient;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;


# direct methods
.method public static synthetic $r8$lambda$j1kornWQFpjGYluj8ApbhfpWEH0(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$ServiceManagerDeathRecipient;J)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$ServiceManagerDeathRecipient;->lambda$serviceDied$0(J)V

    return-void
.end method

.method private constructor <init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;)V
    .registers 2

    .line 171
    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$ServiceManagerDeathRecipient;->this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$ServiceManagerDeathRecipient;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;)V

    return-void
.end method

.method private synthetic lambda$serviceDied$0(J)V
    .registers 7

    .line 175
    const-string v0, "IServiceManager died: cookie="

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$ServiceManagerDeathRecipient;->this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    invoke-static {v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->-$$Nest$fgetmLock(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 176
    :try_start_9
    const-string v2, "SupplicantStaIfaceHalHidlImpl"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 177
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$ServiceManagerDeathRecipient;->this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    invoke-static {p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->-$$Nest$fgetmDeathRecipientCookie(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;)J

    move-result-wide v2

    invoke-static {p1, v2, v3}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->-$$Nest$msupplicantServiceDiedHandler(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;J)V

    .line 178
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$ServiceManagerDeathRecipient;->this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->-$$Nest$fputmIServiceManager(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;)V

    .line 179
    monitor-exit v1

    return-void

    :catchall_2b
    move-exception p0

    monitor-exit v1
    :try_end_2d
    .catchall {:try_start_9 .. :try_end_2d} :catchall_2b

    throw p0
.end method


# virtual methods
.method public serviceDied(J)V
    .registers 5

    .line 174
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$ServiceManagerDeathRecipient;->this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->-$$Nest$fgetmEventHandler(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$ServiceManagerDeathRecipient$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$ServiceManagerDeathRecipient$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$ServiceManagerDeathRecipient;J)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
