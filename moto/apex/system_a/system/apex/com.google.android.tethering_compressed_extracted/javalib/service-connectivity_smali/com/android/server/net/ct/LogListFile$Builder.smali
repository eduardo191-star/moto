.class abstract Lcom/android/server/net/ct/LogListFile$Builder;
.super Ljava/lang/Object;
.source "LogListFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/net/ct/LogListFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x408
    name = "Builder"
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method abstract build()Lcom/android/server/net/ct/LogListFile;
.end method

.method abstract setDirectory(Ljava/io/File;)Lcom/android/server/net/ct/LogListFile$Builder;
.end method

.method abstract setFile(Ljava/io/File;)Lcom/android/server/net/ct/LogListFile$Builder;
.end method

.method abstract setTimestamp(J)Lcom/android/server/net/ct/LogListFile$Builder;
.end method
