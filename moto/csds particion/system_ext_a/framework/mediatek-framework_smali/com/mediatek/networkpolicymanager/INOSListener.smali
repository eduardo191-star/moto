.class public interface abstract Lcom/mediatek/networkpolicymanager/INOSListener;
.super Ljava/lang/Object;
.source "INOSListener.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/networkpolicymanager/INOSListener$Stub;,
        Lcom/mediatek/networkpolicymanager/INOSListener$Default;
    }
.end annotation


# static fields
.field public static final blacklist DESCRIPTOR:Ljava/lang/String; = "com.mediatek.networkpolicymanager.INOSListener"

.field public static final blacklist LINKQUALITY_LEVEL_BASE:I = 0x0

.field public static final blacklist LINKQUALITY_LEVEL_GOOD:I = 0x5

.field public static final blacklist LINKQUALITY_LEVEL_GREAT:I = 0x6

.field public static final blacklist LINKQUALITY_LEVEL_MODERATE:I = 0x4

.field public static final blacklist LINKQUALITY_LEVEL_NUM:I = 0x6

.field public static final blacklist LINKQUALITY_LEVEL_POOR:I = 0x3

.field public static final blacklist LINKQUALITY_LEVEL_UNKNOWN:I = 0x1

.field public static final blacklist LINKQUALITY_LEVEL_WORSE:I = 0x2

.field public static final blacklist MONITOR_STATE_BASE:I = 0x0

.field public static final blacklist MONITOR_STATE_IDLE:I = 0x4

.field public static final blacklist MONITOR_STATE_NOTSTART:I = 0x2

.field public static final blacklist MONITOR_STATE_NUM:I = 0x4

.field public static final blacklist MONITOR_STATE_RUNNING:I = 0x3

.field public static final blacklist MONITOR_STATE_UNKNOWN:I = 0x1

.field public static final blacklist NETWORK_TYPE_BASE:I = 0x1

.field public static final blacklist NETWORK_TYPE_BLUETOOTH:I = 0x8

.field public static final blacklist NETWORK_TYPE_ETHERNET:I = 0x10

.field public static final blacklist NETWORK_TYPE_MAX:I = 0x20

.field public static final blacklist NETWORK_TYPE_MOBILE:I = 0x2

.field public static final blacklist NETWORK_TYPE_UNKNOWN:I = 0x1

.field public static final blacklist NETWORK_TYPE_WIFI:I = 0x4

.field public static final blacklist SENSITIVITY_LEVEL_BASE:I = 0x0

.field public static final blacklist SENSITIVITY_LEVEL_HIGH:I = 0x4

.field public static final blacklist SENSITIVITY_LEVEL_LOW:I = 0x2

.field public static final blacklist SENSITIVITY_LEVEL_MEDIUM:I = 0x3

.field public static final blacklist SENSITIVITY_LEVEL_NUM:I = 0x4

.field public static final blacklist SENSITIVITY_LEVEL_UNKNOWN:I = 0x1

.field public static final blacklist SIGNAL_STRENGTH_BASE:I = 0x0

.field public static final blacklist SIGNAL_STRENGTH_GOOD:I = 0x5

.field public static final blacklist SIGNAL_STRENGTH_GREAT:I = 0x6

.field public static final blacklist SIGNAL_STRENGTH_MODERATE:I = 0x4

.field public static final blacklist SIGNAL_STRENGTH_NONE_OR_UNKNOWN:I = 0x1

.field public static final blacklist SIGNAL_STRENGTH_NUM:I = 0x6

.field public static final blacklist SIGNAL_STRENGTH_POOR:I = 0x3

.field public static final blacklist SIGNAL_STRENGTH_WORSE:I = 0x2


# virtual methods
.method public abstract blacklist onCfgParmChanged(ILandroid/os/Bundle;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract blacklist onLinstenerStateChanged(ZLandroid/os/Bundle;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract blacklist onMonitorFullLinkQualityAlarm(IILandroid/os/Bundle;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract blacklist onMonitorLocalLinkQualityAlarm(IILandroid/os/Bundle;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract blacklist onMonitorSensitivityChanged(IILandroid/os/Bundle;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract blacklist onMonitorSignalStrengthAlarm(IILandroid/os/Bundle;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract blacklist onMonitorStateChanged(IILandroid/os/Bundle;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract blacklist onServiceDie()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
