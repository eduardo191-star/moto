.class public interface abstract Lcom/android/server/am/ITnAutoStartManager;
.super Ljava/lang/Object;
.source "ITnAutoStartManager.java"


# virtual methods
.method public abstract suppressStartFromBroadcast(Ljava/lang/String;IILandroid/content/Intent;Landroid/content/pm/ResolveInfo;)Z
.end method

.method public abstract suppressStartFromProvider(Lcom/android/server/am/ProcessRecord;Ljava/lang/String;ILandroid/content/pm/ProviderInfo;)Z
.end method

.method public abstract suppressStartFromStartService(Lcom/android/server/am/ProcessRecord;Ljava/lang/String;IILcom/android/server/am/ServiceRecord;Landroid/content/Intent;)Z
.end method
