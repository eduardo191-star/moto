.class public final Lcom/android/server/bluetooth/BluetoothAdapterState;
.super Ljava/lang/Object;
.source "AdapterState.kt"


# instance fields
.field private final _uiState:Lkotlinx/coroutines/flow/MutableSharedFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 5

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    const/4 v1, 0x6

    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 31
    invoke-static {v2, v3, v0, v1, v0}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow$default(IILkotlinx/coroutines/channels/BufferOverflow;ILjava/lang/Object;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/bluetooth/BluetoothAdapterState;->_uiState:Lkotlinx/coroutines/flow/MutableSharedFlow;

    const/16 v0, 0xa

    .line 34
    invoke-virtual {p0, v0}, Lcom/android/server/bluetooth/BluetoothAdapterState;->set(I)V

    return-void
.end method

.method public static final synthetic access$get_uiState$p(Lcom/android/server/bluetooth/BluetoothAdapterState;)Lkotlinx/coroutines/flow/MutableSharedFlow;
    .registers 1

    .line 29
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothAdapterState;->_uiState:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-object p0
.end method


# virtual methods
.method public final get()I
    .registers 2

    .line 39
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothAdapterState;->_uiState:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-interface {p0}, Lkotlinx/coroutines/flow/SharedFlow;->getReplayCache()Ljava/util/List;

    move-result-object p0

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final varargs oneOf([I)Z
    .registers 3

    const-string v0, "states"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 41
    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothAdapterState;->get()I

    move-result p0

    invoke-static {p1, p0}, Lkotlin/collections/ArraysKt;->contains([II)Z

    move-result p0

    return p0
.end method

.method public final set(I)V
    .registers 4

    .line 37
    new-instance v0, Lcom/android/server/bluetooth/BluetoothAdapterState$set$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lcom/android/server/bluetooth/BluetoothAdapterState$set$1;-><init>(Lcom/android/server/bluetooth/BluetoothAdapterState;ILkotlin/coroutines/Continuation;)V

    const/4 p0, 0x1

    invoke-static {v1, v0, p0, v1}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 43
    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothAdapterState;->get()I

    move-result p0

    invoke-static {p0}, Landroid/bluetooth/BluetoothAdapter;->nameForState(I)Ljava/lang/String;

    move-result-object p0

    const-string v0, "nameForState(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public final varargs waitForState(Ljava/time/Duration;[I)Z
    .registers 5

    const-string v0, "timeout"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "states"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 45
    new-instance v0, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p2, v1}, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$1;-><init>(Lcom/android/server/bluetooth/BluetoothAdapterState;Ljava/time/Duration;[ILkotlin/coroutines/Continuation;)V

    const/4 p0, 0x1

    invoke-static {v1, v0, p0, v1}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public final waitForState-KLykuaI(J[ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J[I",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p4, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$2;

    if-eqz v0, :cond_13

    move-object v0, p4

    check-cast v0, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$2;

    iget v1, v0, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$2;->label:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$2;->label:I

    goto :goto_18

    :cond_13
    new-instance v0, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$2;

    invoke-direct {v0, p0, p4}, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$2;-><init>(Lcom/android/server/bluetooth/BluetoothAdapterState;Lkotlin/coroutines/Continuation;)V

    :goto_18
    iget-object p4, v0, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$2;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 49
    iget v2, v0, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$2;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_31

    if-ne v2, v3, :cond_29

    invoke-static {p4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_43

    :cond_29
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_31
    invoke-static {p4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 50
    new-instance p4, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$3;

    const/4 v2, 0x0

    invoke-direct {p4, p0, p3, v2}, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$3;-><init>(Lcom/android/server/bluetooth/BluetoothAdapterState;[ILkotlin/coroutines/Continuation;)V

    iput v3, v0, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$2;->label:I

    invoke-static {p1, p2, p4, v0}, Lkotlinx/coroutines/TimeoutKt;->withTimeoutOrNull-KLykuaI(JLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p4

    if-ne p4, v1, :cond_43

    return-object v1

    :cond_43
    :goto_43
    if-eqz p4, :cond_46

    goto :goto_47

    :cond_46
    const/4 v3, 0x0

    :goto_47
    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
