.class final Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler;
.super Ljava/lang/Object;
.source "WifiScanningServiceImpl.java"


# instance fields
.field mCurrentSchedule:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler$SwPnoScheduleInfo;

.field mIteration:I

.field mScheduleIterator:Ljava/util/Iterator;

.field private mSwPnoScheduleInfos:Ljava/util/List;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState;)V
    .registers 2

    .line 2824
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2855
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler;->mSwPnoScheduleInfos:Ljava/util/List;

    const/4 p1, 0x0

    .line 2858
    iput p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler;->mIteration:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState;)V

    return-void
.end method


# virtual methods
.method addSchedule(IZIZ)V
    .registers 12

    .line 2869
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler;->mSwPnoScheduleInfos:Ljava/util/List;

    new-instance v1, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler$SwPnoScheduleInfo;

    move-object v2, p0

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler$SwPnoScheduleInfo;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler;IZIZ)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method getInterval()I
    .registers 2

    .line 2896
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler;->mCurrentSchedule:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler$SwPnoScheduleInfo;

    invoke-static {v0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler$SwPnoScheduleInfo;->-$$Nest$fgetmBackoff(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler$SwPnoScheduleInfo;)Z

    move-result v0

    if-eqz v0, :cond_b

    iget v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler;->mIteration:I

    goto :goto_c

    :cond_b
    const/4 v0, 0x1

    .line 2897
    :goto_c
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler;->mCurrentSchedule:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler$SwPnoScheduleInfo;

    invoke-static {p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler$SwPnoScheduleInfo;->-$$Nest$fgetmTimerBaseMs(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler$SwPnoScheduleInfo;)I

    move-result p0

    mul-int/2addr p0, v0

    return p0
.end method

.method isExact()Z
    .registers 1

    .line 2901
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler;->mCurrentSchedule:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler$SwPnoScheduleInfo;

    invoke-static {p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler$SwPnoScheduleInfo;->-$$Nest$fgetmExact(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler$SwPnoScheduleInfo;)Z

    move-result p0

    return p0
.end method

.method next()Z
    .registers 4

    .line 2884
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler;->mCurrentSchedule:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler$SwPnoScheduleInfo;

    invoke-static {v0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler$SwPnoScheduleInfo;->-$$Nest$fgetmMaxIterations(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler$SwPnoScheduleInfo;)I

    move-result v0

    iget v1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler;->mIteration:I

    const/4 v2, 0x1

    if-le v0, v1, :cond_f

    add-int/2addr v1, v2

    .line 2885
    iput v1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler;->mIteration:I

    return v2

    .line 2887
    :cond_f
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler;->mScheduleIterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_24

    .line 2888
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler;->mScheduleIterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler$SwPnoScheduleInfo;

    iput-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler;->mCurrentSchedule:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler$SwPnoScheduleInfo;

    .line 2889
    iput v2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler;->mIteration:I

    return v2

    :cond_24
    const/4 p0, 0x0

    return p0
.end method

.method start()Z
    .registers 2

    .line 2874
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler;->mSwPnoScheduleInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 2875
    const-string p0, "WifiScanningService"

    const-string v0, "No SwPno Schedule Found"

    invoke-static {p0, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 2878
    :cond_11
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler;->mSwPnoScheduleInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler;->mScheduleIterator:Ljava/util/Iterator;

    .line 2879
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler$SwPnoScheduleInfo;

    iput-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler;->mCurrentSchedule:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState$SwPnoScheduler$SwPnoScheduleInfo;

    const/4 p0, 0x1

    return p0
.end method
