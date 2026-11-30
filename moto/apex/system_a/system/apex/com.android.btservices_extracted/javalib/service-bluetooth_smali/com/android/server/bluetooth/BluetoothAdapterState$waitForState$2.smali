.class final Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$2;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "AdapterState.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/bluetooth/BluetoothAdapterState;->waitForState-KLykuaI(J[ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation


# instance fields
.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/android/server/bluetooth/BluetoothAdapterState;


# direct methods
.method constructor <init>(Lcom/android/server/bluetooth/BluetoothAdapterState;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/bluetooth/BluetoothAdapterState;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$2;",
            ">;)V"
        }
    .end annotation

    .line 0
    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$2;->this$0:Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 0
    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$2;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$2;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$2;->label:I

    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$2;->this$0:Lcom/android/server/bluetooth/BluetoothAdapterState;

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2, p0}, Lcom/android/server/bluetooth/BluetoothAdapterState;->waitForState-KLykuaI(J[ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
