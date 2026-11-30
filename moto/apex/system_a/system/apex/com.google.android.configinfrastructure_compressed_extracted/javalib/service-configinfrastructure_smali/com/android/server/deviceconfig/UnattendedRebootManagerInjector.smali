.class interface abstract Lcom/android/server/deviceconfig/UnattendedRebootManagerInjector;
.super Ljava/lang/Object;
.source "UnattendedRebootManagerInjector.java"


# virtual methods
.method public abstract cancelPrepareForUnattendedRebootFallbackAlarm(Landroid/content/Context;)V
.end method

.method public abstract elapsedRealtime()J
.end method

.method public abstract isPreparedForUnattendedUpdate(Landroid/content/Context;)Z
.end method

.method public abstract now()J
.end method

.method public abstract prepareForUnattendedUpdate(Landroid/content/Context;Ljava/lang/String;Landroid/content/IntentSender;)V
.end method

.method public abstract rebootAndApply(Landroid/content/Context;Ljava/lang/String;Z)I
.end method

.method public abstract regularReboot(Landroid/content/Context;)V
.end method

.method public abstract requiresChargingForReboot(Landroid/content/Context;)Z
.end method

.method public abstract setRebootAlarm(Landroid/content/Context;J)V
.end method

.method public abstract triggerRebootOnNetworkAvailable(Landroid/content/Context;)V
.end method

.method public abstract zoneId()Ljava/time/ZoneId;
.end method
