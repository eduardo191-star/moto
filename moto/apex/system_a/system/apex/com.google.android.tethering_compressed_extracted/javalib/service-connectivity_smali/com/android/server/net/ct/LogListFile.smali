.class public abstract Lcom/android/server/net/ct/LogListFile;
.super Ljava/lang/Object;
.source "LogListFile.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/net/ct/LogListFile$Builder;,
        Lcom/android/server/net/ct/LogListFile$Provider;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static builder()Lcom/android/server/net/ct/LogListFile$Builder;
    .registers 1

    .line 71
    new-instance v0, Lcom/android/server/net/ct/AutoValue_LogListFile$Builder;

    invoke-direct {v0}, Lcom/android/server/net/ct/AutoValue_LogListFile$Builder;-><init>()V

    return-object v0
.end method


# virtual methods
.method abstract directory()Ljava/io/File;
.end method

.method abstract file()Ljava/io/File;
.end method

.method abstract timestamp()J
.end method
