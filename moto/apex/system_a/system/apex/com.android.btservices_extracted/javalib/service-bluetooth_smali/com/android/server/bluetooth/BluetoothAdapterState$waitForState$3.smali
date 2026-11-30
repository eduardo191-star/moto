.class final Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$3;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "AdapterState.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/bluetooth/BluetoothAdapterState;->waitForState-KLykuaI(J[ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Ljava/lang/Integer;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAdapterState.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AdapterState.kt\ncom/android/server/bluetooth/BluetoothAdapterState$waitForState$3\n+ 2 Transform.kt\nkotlinx/coroutines/flow/FlowKt__TransformKt\n+ 3 Emitters.kt\nkotlinx/coroutines/flow/FlowKt__EmittersKt\n+ 4 SafeCollector.common.kt\nkotlinx/coroutines/flow/internal/SafeCollector_commonKt\n*L\n1#1,52:1\n21#2:53\n23#2:57\n50#3:54\n55#3:56\n106#4:55\n*S KotlinDebug\n*F\n+ 1 AdapterState.kt\ncom/android/server/bluetooth/BluetoothAdapterState$waitForState$3\n*L\n50#1:53\n50#1:57\n50#1:54\n50#1:56\n50#1:55\n*E\n"
.end annotation


# instance fields
.field final synthetic $states:[I

.field label:I

.field final synthetic this$0:Lcom/android/server/bluetooth/BluetoothAdapterState;


# direct methods
.method constructor <init>(Lcom/android/server/bluetooth/BluetoothAdapterState;[ILkotlin/coroutines/Continuation;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/bluetooth/BluetoothAdapterState;",
            "[I",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$3;",
            ">;)V"
        }
    .end annotation

    .line 0
    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$3;->this$0:Lcom/android/server/bluetooth/BluetoothAdapterState;

    iput-object p2, p0, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$3;->$states:[I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    .line 0
    new-instance p1, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$3;

    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$3;->this$0:Lcom/android/server/bluetooth/BluetoothAdapterState;

    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$3;->$states:[I

    invoke-direct {p1, v0, p0, p2}, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$3;-><init>(Lcom/android/server/bluetooth/BluetoothAdapterState;[ILkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 0
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$3;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 0
    invoke-virtual {p0, p1, p2}, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$3;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$3;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 50
    iget v1, p0, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$3;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_17

    if-ne v1, v2, :cond_f

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_30

    :cond_f
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_17
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$3;->this$0:Lcom/android/server/bluetooth/BluetoothAdapterState;

    # getter for: Lcom/android/server/bluetooth/BluetoothAdapterState;->_uiState:Lkotlinx/coroutines/flow/MutableSharedFlow;
    invoke-static {p1}, Lcom/android/server/bluetooth/BluetoothAdapterState;->access$get_uiState$p(Lcom/android/server/bluetooth/BluetoothAdapterState;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p1

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$3;->$states:[I

    .line 106
    new-instance v3, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$3$invokeSuspend$$inlined$filter$1;

    invoke-direct {v3, p1, v1}, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$3$invokeSuspend$$inlined$filter$1;-><init>(Lkotlinx/coroutines/flow/Flow;[I)V

    .line 50
    iput v2, p0, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$3;->label:I

    invoke-static {v3, p0}, Lkotlinx/coroutines/flow/FlowKt;->first(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_30

    return-object v0

    :cond_30
    :goto_30
    return-object p1
.end method
