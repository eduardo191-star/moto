.class public Lcom/android/server/art/DumpHelper$Injector;
.super Ljava/lang/Object;
.source "DumpHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/DumpHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Injector"
.end annotation


# instance fields
.field private final mArtManagerLocal:Lcom/android/server/art/ArtManagerLocal;


# direct methods
.method constructor <init>(Lcom/android/server/art/ArtManagerLocal;)V
    .registers 2

    .line 243
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 244
    iput-object p1, p0, Lcom/android/server/art/DumpHelper$Injector;->mArtManagerLocal:Lcom/android/server/art/ArtManagerLocal;

    return-void
.end method


# virtual methods
.method public getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;
    .registers 1

    .line 249
    iget-object p0, p0, Lcom/android/server/art/DumpHelper$Injector;->mArtManagerLocal:Lcom/android/server/art/ArtManagerLocal;

    return-object p0
.end method

.method public getDexUseManager()Lcom/android/server/art/DexUseManagerLocal;
    .registers 1

    .line 254
    invoke-static {}, Lcom/android/server/art/GlobalInjector;->getInstance()Lcom/android/server/art/GlobalInjector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/art/GlobalInjector;->getDexUseManager()Lcom/android/server/art/DexUseManagerLocal;

    move-result-object p0

    return-object p0
.end method
