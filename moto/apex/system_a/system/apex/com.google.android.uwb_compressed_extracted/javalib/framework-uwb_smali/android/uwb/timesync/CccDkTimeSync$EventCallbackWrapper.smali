.class Landroid/uwb/timesync/CccDkTimeSync$EventCallbackWrapper;
.super Landroid/uwb/timesync/IEventCallback$Stub;
.source "CccDkTimeSync.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/uwb/timesync/CccDkTimeSync;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "EventCallbackWrapper"
.end annotation


# instance fields
.field private final blacklist mCallback:Landroid/uwb/timesync/CccDkTimeSync$EventCallback;

.field private final blacklist mContext:Landroid/content/Context;

.field private final blacklist mListenerWrapper:Landroid/uwb/timesync/CccDkTimeSync$BleLmpEventListenerWrapper;


# direct methods
.method constructor blacklist <init>(Landroid/content/Context;Landroid/uwb/timesync/CccDkTimeSync$EventCallback;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "callback"    # Landroid/uwb/timesync/CccDkTimeSync$EventCallback;

    .line 275
    invoke-direct {p0}, Landroid/uwb/timesync/IEventCallback$Stub;-><init>()V

    .line 276
    iput-object p2, p0, Landroid/uwb/timesync/CccDkTimeSync$EventCallbackWrapper;->mCallback:Landroid/uwb/timesync/CccDkTimeSync$EventCallback;

    .line 277
    iput-object p1, p0, Landroid/uwb/timesync/CccDkTimeSync$EventCallbackWrapper;->mContext:Landroid/content/Context;

    .line 278
    new-instance v0, Landroid/uwb/timesync/CccDkTimeSync$BleLmpEventListenerWrapper;

    invoke-direct {v0, p1, p2}, Landroid/uwb/timesync/CccDkTimeSync$BleLmpEventListenerWrapper;-><init>(Landroid/content/Context;Landroid/uwb/timesync/CccDkTimeSync$BleLmpEventListener;)V

    iput-object v0, p0, Landroid/uwb/timesync/CccDkTimeSync$EventCallbackWrapper;->mListenerWrapper:Landroid/uwb/timesync/CccDkTimeSync$BleLmpEventListenerWrapper;

    .line 279
    return-void
.end method


# virtual methods
.method public blacklist onRegisterFailure()V
    .registers 2

    .line 291
    iget-object v0, p0, Landroid/uwb/timesync/CccDkTimeSync$EventCallbackWrapper;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/uwb/timesync/CccDkTimeSync;->-$$Nest$smenforceUwbPrivilegedPermission(Landroid/content/Context;)V

    .line 292
    iget-object v0, p0, Landroid/uwb/timesync/CccDkTimeSync$EventCallbackWrapper;->mCallback:Landroid/uwb/timesync/CccDkTimeSync$EventCallback;

    invoke-interface {v0}, Landroid/uwb/timesync/CccDkTimeSync$EventCallback;->onRegisterFailure()V

    .line 293
    return-void
.end method

.method public blacklist onRegisterSuccess()V
    .registers 2

    .line 284
    iget-object v0, p0, Landroid/uwb/timesync/CccDkTimeSync$EventCallbackWrapper;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/uwb/timesync/CccDkTimeSync;->-$$Nest$smenforceUwbPrivilegedPermission(Landroid/content/Context;)V

    .line 285
    iget-object v0, p0, Landroid/uwb/timesync/CccDkTimeSync$EventCallbackWrapper;->mCallback:Landroid/uwb/timesync/CccDkTimeSync$EventCallback;

    invoke-interface {v0}, Landroid/uwb/timesync/CccDkTimeSync$EventCallback;->onRegisterSuccess()V

    .line 286
    return-void
.end method

.method public blacklist onTimestamp([BLandroid/uwb/timesync/BleTimestamp;III)V
    .registers 13
    .param p1, "address"    # [B
    .param p2, "timestamp"    # Landroid/uwb/timesync/BleTimestamp;
    .param p3, "direction"    # I
    .param p4, "event"    # I
    .param p5, "eventCounter"    # I

    .line 303
    iget-object v0, p0, Landroid/uwb/timesync/CccDkTimeSync$EventCallbackWrapper;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/uwb/timesync/CccDkTimeSync;->-$$Nest$smenforceUwbPrivilegedPermission(Landroid/content/Context;)V

    .line 304
    iget-object v1, p0, Landroid/uwb/timesync/CccDkTimeSync$EventCallbackWrapper;->mListenerWrapper:Landroid/uwb/timesync/CccDkTimeSync$BleLmpEventListenerWrapper;

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    .end local p1    # "address":[B
    .end local p2    # "timestamp":Landroid/uwb/timesync/BleTimestamp;
    .end local p3    # "direction":I
    .end local p4    # "event":I
    .end local p5    # "eventCounter":I
    .local v2, "address":[B
    .local v3, "timestamp":Landroid/uwb/timesync/BleTimestamp;
    .local v4, "direction":I
    .local v5, "event":I
    .local v6, "eventCounter":I
    invoke-virtual/range {v1 .. v6}, Landroid/uwb/timesync/CccDkTimeSync$BleLmpEventListenerWrapper;->onTimestamp([BLandroid/uwb/timesync/BleTimestamp;III)V

    .line 305
    return-void
.end method
