.class public final synthetic Landroid/bluetooth/BluetoothAdapter$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic blacklist f$0:Landroid/bluetooth/BluetoothAdapter;

.field public final synthetic blacklist f$1:Landroid/bluetooth/BluetoothProfile;

.field public final synthetic blacklist f$2:Landroid/bluetooth/BluetoothAdapter$ProfileConnection;

.field public final synthetic blacklist f$3:I


# direct methods
.method public synthetic constructor blacklist <init>(Landroid/bluetooth/BluetoothAdapter;Landroid/bluetooth/BluetoothProfile;Landroid/bluetooth/BluetoothAdapter$ProfileConnection;I)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/bluetooth/BluetoothAdapter$$ExternalSyntheticLambda1;->f$0:Landroid/bluetooth/BluetoothAdapter;

    iput-object p2, p0, Landroid/bluetooth/BluetoothAdapter$$ExternalSyntheticLambda1;->f$1:Landroid/bluetooth/BluetoothProfile;

    iput-object p3, p0, Landroid/bluetooth/BluetoothAdapter$$ExternalSyntheticLambda1;->f$2:Landroid/bluetooth/BluetoothAdapter$ProfileConnection;

    iput p4, p0, Landroid/bluetooth/BluetoothAdapter$$ExternalSyntheticLambda1;->f$3:I

    return-void
.end method


# virtual methods
.method public final whitelist test-api run()V
    .registers 5

    .line 0
    iget-object v0, p0, Landroid/bluetooth/BluetoothAdapter$$ExternalSyntheticLambda1;->f$0:Landroid/bluetooth/BluetoothAdapter;

    iget-object v1, p0, Landroid/bluetooth/BluetoothAdapter$$ExternalSyntheticLambda1;->f$1:Landroid/bluetooth/BluetoothProfile;

    iget-object v2, p0, Landroid/bluetooth/BluetoothAdapter$$ExternalSyntheticLambda1;->f$2:Landroid/bluetooth/BluetoothAdapter$ProfileConnection;

    iget v3, p0, Landroid/bluetooth/BluetoothAdapter$$ExternalSyntheticLambda1;->f$3:I

    invoke-static {v0, v1, v2, v3}, Landroid/bluetooth/BluetoothAdapter;->$r8$lambda$hVDf6ETlKaEPiQ6OcMRJtNWsJSg(Landroid/bluetooth/BluetoothAdapter;Landroid/bluetooth/BluetoothProfile;Landroid/bluetooth/BluetoothAdapter$ProfileConnection;I)V

    return-void
.end method
