.class public interface abstract Lcom/android/internal/telephony/configupdate/ConfigProviderAdaptor;
.super Ljava/lang/Object;
.source "ConfigProviderAdaptor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/telephony/configupdate/ConfigProviderAdaptor$Callback;
    }
.end annotation


# static fields
.field public static final blacklist DOMAIN_SATELLITE:Ljava/lang/String; = "satellite"


# virtual methods
.method public abstract blacklist getConfigParser(Ljava/lang/String;)Lcom/android/internal/telephony/configupdate/ConfigParser;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end method

.method public abstract blacklist registerCallback(Ljava/util/concurrent/Executor;Lcom/android/internal/telephony/configupdate/ConfigProviderAdaptor$Callback;)V
    .param p1    # Ljava/util/concurrent/Executor;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/internal/telephony/configupdate/ConfigProviderAdaptor$Callback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
.end method

.method public abstract blacklist unregisterCallback(Lcom/android/internal/telephony/configupdate/ConfigProviderAdaptor$Callback;)V
    .param p1    # Lcom/android/internal/telephony/configupdate/ConfigProviderAdaptor$Callback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
.end method
