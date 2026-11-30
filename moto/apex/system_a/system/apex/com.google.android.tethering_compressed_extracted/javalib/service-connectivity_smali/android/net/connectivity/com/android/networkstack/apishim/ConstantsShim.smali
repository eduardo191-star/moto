.class public abstract Landroid/net/connectivity/com/android/networkstack/apishim/ConstantsShim;
.super Landroid/net/connectivity/com/android/networkstack/apishim/api34/ConstantsShim;
.source "ConstantsShim.java"


# static fields
.field public static final REGISTER_NSD_OFFLOAD_ENGINE:Ljava/lang/String;

.field public static final VERSION:I = 0x23


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 45
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    .line 46
    const-string v0, "android.permission.REGISTER_NSD_OFFLOAD_ENGINE"

    sput-object v0, Landroid/net/connectivity/com/android/networkstack/apishim/ConstantsShim;->REGISTER_NSD_OFFLOAD_ENGINE:Ljava/lang/String;

    return-void
.end method
