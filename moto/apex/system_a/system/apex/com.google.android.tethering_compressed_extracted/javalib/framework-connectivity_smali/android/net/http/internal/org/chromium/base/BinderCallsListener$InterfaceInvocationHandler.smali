.class Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;
.super Ljava/lang/Object;
.source "BinderCallsListener.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/base/BinderCallsListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "InterfaceInvocationHandler"
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z


# instance fields
.field private blacklist mCurrentInterfaceDescriptor:Ljava/lang/String;

.field private blacklist mCurrentTransactionId:I

.field private blacklist mCurrentTransactionStartTimeMillis:J

.field private blacklist mObserver:Ljava/util/function/BiConsumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/BiConsumer<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mTotalTimeSpentInBinderCallsMillis:J


# direct methods
.method static bridge synthetic blacklist -$$Nest$fputmObserver(Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;Ljava/util/function/BiConsumer;)V
    .registers 2

    iput-object p1, p0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;->mObserver:Ljava/util/function/BiConsumer;

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 274
    const-class v0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 2

    .line 274
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 275
    const-string v0, "EMPTY_INTERFACE"

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;->mCurrentInterfaceDescriptor:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/net/http/internal/org/chromium/base/BinderCallsListener-IA;)V
    .registers 2

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;-><init>()V

    return-void
.end method

.method private blacklist getInterfaceDescriptor(Landroid/os/IBinder;)Ljava/lang/String;
    .registers 5
    .param p1, "binder"    # Landroid/os/IBinder;

    .line 289
    :try_start_0
    invoke-interface {p1}, Landroid/os/IBinder;->getInterfaceDescriptor()Ljava/lang/String;

    move-result-object v0

    .line 290
    .local v0, "interfaceDescriptor":Ljava/lang/String;
    if-nez v0, :cond_9

    .line 291
    const-string v1, "NULL_INTERFACE"

    goto :goto_13

    .line 292
    :cond_9
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_12

    const-string v1, "EMPTY_INTERFACE"
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_11} :catch_14

    goto :goto_13

    :cond_12
    move-object v1, v0

    .line 290
    :goto_13
    return-object v1

    .line 293
    .end local v0    # "interfaceDescriptor":Ljava/lang/String;
    :catch_14
    move-exception v0

    .line 294
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "BinderCallsListener"

    const-string v2, "Unable to read interface descriptor."

    invoke-static {v1, v2}, Landroid/net/http/internal/org/chromium/base/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 296
    .end local v0    # "e":Landroid/os/RemoteException;
    const-string v0, "UNKNOWN_INTERFACE"

    return-object v0
.end method

.method private static blacklist isAndroidBinderInterface(Ljava/lang/String;)Z
    .registers 2
    .param p0, "interfaceDescriptor"    # Ljava/lang/String;

    .line 282
    const-string v0, "com.android."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 283
    const-string v0, "com.android.vending"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_19

    :cond_10
    nop

    .line 284
    const-string v0, "android."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1b

    :cond_19
    const/4 v0, 0x1

    goto :goto_1c

    :cond_1b
    const/4 v0, 0x0

    .line 282
    :goto_1c
    return v0
.end method


# virtual methods
.method public blacklist getTimeSpentInBinderCalls()J
    .registers 3

    .line 300
    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;->mTotalTimeSpentInBinderCallsMillis:J

    return-wide v0
.end method

.method public whitelist test-api invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 13
    .param p1, "proxy"    # Ljava/lang/Object;
    .param p2, "method"    # Ljava/lang/reflect/Method;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 305
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->runningOnUiThread()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    .line 306
    :cond_8
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    const-string v3, "onTransactStarted"

    const-string v4, "onTransactEnded"

    const/4 v5, 0x1

    const/4 v6, 0x0

    sparse-switch v2, :sswitch_data_fa

    :cond_19
    goto :goto_2a

    :sswitch_1a
    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    move v0, v6

    goto :goto_2b

    :sswitch_22
    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    move v0, v5

    goto :goto_2b

    :goto_2a
    const/4 v0, -0x1

    :goto_2b
    packed-switch v0, :pswitch_data_104

    .line 364
    return-object v1

    .line 331
    :pswitch_2f
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v7, p0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;->mCurrentTransactionStartTimeMillis:J

    sub-long/2addr v2, v7

    .line 332
    .local v2, "transactionDurationMillis":J
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "BinderCallsListener#"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v7, p0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;->mCurrentInterfaceDescriptor:Ljava/lang/String;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v2, v3}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->instantAndroidIPC(Ljava/lang/String;J)V

    .line 335
    iget-wide v7, p0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;->mTotalTimeSpentInBinderCallsMillis:J

    add-long/2addr v7, v2

    iput-wide v7, p0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;->mTotalTimeSpentInBinderCallsMillis:J

    .line 336
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;->mObserver:Ljava/util/function/BiConsumer;

    if-eqz v0, :cond_5f

    .line 337
    nop

    .line 338
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;->mObserver:Ljava/util/function/BiConsumer;

    iget-object v7, p0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;->mCurrentInterfaceDescriptor:Ljava/lang/String;

    invoke-interface {v0, v4, v7}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 341
    :cond_5f
    aget-object v0, p3, v6

    check-cast v0, Ljava/lang/Integer;

    .line 342
    .local v0, "session":Ljava/lang/Integer;
    if-eqz v0, :cond_ad

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iget v7, p0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;->mCurrentTransactionId:I

    if-eq v4, v7, :cond_6e

    goto :goto_ad

    .line 346
    :cond_6e
    const-wide/16 v7, 0x2

    cmp-long v4, v2, v7

    if-ltz v4, :cond_75

    goto :goto_76

    :cond_75
    move v5, v6

    .line 348
    .local v5, "shouldReportSlowCall":Z
    :goto_76
    if-eqz v5, :cond_ac

    .line 351
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "This is not a crash. BinderCallsListener detected a slow call on the UI thread by: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v6, p0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;->mCurrentInterfaceDescriptor:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " with duration="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "ms (max allowed: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "ms)"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 360
    .local v4, "message":Ljava/lang/String;
    const-string v6, "BinderCallsListener"

    invoke-static {v6, v4}, Landroid/net/http/internal/org/chromium/base/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 362
    .end local v4    # "message":Ljava/lang/String;
    :cond_ac
    return-object v1

    .line 343
    .end local v5    # "shouldReportSlowCall":Z
    :cond_ad
    :goto_ad
    return-object v1

    .line 308
    .end local v0    # "session":Ljava/lang/Integer;
    .end local v2    # "transactionDurationMillis":J
    :pswitch_ae
    aget-object v0, p3, v6

    check-cast v0, Landroid/os/IBinder;

    .line 309
    .local v0, "binder":Landroid/os/IBinder;
    iget v2, p0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;->mCurrentTransactionId:I

    add-int/2addr v2, v5

    iput v2, p0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;->mCurrentTransactionId:I

    .line 310
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    iput-wide v6, p0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;->mCurrentTransactionStartTimeMillis:J

    .line 312
    invoke-direct {p0, v0}, Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;->getInterfaceDescriptor(Landroid/os/IBinder;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;->mCurrentInterfaceDescriptor:Ljava/lang/String;

    .line 314
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;->mCurrentInterfaceDescriptor:Ljava/lang/String;

    const-string v4, "UNKNOWN_INTERFACE"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_ce

    .line 315
    return-object v1

    .line 317
    :cond_ce
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/BinderCallsListener;->-$$Nest$sfgetsSlowBinderCallAllowList()Ljava/util/HashSet;

    move-result-object v2

    iget-object v4, p0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;->mCurrentInterfaceDescriptor:Ljava/lang/String;

    .line 318
    invoke-virtual {v2, v4}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    xor-int/2addr v2, v5

    .line 319
    .local v2, "shouldTrackBinderIpc":Z
    iget-object v4, p0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;->mCurrentInterfaceDescriptor:Ljava/lang/String;

    invoke-static {v4}, Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;->isAndroidBinderInterface(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_e6

    .line 320
    const-string v4, "NON_ANDROID_INTERFACE"

    iput-object v4, p0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;->mCurrentInterfaceDescriptor:Ljava/lang/String;

    .line 321
    const/4 v2, 0x0

    .line 324
    :cond_e6
    iget-object v4, p0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;->mObserver:Ljava/util/function/BiConsumer;

    if-eqz v4, :cond_f1

    .line 325
    iget-object v4, p0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;->mObserver:Ljava/util/function/BiConsumer;

    iget-object v5, p0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;->mCurrentInterfaceDescriptor:Ljava/lang/String;

    invoke-interface {v4, v3, v5}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 328
    :cond_f1
    if-eqz v2, :cond_f9

    iget v1, p0, Landroid/net/http/internal/org/chromium/base/BinderCallsListener$InterfaceInvocationHandler;->mCurrentTransactionId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :cond_f9
    return-object v1

    :sswitch_data_fa
    .sparse-switch
        0x4bca9c51 -> :sswitch_22
        0x72450858 -> :sswitch_1a
    .end sparse-switch

    :pswitch_data_104
    .packed-switch 0x0
        :pswitch_ae
        :pswitch_2f
    .end packed-switch
.end method
