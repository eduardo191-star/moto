.class public abstract Lcom/android/server/art/model/Config$Callback;
.super Ljava/lang/Object;
.source "Config.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/model/Config;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Callback"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 137
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static create(Ljava/lang/Object;Ljava/util/concurrent/Executor;)Lcom/android/server/art/model/Config$Callback;
    .registers 4

    .line 149
    new-instance v0, Lcom/android/server/art/model/AutoValue_Config_Callback;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lcom/android/server/art/model/AutoValue_Config_Callback;-><init>(Ljava/lang/Object;Ljava/util/concurrent/Executor;Ljava/lang/Object;)V

    return-object v0
.end method

.method static create(Ljava/lang/Object;Ljava/util/concurrent/Executor;Ljava/lang/Object;)Lcom/android/server/art/model/Config$Callback;
    .registers 4

    .line 144
    new-instance v0, Lcom/android/server/art/model/AutoValue_Config_Callback;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/server/art/model/AutoValue_Config_Callback;-><init>(Ljava/lang/Object;Ljava/util/concurrent/Executor;Ljava/lang/Object;)V

    return-object v0
.end method


# virtual methods
.method public abstract executor()Ljava/util/concurrent/Executor;
.end method

.method public abstract extra()Ljava/lang/Object;
.end method

.method public abstract get()Ljava/lang/Object;
.end method
