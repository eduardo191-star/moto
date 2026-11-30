.class public final Lcom/android/server/thread/ThreadPersistentSettings$Key;
.super Ljava/lang/Object;
.source "ThreadPersistentSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/thread/ThreadPersistentSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Key"
.end annotation


# instance fields
.field final key:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 229
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 230
    iput-object p1, p0, Lcom/android/server/thread/ThreadPersistentSettings$Key;->key:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Lcom/android/server/thread/ThreadPersistentSettings-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadPersistentSettings$Key;-><init>(Ljava/lang/String;)V

    return-void
.end method
