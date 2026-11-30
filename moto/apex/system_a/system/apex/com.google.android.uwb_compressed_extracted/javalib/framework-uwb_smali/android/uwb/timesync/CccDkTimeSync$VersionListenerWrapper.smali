.class Landroid/uwb/timesync/CccDkTimeSync$VersionListenerWrapper;
.super Landroid/uwb/timesync/IVersionListener$Stub;
.source "CccDkTimeSync.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/uwb/timesync/CccDkTimeSync;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "VersionListenerWrapper"
.end annotation


# instance fields
.field private final blacklist mContext:Landroid/content/Context;

.field private final blacklist mListener:Landroid/uwb/timesync/CccDkTimeSync$VersionListener;


# direct methods
.method constructor blacklist <init>(Landroid/content/Context;Landroid/uwb/timesync/CccDkTimeSync$VersionListener;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "listener"    # Landroid/uwb/timesync/CccDkTimeSync$VersionListener;

    .line 150
    invoke-direct {p0}, Landroid/uwb/timesync/IVersionListener$Stub;-><init>()V

    .line 151
    iput-object p1, p0, Landroid/uwb/timesync/CccDkTimeSync$VersionListenerWrapper;->mContext:Landroid/content/Context;

    .line 152
    iput-object p2, p0, Landroid/uwb/timesync/CccDkTimeSync$VersionListenerWrapper;->mListener:Landroid/uwb/timesync/CccDkTimeSync$VersionListener;

    .line 153
    return-void
.end method


# virtual methods
.method public blacklist onVersion(Landroid/uwb/timesync/Version;)V
    .registers 3
    .param p1, "version"    # Landroid/uwb/timesync/Version;

    .line 158
    iget-object v0, p0, Landroid/uwb/timesync/CccDkTimeSync$VersionListenerWrapper;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/uwb/timesync/CccDkTimeSync;->-$$Nest$smenforceUwbPrivilegedPermission(Landroid/content/Context;)V

    .line 159
    iget-object v0, p0, Landroid/uwb/timesync/CccDkTimeSync$VersionListenerWrapper;->mListener:Landroid/uwb/timesync/CccDkTimeSync$VersionListener;

    invoke-interface {v0, p1}, Landroid/uwb/timesync/CccDkTimeSync$VersionListener;->onVersion(Landroid/uwb/timesync/Version;)V

    .line 160
    return-void
.end method
