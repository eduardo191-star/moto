.class public interface abstract Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;
.super Ljava/lang/Object;
.source "INativeFastSwitch.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch$Stub;,
        Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch$Default;
    }
.end annotation


# static fields
.field public static final BK_APK_CAP:Ljava/lang/String; = "apkcapability"

.field public static final BK_APK_PID:Ljava/lang/String; = "apkpid"

.field public static final BK_APK_UID:Ljava/lang/String; = "apkuid"

.field public static final BK_ERR_REASON:Ljava/lang/String; = "errorreason"

.field public static final BK_IF_INDEX:Ljava/lang/String; = "interfaceindex"

.field public static final BK_IF_NAME:Ljava/lang/String; = "interfacename"

.field public static final BK_NW_TYPE:Ljava/lang/String; = "networktype"

.field public static final BK_PF_CAP:Ljava/lang/String; = "platformcapability"

.field public static final BK_REQ_SOURCE:Ljava/lang/String; = "requestsource"

.field public static final BK_SCR_STA:Ljava/lang/String; = "screenstate"

.field public static final BV_REQ_SOURCE_F:Ljava/lang/String; = "fwservice"

.field public static final BV_REQ_SOURCE_N:Ljava/lang/String; = "nosservice"

.field public static final BV_REQ_SOURCE_P:Ljava/lang/String; = "platform"

.field public static final BV_REQ_SOURCE_PP:Ljava/lang/String; = "platformprotect"

.field public static final BV_REQ_SOURCE_S:Ljava/lang/String; = "sdk"

.field public static final BV_REQ_SOURCE_SP:Ljava/lang/String; = "sdkprotect"

.field public static final BV_SCR_STA_OFF:Ljava/lang/String; = "screenoff"

.field public static final BV_SCR_STA_ON:Ljava/lang/String; = "screenon"

.field public static final DESCRIPTOR:Ljava/lang/String;

.field public static final HASH:Ljava/lang/String; = "6265ca8ad606344a4661ac052fb733fc64127417"

.field public static final VERSION:I = 0x1


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 237
    const/16 v0, 0x24

    const/16 v1, 0x2e

    const-string v2, "vendor$mediatek$hardware$nps$nos$fastswitch$INativeFastSwitch"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitch;->DESCRIPTOR:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract addFastSwitchListener(Lvendor/mediatek/hardware/nps/nos/fastswitch/INativeFastSwitchListener;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract configFastSwitchInfo(Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract configFastSwitchInfoWithIntResult(Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract getInterfaceHash()Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract getInterfaceVersion()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
