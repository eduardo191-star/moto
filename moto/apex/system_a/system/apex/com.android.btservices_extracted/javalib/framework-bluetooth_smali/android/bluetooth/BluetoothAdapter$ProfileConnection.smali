.class final Landroid/bluetooth/BluetoothAdapter$ProfileConnection;
.super Ljava/lang/Object;
.source "BluetoothAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/bluetooth/BluetoothAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ProfileConnection"
.end annotation


# instance fields
.field blacklist mConnected:Z

.field blacklist mListener:Landroid/bluetooth/BluetoothProfile$ServiceListener;

.field blacklist mProfile:I


# direct methods
.method constructor blacklist <init>(ILandroid/bluetooth/BluetoothProfile$ServiceListener;)V
    .registers 4
    .param p1, "profile"    # I
    .param p2, "listener"    # Landroid/bluetooth/BluetoothProfile$ServiceListener;

    .line 957
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 955
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/bluetooth/BluetoothAdapter$ProfileConnection;->mConnected:Z

    .line 958
    iput p1, p0, Landroid/bluetooth/BluetoothAdapter$ProfileConnection;->mProfile:I

    .line 959
    iput-object p2, p0, Landroid/bluetooth/BluetoothAdapter$ProfileConnection;->mListener:Landroid/bluetooth/BluetoothProfile$ServiceListener;

    .line 960
    return-void
.end method


# virtual methods
.method blacklist connect(Landroid/bluetooth/BluetoothProfile;Landroid/os/IBinder;)V
    .registers 5
    .param p1, "proxy"    # Landroid/bluetooth/BluetoothProfile;
    .param p2, "binder"    # Landroid/os/IBinder;

    .line 963
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Landroid/bluetooth/BluetoothAdapter$ProfileConnection;->mProfile:I

    invoke-static {v1}, Landroid/bluetooth/BluetoothProfile;->getProfileName(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " connected"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothAdapter"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 964
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/bluetooth/BluetoothAdapter$ProfileConnection;->mConnected:Z

    .line 965
    invoke-interface {p1, p2}, Landroid/bluetooth/BluetoothProfile;->onServiceConnected(Landroid/os/IBinder;)V

    .line 966
    iget-object v0, p0, Landroid/bluetooth/BluetoothAdapter$ProfileConnection;->mListener:Landroid/bluetooth/BluetoothProfile$ServiceListener;

    iget v1, p0, Landroid/bluetooth/BluetoothAdapter$ProfileConnection;->mProfile:I

    invoke-interface {v0, v1, p1}, Landroid/bluetooth/BluetoothProfile$ServiceListener;->onServiceConnected(ILandroid/bluetooth/BluetoothProfile;)V

    .line 967
    return-void
.end method

.method blacklist disconnect(Landroid/bluetooth/BluetoothProfile;)V
    .registers 4
    .param p1, "proxy"    # Landroid/bluetooth/BluetoothProfile;

    .line 970
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Landroid/bluetooth/BluetoothAdapter$ProfileConnection;->mProfile:I

    invoke-static {v1}, Landroid/bluetooth/BluetoothProfile;->getProfileName(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " disconnected"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothAdapter"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 971
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/bluetooth/BluetoothAdapter$ProfileConnection;->mConnected:Z

    .line 972
    invoke-interface {p1}, Landroid/bluetooth/BluetoothProfile;->onServiceDisconnected()V

    .line 973
    iget-object v0, p0, Landroid/bluetooth/BluetoothAdapter$ProfileConnection;->mListener:Landroid/bluetooth/BluetoothProfile$ServiceListener;

    iget v1, p0, Landroid/bluetooth/BluetoothAdapter$ProfileConnection;->mProfile:I

    invoke-interface {v0, v1}, Landroid/bluetooth/BluetoothProfile$ServiceListener;->onServiceDisconnected(I)V

    .line 974
    return-void
.end method
