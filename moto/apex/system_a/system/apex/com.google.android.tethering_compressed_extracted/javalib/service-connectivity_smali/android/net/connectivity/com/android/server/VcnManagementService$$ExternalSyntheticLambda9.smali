.class public final synthetic Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/net/vcn/util/PersistableBundleUtils$Deserializer;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final fromPersistableBundle(Landroid/os/PersistableBundle;)Ljava/lang/Object;
    .registers 2

    .line 0
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/VcnManagementService;->$r8$lambda$Owi-5reJEuuPRt-AhHU76qWpnS0(Landroid/os/PersistableBundle;)Landroid/net/vcn/VcnConfig;

    move-result-object p0

    return-object p0
.end method
