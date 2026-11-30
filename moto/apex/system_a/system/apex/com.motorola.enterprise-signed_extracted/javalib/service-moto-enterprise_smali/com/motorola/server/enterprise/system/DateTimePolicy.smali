.class public Lcom/motorola/server/enterprise/system/DateTimePolicy;
.super Ljava/lang/Object;
.source "DateTimePolicy.java"


# static fields
.field private static final DEFAULT:Ljava/lang/String;


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/motorola/server/enterprise/system/DateTimePolicy;->mContext:Landroid/content/Context;

    return-void
.end method

.method private notifyTimeUpdate(ILandroid/os/UserHandle;)V
    .registers 5

    .line 87
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.TIME_SET"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x1000000

    .line 88
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 89
    const-string v1, "android.intent.extra.TIME_PREF_24_HOUR_FORMAT"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 90
    iget-object p1, p0, Lcom/motorola/server/enterprise/system/DateTimePolicy;->mContext:Landroid/content/Context;

    invoke-virtual {p1, v0, p2}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 91
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getEnterprisePolicyChangeNotifier()Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeNotifier;

    move-result-object p1

    iget-object p0, p0, Lcom/motorola/server/enterprise/system/DateTimePolicy;->mContext:Landroid/content/Context;

    .line 92
    invoke-interface {p1, p0, p2}, Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeNotifier;->notifyWithPrivilegeAsUser(Landroid/content/Context;Landroid/os/UserHandle;)V

    return-void
.end method

.method private setTimeFormatAndNotify(Ljava/lang/String;I)Z
    .registers 10

    .line 74
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/DateTimePolicy;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/os/UserManager;->get(Landroid/content/Context;)Landroid/os/UserManager;

    move-result-object v0

    const/4 v1, 0x1

    .line 75
    invoke-virtual {v0, v1}, Landroid/os/UserManager;->getUserHandles(Z)Ljava/util/List;

    move-result-object v0

    .line 77
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v2, v1

    :goto_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_37

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/UserHandle;

    .line 78
    iget-object v4, p0, Lcom/motorola/server/enterprise/system/DateTimePolicy;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    .line 79
    invoke-virtual {v3}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v5

    .line 78
    const-string v6, "time_12_24"

    invoke-static {v4, v6, p1, v5}, Landroid/provider/Settings$System;->putStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v4

    if-eqz v2, :cond_32

    if-eqz v4, :cond_32

    move v2, v1

    goto :goto_33

    :cond_32
    const/4 v2, 0x0

    .line 81
    :goto_33
    invoke-direct {p0, p2, v3}, Lcom/motorola/server/enterprise/system/DateTimePolicy;->notifyTimeUpdate(ILandroid/os/UserHandle;)V

    goto :goto_10

    :cond_37
    return v2
.end method


# virtual methods
.method public setTimeFormat(I)Z
    .registers 5

    const/4 v0, 0x2

    if-eqz p1, :cond_1c

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq p1, v2, :cond_15

    if-eq p1, v0, :cond_e

    const/4 p0, 0x3

    if-eq p1, p0, :cond_d

    return v1

    :cond_d
    return v2

    .line 66
    :cond_e
    const-string p1, "24"

    invoke-direct {p0, p1, v2}, Lcom/motorola/server/enterprise/system/DateTimePolicy;->setTimeFormatAndNotify(Ljava/lang/String;I)Z

    move-result p0

    return p0

    .line 64
    :cond_15
    const-string p1, "12"

    invoke-direct {p0, p1, v1}, Lcom/motorola/server/enterprise/system/DateTimePolicy;->setTimeFormatAndNotify(Ljava/lang/String;I)Z

    move-result p0

    return p0

    .line 62
    :cond_1c
    sget-object p1, Lcom/motorola/server/enterprise/system/DateTimePolicy;->DEFAULT:Ljava/lang/String;

    invoke-direct {p0, p1, v0}, Lcom/motorola/server/enterprise/system/DateTimePolicy;->setTimeFormatAndNotify(Ljava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method public setTimeFormat(ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z
    .registers 4

    if-ltz p1, :cond_f

    const/4 v0, 0x3

    if-gt p1, v0, :cond_f

    .line 52
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/DateTimePolicy;->setTimeFormat(I)Z

    move-result p0

    if-eqz p0, :cond_e

    .line 54
    invoke-virtual {p2, p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setTimeFormat(I)V

    :cond_e
    return p0

    .line 50
    :cond_f
    new-instance p0, Ljava/security/InvalidParameterException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Invalid time format: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setTimeZone(Ljava/lang/String;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 6

    if-eqz p1, :cond_31

    .line 36
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_31

    .line 39
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/DateTimePolicy;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "auto_time_zone"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_29

    .line 43
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/DateTimePolicy;->mContext:Landroid/content/Context;

    const-class v0, Landroid/app/AlarmManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/AlarmManager;

    .line 44
    invoke-virtual {p0, p1}, Landroid/app/AlarmManager;->setTimeZone(Ljava/lang/String;)V

    .line 45
    invoke-virtual {p2, p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setTimeZone(Ljava/lang/String;)V

    return-void

    .line 40
    :cond_29
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "AutoDateAndTimeZone is on"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 37
    :cond_31
    new-instance p0, Ljava/security/InvalidParameterException;

    const-string p1, "Time zone empty or null"

    invoke-direct {p0, p1}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
