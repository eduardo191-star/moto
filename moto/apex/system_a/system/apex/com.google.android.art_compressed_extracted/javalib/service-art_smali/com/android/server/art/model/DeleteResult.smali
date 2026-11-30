.class public abstract Lcom/android/server/art/model/DeleteResult;
.super Ljava/lang/Object;
.source "DeleteResult.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
    client = .enum Landroid/annotation/SystemApi$Client;->SYSTEM_SERVER:Landroid/annotation/SystemApi$Client;
.end annotation


# direct methods
.method protected constructor <init>()V
    .registers 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static create(J)Lcom/android/server/art/model/DeleteResult;
    .registers 3

    .line 36
    new-instance v0, Lcom/android/server/art/model/AutoValue_DeleteResult;

    invoke-direct {v0, p0, p1}, Lcom/android/server/art/model/AutoValue_DeleteResult;-><init>(J)V

    return-object v0
.end method


# virtual methods
.method public abstract getFreedBytes()J
.end method
