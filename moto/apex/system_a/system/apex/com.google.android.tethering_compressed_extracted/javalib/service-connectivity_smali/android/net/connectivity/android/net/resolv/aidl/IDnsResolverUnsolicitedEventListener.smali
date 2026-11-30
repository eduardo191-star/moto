.class public interface abstract Landroid/net/connectivity/android/net/resolv/aidl/IDnsResolverUnsolicitedEventListener;
.super Ljava/lang/Object;
.source "IDnsResolverUnsolicitedEventListener.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/android/net/resolv/aidl/IDnsResolverUnsolicitedEventListener$Stub;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0x24

    const/16 v1, 0x2e

    .line 228
    const-string v2, "android$net$resolv$aidl$IDnsResolverUnsolicitedEventListener"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/android/net/resolv/aidl/IDnsResolverUnsolicitedEventListener;->DESCRIPTOR:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract getInterfaceHash()Ljava/lang/String;
.end method

.method public abstract getInterfaceVersion()I
.end method

.method public abstract onDnsHealthEvent(Landroid/net/connectivity/android/net/resolv/aidl/DnsHealthEventParcel;)V
.end method

.method public abstract onNat64PrefixEvent(Landroid/net/connectivity/android/net/resolv/aidl/Nat64PrefixEventParcel;)V
.end method

.method public abstract onPrivateDnsValidationEvent(Landroid/net/connectivity/android/net/resolv/aidl/PrivateDnsValidationEventParcel;)V
.end method
