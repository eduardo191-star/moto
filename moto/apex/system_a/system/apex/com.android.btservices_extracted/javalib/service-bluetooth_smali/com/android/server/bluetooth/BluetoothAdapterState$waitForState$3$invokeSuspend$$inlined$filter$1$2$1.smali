.class public final Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$3$invokeSuspend$$inlined$filter$1$2$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "Emitters.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$3$invokeSuspend$$inlined$filter$1$2;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nEmitters.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Emitters.kt\nkotlinx/coroutines/flow/FlowKt__EmittersKt$unsafeTransform$1$1$emit$1\n*L\n1#1,222:1\n*E\n"
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$3$invokeSuspend$$inlined$filter$1$2;


# direct methods
.method public constructor <init>(Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$3$invokeSuspend$$inlined$filter$1$2;Lkotlin/coroutines/Continuation;)V
    .registers 3

    .line 0
    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$3$invokeSuspend$$inlined$filter$1$2$1;->this$0:Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$3$invokeSuspend$$inlined$filter$1$2;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 0
    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$3$invokeSuspend$$inlined$filter$1$2$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$3$invokeSuspend$$inlined$filter$1$2$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$3$invokeSuspend$$inlined$filter$1$2$1;->label:I

    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$3$invokeSuspend$$inlined$filter$1$2$1;->this$0:Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$3$invokeSuspend$$inlined$filter$1$2;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lcom/android/server/bluetooth/BluetoothAdapterState$waitForState$3$invokeSuspend$$inlined$filter$1$2;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
