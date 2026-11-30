.class public interface abstract Landroid/net/connectivity/android/net/IDnsResolver;
.super Ljava/lang/Object;
.source "IDnsResolver.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/android/net/IDnsResolver$Stub;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String;

.field public static final TRANSPORT_BLUETOOTH:I = 0x2

.field public static final TRANSPORT_CELLULAR:I = 0x0

.field public static final TRANSPORT_ETHERNET:I = 0x3

.field public static final TRANSPORT_LOWPAN:I = 0x6

.field public static final TRANSPORT_SATELLITE:I = 0xa

.field public static final TRANSPORT_TEST:I = 0x7

.field public static final TRANSPORT_THREAD:I = 0x9

.field public static final TRANSPORT_UNKNOWN:I = -0x1

.field public static final TRANSPORT_USB:I = 0x8

.field public static final TRANSPORT_VPN:I = 0x4

.field public static final TRANSPORT_WIFI:I = 0x1

.field public static final TRANSPORT_WIFI_AWARE:I = 0x5


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0x24

    const/16 v1, 0x2e

    .line 724
    const-string v2, "android$net$IDnsResolver"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/android/net/IDnsResolver;->DESCRIPTOR:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract createNetworkCache(I)V
.end method

.method public abstract destroyNetworkCache(I)V
.end method

.method public abstract registerUnsolicitedEventListener(Landroid/net/connectivity/android/net/resolv/aidl/IDnsResolverUnsolicitedEventListener;)V
.end method

.method public abstract setAllowBypassPrivateDnsOnNetwork(IIZ)V
.end method

.method public abstract setPrefix64(ILjava/lang/String;)V
.end method

.method public abstract setResolverConfiguration(Landroid/net/connectivity/android/net/ResolverParamsParcel;)V
.end method

.method public abstract startPrefix64Discovery(I)V
.end method

.method public abstract stopPrefix64Discovery(I)V
.end method
