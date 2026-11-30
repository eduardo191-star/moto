.class public Landroid/bluetooth/BluetoothAdapter$WrappedOobDataCallback;
.super Landroid/bluetooth/IBluetoothOobDataCallback$Stub;
.source "BluetoothAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/bluetooth/BluetoothAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "WrappedOobDataCallback"
.end annotation


# instance fields
.field private final blacklist mCallback:Landroid/bluetooth/BluetoothAdapter$OobDataCallback;

.field private final blacklist mExecutor:Ljava/util/concurrent/Executor;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmCallback(Landroid/bluetooth/BluetoothAdapter$WrappedOobDataCallback;)Landroid/bluetooth/BluetoothAdapter$OobDataCallback;
    .registers 1

    iget-object p0, p0, Landroid/bluetooth/BluetoothAdapter$WrappedOobDataCallback;->mCallback:Landroid/bluetooth/BluetoothAdapter$OobDataCallback;

    return-object p0
.end method

.method constructor blacklist <init>(Landroid/bluetooth/BluetoothAdapter$OobDataCallback;Ljava/util/concurrent/Executor;)V
    .registers 3
    .param p1, "callback"    # Landroid/bluetooth/BluetoothAdapter$OobDataCallback;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;

    .line 4034
    invoke-direct {p0}, Landroid/bluetooth/IBluetoothOobDataCallback$Stub;-><init>()V

    .line 4035
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4036
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4037
    iput-object p1, p0, Landroid/bluetooth/BluetoothAdapter$WrappedOobDataCallback;->mCallback:Landroid/bluetooth/BluetoothAdapter$OobDataCallback;

    .line 4038
    iput-object p2, p0, Landroid/bluetooth/BluetoothAdapter$WrappedOobDataCallback;->mExecutor:Ljava/util/concurrent/Executor;

    .line 4039
    return-void
.end method


# virtual methods
.method public blacklist onError(I)V
    .registers 4
    .param p1, "errorCode"    # I

    .line 4064
    iget-object v0, p0, Landroid/bluetooth/BluetoothAdapter$WrappedOobDataCallback;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v1, Landroid/bluetooth/BluetoothAdapter$WrappedOobDataCallback$2;

    invoke-direct {v1, p0, p1}, Landroid/bluetooth/BluetoothAdapter$WrappedOobDataCallback$2;-><init>(Landroid/bluetooth/BluetoothAdapter$WrappedOobDataCallback;I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 4070
    return-void
.end method

.method public blacklist onOobData(ILandroid/bluetooth/OobData;)V
    .registers 5
    .param p1, "transport"    # I
    .param p2, "oobData"    # Landroid/bluetooth/OobData;

    .line 4049
    iget-object v0, p0, Landroid/bluetooth/BluetoothAdapter$WrappedOobDataCallback;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v1, Landroid/bluetooth/BluetoothAdapter$WrappedOobDataCallback$1;

    invoke-direct {v1, p0, p1, p2}, Landroid/bluetooth/BluetoothAdapter$WrappedOobDataCallback$1;-><init>(Landroid/bluetooth/BluetoothAdapter$WrappedOobDataCallback;ILandroid/bluetooth/OobData;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 4055
    return-void
.end method
