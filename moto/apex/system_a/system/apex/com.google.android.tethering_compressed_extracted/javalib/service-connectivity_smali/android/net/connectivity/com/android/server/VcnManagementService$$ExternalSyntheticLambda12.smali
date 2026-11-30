.class public final synthetic Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/net/vcn/util/PersistableBundleUtils$Serializer;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final toPersistableBundle(Ljava/lang/Object;)Landroid/os/PersistableBundle;
    .registers 2

    .line 0
    check-cast p1, Landroid/net/vcn/VcnConfig;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/VcnManagementService;->$r8$lambda$YsC4X9uaPPA2wqacZTRPaIke6xw(Landroid/net/vcn/VcnConfig;)Landroid/os/PersistableBundle;

    move-result-object p0

    return-object p0
.end method
