.class Lcom/android/server/uwb/timesync/TimesyncManager$BleLmpEventListenerWrapper;
.super Landroid/uwb/timesync/IEventCallback$Stub;
.source "TimesyncManager.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mListener:Landroid/uwb/timesync/IBleLmpEventListener;


# direct methods
.method private constructor <init>(Landroid/content/Context;Landroid/uwb/timesync/IBleLmpEventListener;)V
    .registers 3

    .line 148
    invoke-direct {p0}, Landroid/uwb/timesync/IEventCallback$Stub;-><init>()V

    .line 149
    iput-object p1, p0, Lcom/android/server/uwb/timesync/TimesyncManager$BleLmpEventListenerWrapper;->mContext:Landroid/content/Context;

    .line 150
    iput-object p2, p0, Lcom/android/server/uwb/timesync/TimesyncManager$BleLmpEventListenerWrapper;->mListener:Landroid/uwb/timesync/IBleLmpEventListener;

    return-void
.end method

.method synthetic constructor <init>(Landroid/content/Context;Landroid/uwb/timesync/IBleLmpEventListener;Lcom/android/server/uwb/timesync/TimesyncManager-IA;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/uwb/timesync/TimesyncManager$BleLmpEventListenerWrapper;-><init>(Landroid/content/Context;Landroid/uwb/timesync/IBleLmpEventListener;)V

    return-void
.end method


# virtual methods
.method public onRegisterFailure()V
    .registers 1

    .line 0
    return-void
.end method

.method public onRegisterSuccess()V
    .registers 1

    .line 0
    return-void
.end method

.method public onTimestamp([BLandroid/uwb/timesync/BleTimestamp;III)V
    .registers 7

    .line 170
    iget-object v0, p0, Lcom/android/server/uwb/timesync/TimesyncManager$BleLmpEventListenerWrapper;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/server/uwb/timesync/TimesyncManager;->-$$Nest$smenforceUwbPrivilegedPermission(Landroid/content/Context;)V

    .line 171
    iget-object p0, p0, Lcom/android/server/uwb/timesync/TimesyncManager$BleLmpEventListenerWrapper;->mListener:Landroid/uwb/timesync/IBleLmpEventListener;

    invoke-interface/range {p0 .. p5}, Landroid/uwb/timesync/IBleLmpEventListener;->onTimestamp([BLandroid/uwb/timesync/BleTimestamp;III)V

    return-void
.end method
