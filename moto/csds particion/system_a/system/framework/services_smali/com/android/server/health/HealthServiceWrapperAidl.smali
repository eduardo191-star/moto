.class Lcom/android/server/health/HealthServiceWrapperAidl;
.super Lcom/android/server/health/HealthServiceWrapper;
.source "HealthServiceWrapperAidl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/health/HealthServiceWrapperAidl$ServiceCallback;,
        Lcom/android/server/health/HealthServiceWrapperAidl$ServiceManagerStub;
    }
.end annotation


# static fields
.field static final SERVICE_NAME:Ljava/lang/String;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "HealthServiceWrapperAidl"


# instance fields
.field private final mHandlerThread:Landroid/os/HandlerThread;

.field private final mLastService:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Landroid/hardware/health/IHealth;",
            ">;"
        }
    .end annotation
.end field

.field private final mRegCallback:Lcom/android/server/health/HealthRegCallbackAidl;

.field private final mServiceCallback:Landroid/os/IServiceCallback;


# direct methods
.method public static synthetic $r8$lambda$-oplhFZ3XbYCRctwu9K5sMMyz8U(Lcom/android/server/health/HealthServiceWrapperAidl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/health/HealthServiceWrapperAidl;->lambda$scheduleUpdate$0()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmLastService(Lcom/android/server/health/HealthServiceWrapperAidl;)Ljava/util/concurrent/atomic/AtomicReference;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/health/HealthServiceWrapperAidl;->mLastService:Ljava/util/concurrent/atomic/AtomicReference;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRegCallback(Lcom/android/server/health/HealthServiceWrapperAidl;)Lcom/android/server/health/HealthRegCallbackAidl;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/health/HealthServiceWrapperAidl;->mRegCallback:Lcom/android/server/health/HealthRegCallbackAidl;

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 51
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Landroid/hardware/health/IHealth;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/default"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/health/HealthServiceWrapperAidl;->SERVICE_NAME:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lcom/android/server/health/HealthRegCallbackAidl;Lcom/android/server/health/HealthServiceWrapperAidl$ServiceManagerStub;)V
    .registers 6
    .param p1, "regCallback"    # Lcom/android/server/health/HealthRegCallbackAidl;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "serviceManager"    # Lcom/android/server/health/HealthServiceWrapperAidl$ServiceManagerStub;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;,
            Ljava/util/NoSuchElementException;
        }
    .end annotation

    .line 71
    invoke-direct {p0}, Lcom/android/server/health/HealthServiceWrapper;-><init>()V

    .line 52
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "HealthServiceBinder"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/server/health/HealthServiceWrapperAidl;->mHandlerThread:Landroid/os/HandlerThread;

    .line 53
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object v0, p0, Lcom/android/server/health/HealthServiceWrapperAidl;->mLastService:Ljava/util/concurrent/atomic/AtomicReference;

    .line 54
    new-instance v0, Lcom/android/server/health/HealthServiceWrapperAidl$ServiceCallback;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/health/HealthServiceWrapperAidl$ServiceCallback;-><init>(Lcom/android/server/health/HealthServiceWrapperAidl;Lcom/android/server/health/HealthServiceWrapperAidl$ServiceCallback-IA;)V

    iput-object v0, p0, Lcom/android/server/health/HealthServiceWrapperAidl;->mServiceCallback:Landroid/os/IServiceCallback;

    .line 73
    const-string v0, "HealthInitGetServiceAidl"

    invoke-static {v0}, Lcom/android/server/health/HealthServiceWrapperAidl;->traceBegin(Ljava/lang/String;)V

    .line 76
    :try_start_20
    sget-object v0, Lcom/android/server/health/HealthServiceWrapperAidl;->SERVICE_NAME:Ljava/lang/String;

    invoke-interface {p2, v0}, Lcom/android/server/health/HealthServiceWrapperAidl$ServiceManagerStub;->waitForDeclaredService(Ljava/lang/String;)Landroid/hardware/health/IHealth;

    move-result-object v0
    :try_end_26
    .catchall {:try_start_20 .. :try_end_26} :catchall_67

    .line 78
    .local v0, "newService":Landroid/hardware/health/IHealth;
    invoke-static {}, Lcom/android/server/health/HealthServiceWrapperAidl;->traceEnd()V

    .line 79
    nop

    .line 80
    if-eqz v0, :cond_5f

    .line 84
    iget-object v2, p0, Lcom/android/server/health/HealthServiceWrapperAidl;->mLastService:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 85
    iput-object p1, p0, Lcom/android/server/health/HealthServiceWrapperAidl;->mRegCallback:Lcom/android/server/health/HealthRegCallbackAidl;

    .line 86
    iget-object v2, p0, Lcom/android/server/health/HealthServiceWrapperAidl;->mRegCallback:Lcom/android/server/health/HealthRegCallbackAidl;

    if-eqz v2, :cond_3c

    .line 87
    iget-object v2, p0, Lcom/android/server/health/HealthServiceWrapperAidl;->mRegCallback:Lcom/android/server/health/HealthRegCallbackAidl;

    invoke-virtual {v2, v1, v0}, Lcom/android/server/health/HealthRegCallbackAidl;->onRegistration(Landroid/hardware/health/IHealth;Landroid/hardware/health/IHealth;)V

    .line 90
    :cond_3c
    const-string v1, "HealthInitRegisterNotificationAidl"

    invoke-static {v1}, Lcom/android/server/health/HealthServiceWrapperAidl;->traceBegin(Ljava/lang/String;)V

    .line 91
    iget-object v1, p0, Lcom/android/server/health/HealthServiceWrapperAidl;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->start()V

    .line 93
    :try_start_46
    sget-object v1, Lcom/android/server/health/HealthServiceWrapperAidl;->SERVICE_NAME:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/server/health/HealthServiceWrapperAidl;->mServiceCallback:Landroid/os/IServiceCallback;

    invoke-interface {p2, v1, v2}, Lcom/android/server/health/HealthServiceWrapperAidl$ServiceManagerStub;->registerForNotifications(Ljava/lang/String;Landroid/os/IServiceCallback;)V
    :try_end_4d
    .catchall {:try_start_46 .. :try_end_4d} :catchall_5a

    .line 95
    invoke-static {}, Lcom/android/server/health/HealthServiceWrapperAidl;->traceEnd()V

    .line 96
    nop

    .line 97
    const-string v1, "HealthServiceWrapperAidl"

    const-string/jumbo v2, "health: HealthServiceWrapper listening to AIDL HAL"

    invoke-static {v1, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    return-void

    .line 95
    :catchall_5a
    move-exception v1

    invoke-static {}, Lcom/android/server/health/HealthServiceWrapperAidl;->traceEnd()V

    .line 96
    throw v1

    .line 81
    :cond_5f
    new-instance v1, Ljava/util/NoSuchElementException;

    const-string v2, "IHealth service instance isn\'t available. Perhaps no permission?"

    invoke-direct {v1, v2}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 78
    .end local v0    # "newService":Landroid/hardware/health/IHealth;
    :catchall_67
    move-exception v0

    invoke-static {}, Lcom/android/server/health/HealthServiceWrapperAidl;->traceEnd()V

    .line 79
    throw v0
.end method

.method private getPropertyInternal(ILandroid/os/BatteryProperty;)I
    .registers 7
    .param p1, "id"    # I
    .param p2, "prop"    # Landroid/os/BatteryProperty;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 117
    iget-object v0, p0, Lcom/android/server/health/HealthServiceWrapperAidl;->mLastService:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/health/IHealth;

    .line 118
    .local v0, "service":Landroid/hardware/health/IHealth;
    if-eqz v0, :cond_9c

    .line 121
    packed-switch p1, :pswitch_data_a6

    goto/16 :goto_93

    .line 162
    :pswitch_f
    :try_start_f
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/os/Flags;->batteryPartStatusApi()Z

    move-result v1

    if-eqz v1, :cond_93

    .line 163
    invoke-interface {v0}, Landroid/hardware/health/IHealth;->getBatteryHealthData()Landroid/hardware/health/BatteryHealthData;

    move-result-object v1

    .line 164
    .local v1, "healthData":Landroid/hardware/health/BatteryHealthData;
    iget v2, v1, Landroid/hardware/health/BatteryHealthData;->batteryPartStatus:I

    int-to-long v2, v2

    invoke-virtual {p2, v2, v3}, Landroid/os/BatteryProperty;->setLong(J)V

    goto/16 :goto_93

    .line 171
    .end local v1    # "healthData":Landroid/hardware/health/BatteryHealthData;
    :catch_21
    move-exception v1

    goto/16 :goto_96

    .line 168
    :catch_24
    move-exception v1

    goto/16 :goto_99

    .line 156
    :pswitch_27
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/os/Flags;->batteryPartStatusApi()Z

    move-result v1

    if-eqz v1, :cond_93

    .line 157
    invoke-interface {v0}, Landroid/hardware/health/IHealth;->getBatteryHealthData()Landroid/hardware/health/BatteryHealthData;

    move-result-object v1

    .line 158
    .restart local v1    # "healthData":Landroid/hardware/health/BatteryHealthData;
    iget-object v2, v1, Landroid/hardware/health/BatteryHealthData;->batterySerialNumber:Ljava/lang/String;

    invoke-virtual {p2, v2}, Landroid/os/BatteryProperty;->setString(Ljava/lang/String;)V

    goto :goto_93

    .line 152
    .end local v1    # "healthData":Landroid/hardware/health/BatteryHealthData;
    :pswitch_37
    invoke-interface {v0}, Landroid/hardware/health/IHealth;->getBatteryHealthData()Landroid/hardware/health/BatteryHealthData;

    move-result-object v1

    .line 153
    .restart local v1    # "healthData":Landroid/hardware/health/BatteryHealthData;
    iget-wide v2, v1, Landroid/hardware/health/BatteryHealthData;->batteryStateOfHealth:J

    invoke-virtual {p2, v2, v3}, Landroid/os/BatteryProperty;->setLong(J)V

    .line 154
    goto :goto_93

    .line 149
    .end local v1    # "healthData":Landroid/hardware/health/BatteryHealthData;
    :pswitch_41
    invoke-interface {v0}, Landroid/hardware/health/IHealth;->getChargingPolicy()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {p2, v1, v2}, Landroid/os/BatteryProperty;->setLong(J)V

    .line 150
    goto :goto_93

    .line 145
    :pswitch_4a
    invoke-interface {v0}, Landroid/hardware/health/IHealth;->getBatteryHealthData()Landroid/hardware/health/BatteryHealthData;

    move-result-object v1

    .line 146
    .restart local v1    # "healthData":Landroid/hardware/health/BatteryHealthData;
    iget-wide v2, v1, Landroid/hardware/health/BatteryHealthData;->batteryFirstUsageSeconds:J

    invoke-virtual {p2, v2, v3}, Landroid/os/BatteryProperty;->setLong(J)V

    .line 147
    goto :goto_93

    .line 141
    .end local v1    # "healthData":Landroid/hardware/health/BatteryHealthData;
    :pswitch_54
    invoke-interface {v0}, Landroid/hardware/health/IHealth;->getBatteryHealthData()Landroid/hardware/health/BatteryHealthData;

    move-result-object v1

    .line 142
    .restart local v1    # "healthData":Landroid/hardware/health/BatteryHealthData;
    iget-wide v2, v1, Landroid/hardware/health/BatteryHealthData;->batteryManufacturingDateSeconds:J

    invoke-virtual {p2, v2, v3}, Landroid/os/BatteryProperty;->setLong(J)V

    .line 143
    goto :goto_93

    .line 135
    .end local v1    # "healthData":Landroid/hardware/health/BatteryHealthData;
    :pswitch_5e
    invoke-interface {v0}, Landroid/hardware/health/IHealth;->getChargeStatus()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {p2, v1, v2}, Landroid/os/BatteryProperty;->setLong(J)V

    .line 136
    goto :goto_93

    .line 138
    :pswitch_67
    invoke-interface {v0}, Landroid/hardware/health/IHealth;->getEnergyCounterNwh()J

    move-result-wide v1

    invoke-virtual {p2, v1, v2}, Landroid/os/BatteryProperty;->setLong(J)V

    .line 139
    goto :goto_93

    .line 132
    :pswitch_6f
    invoke-interface {v0}, Landroid/hardware/health/IHealth;->getCapacity()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {p2, v1, v2}, Landroid/os/BatteryProperty;->setLong(J)V

    .line 133
    goto :goto_93

    .line 129
    :pswitch_78
    invoke-interface {v0}, Landroid/hardware/health/IHealth;->getCurrentAverageMicroamps()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {p2, v1, v2}, Landroid/os/BatteryProperty;->setLong(J)V

    .line 130
    goto :goto_93

    .line 126
    :pswitch_81
    invoke-interface {v0}, Landroid/hardware/health/IHealth;->getCurrentNowMicroamps()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {p2, v1, v2}, Landroid/os/BatteryProperty;->setLong(J)V

    .line 127
    goto :goto_93

    .line 123
    :pswitch_8a
    invoke-interface {v0}, Landroid/hardware/health/IHealth;->getChargeCounterUah()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {p2, v1, v2}, Landroid/os/BatteryProperty;->setLong(J)V
    :try_end_92
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_f .. :try_end_92} :catch_24
    .catch Landroid/os/ServiceSpecificException; {:try_start_f .. :try_end_92} :catch_21

    .line 124
    nop

    .line 174
    :cond_93
    :goto_93
    nop

    .line 179
    const/4 v1, 0x0

    return v1

    .line 171
    :goto_96
    nop

    .line 173
    .local v1, "e":Landroid/os/ServiceSpecificException;
    const/4 v2, -0x2

    return v2

    .line 168
    .end local v1    # "e":Landroid/os/ServiceSpecificException;
    :goto_99
    nop

    .line 170
    .local v1, "e":Ljava/lang/UnsupportedOperationException;
    const/4 v2, -0x1

    return v2

    .line 118
    .end local v1    # "e":Ljava/lang/UnsupportedOperationException;
    :cond_9c
    new-instance v1, Landroid/os/RemoteException;

    const-string/jumbo v2, "no health service"

    invoke-direct {v1, v2}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw v1

    nop

    :pswitch_data_a6
    .packed-switch 0x1
        :pswitch_8a
        :pswitch_81
        :pswitch_78
        :pswitch_6f
        :pswitch_67
        :pswitch_5e
        :pswitch_54
        :pswitch_4a
        :pswitch_41
        :pswitch_37
        :pswitch_27
        :pswitch_f
    .end packed-switch
.end method

.method private synthetic lambda$scheduleUpdate$0()V
    .registers 4

    .line 188
    const-string v0, "HealthServiceWrapperAidl"

    const-string v1, "HealthScheduleUpdate"

    invoke-static {v1}, Lcom/android/server/health/HealthServiceWrapperAidl;->traceBegin(Ljava/lang/String;)V

    .line 190
    :try_start_7
    iget-object v1, p0, Lcom/android/server/health/HealthServiceWrapperAidl;->mLastService:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/health/IHealth;

    .line 191
    .local v1, "service":Landroid/hardware/health/IHealth;
    if-nez v1, :cond_1f

    .line 192
    const-string/jumbo v2, "no health service"

    invoke-static {v0, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_17
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_17} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_7 .. :try_end_17} :catch_1d
    .catchall {:try_start_7 .. :try_end_17} :catchall_1b

    .line 199
    invoke-static {}, Lcom/android/server/health/HealthServiceWrapperAidl;->traceEnd()V

    .line 193
    return-void

    .line 199
    .end local v1    # "service":Landroid/hardware/health/IHealth;
    :catchall_1b
    move-exception v0

    goto :goto_30

    .line 196
    :catch_1d
    move-exception v1

    goto :goto_27

    .line 195
    .restart local v1    # "service":Landroid/hardware/health/IHealth;
    :cond_1f
    :try_start_1f
    invoke-interface {v1}, Landroid/hardware/health/IHealth;->update()V
    :try_end_22
    .catch Landroid/os/RemoteException; {:try_start_1f .. :try_end_22} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_1f .. :try_end_22} :catch_1d
    .catchall {:try_start_1f .. :try_end_22} :catchall_1b

    .line 199
    .end local v1    # "service":Landroid/hardware/health/IHealth;
    nop

    :goto_23
    invoke-static {}, Lcom/android/server/health/HealthServiceWrapperAidl;->traceEnd()V

    .line 200
    goto :goto_2f

    .line 196
    :goto_27
    nop

    .line 197
    .local v1, "ex":Ljava/lang/Exception;
    :try_start_28
    const-string v2, "Cannot call update on health AIDL HAL"

    invoke-static {v0, v2, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2d
    .catchall {:try_start_28 .. :try_end_2d} :catchall_1b

    .line 199
    nop

    .end local v1    # "ex":Ljava/lang/Exception;
    goto :goto_23

    .line 201
    :goto_2f
    return-void

    .line 199
    :goto_30
    invoke-static {}, Lcom/android/server/health/HealthServiceWrapperAidl;->traceEnd()V

    .line 200
    throw v0
.end method

.method private static traceBegin(Ljava/lang/String;)V
    .registers 3
    .param p0, "name"    # Ljava/lang/String;

    .line 226
    const-wide/32 v0, 0x80000

    invoke-static {v0, v1, p0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 227
    return-void
.end method

.method private static traceEnd()V
    .registers 2

    .line 230
    const-wide/32 v0, 0x80000

    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    .line 231
    return-void
.end method


# virtual methods
.method public getHandlerThread()Landroid/os/HandlerThread;
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 103
    iget-object v0, p0, Lcom/android/server/health/HealthServiceWrapperAidl;->mHandlerThread:Landroid/os/HandlerThread;

    return-object v0
.end method

.method public getHealthInfo()Landroid/hardware/health/HealthInfo;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 206
    iget-object v0, p0, Lcom/android/server/health/HealthServiceWrapperAidl;->mLastService:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/health/IHealth;

    .line 207
    .local v0, "service":Landroid/hardware/health/IHealth;
    const/4 v1, 0x0

    if-nez v0, :cond_c

    return-object v1

    .line 209
    :cond_c
    :try_start_c
    invoke-interface {v0}, Landroid/hardware/health/IHealth;->getHealthInfo()Landroid/hardware/health/HealthInfo;

    move-result-object v1
    :try_end_10
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_c .. :try_end_10} :catch_11
    .catch Landroid/os/ServiceSpecificException; {:try_start_c .. :try_end_10} :catch_11

    return-object v1

    .line 210
    :catch_11
    move-exception v2

    .line 211
    .local v2, "ex":Ljava/lang/RuntimeException;
    return-object v1
.end method

.method public getProperty(ILandroid/os/BatteryProperty;)I
    .registers 4
    .param p1, "id"    # I
    .param p2, "prop"    # Landroid/os/BatteryProperty;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 108
    const-string v0, "HealthGetPropertyAidl"

    invoke-static {v0}, Lcom/android/server/health/HealthServiceWrapperAidl;->traceBegin(Ljava/lang/String;)V

    .line 110
    :try_start_5
    invoke-direct {p0, p1, p2}, Lcom/android/server/health/HealthServiceWrapperAidl;->getPropertyInternal(ILandroid/os/BatteryProperty;)I

    move-result v0
    :try_end_9
    .catchall {:try_start_5 .. :try_end_9} :catchall_d

    .line 112
    invoke-static {}, Lcom/android/server/health/HealthServiceWrapperAidl;->traceEnd()V

    .line 110
    return v0

    .line 112
    :catchall_d
    move-exception v0

    invoke-static {}, Lcom/android/server/health/HealthServiceWrapperAidl;->traceEnd()V

    .line 113
    throw v0
.end method

.method public scheduleUpdate()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 184
    invoke-virtual {p0}, Lcom/android/server/health/HealthServiceWrapperAidl;->getHandlerThread()Landroid/os/HandlerThread;

    move-result-object v0

    .line 185
    invoke-virtual {v0}, Landroid/os/HandlerThread;->getThreadHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/health/HealthServiceWrapperAidl$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/health/HealthServiceWrapperAidl$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/health/HealthServiceWrapperAidl;)V

    .line 186
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 202
    return-void
.end method

.method public setChargingPolicy(I)V
    .registers 4
    .param p1, "policy"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 216
    iget-object v0, p0, Lcom/android/server/health/HealthServiceWrapperAidl;->mLastService:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/health/IHealth;

    .line 217
    .local v0, "service":Landroid/hardware/health/IHealth;
    if-nez v0, :cond_b

    return-void

    .line 219
    :cond_b
    :try_start_b
    invoke-interface {v0, p1}, Landroid/hardware/health/IHealth;->setChargingPolicy(I)V
    :try_end_e
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_b .. :try_end_e} :catch_10
    .catch Landroid/os/ServiceSpecificException; {:try_start_b .. :try_end_e} :catch_10

    .line 222
    nop

    .line 223
    return-void

    .line 220
    :catch_10
    move-exception v1

    .line 221
    .local v1, "ex":Ljava/lang/RuntimeException;
    return-void
.end method
