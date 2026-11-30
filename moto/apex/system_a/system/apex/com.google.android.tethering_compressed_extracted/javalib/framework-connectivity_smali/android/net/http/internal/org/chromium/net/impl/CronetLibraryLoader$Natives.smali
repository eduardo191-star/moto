.class interface abstract Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader$Natives;
.super Ljava/lang/Object;
.source "CronetLibraryLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Natives"
.end annotation


# virtual methods
.method public abstract blacklist cronetInitOnInitThread(I)V
.end method

.method public abstract blacklist getCronetVersion()Ljava/lang/String;
.end method

.method public abstract blacklist getTraceNetLogCaptureModeForTesting()I
.end method

.method public abstract blacklist nativeInit(Z)V
.end method

.method public abstract blacklist setMinLogLevel(I)V
.end method
