.class interface abstract annotation Landroid/net/http/internal/org/chromium/base/PowerMonitor$SystemHealthManagerError;
.super Ljava/lang/Object;
.source "PowerMonitor.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/base/PowerMonitor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2608
    name = "SystemHealthManagerError"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final blacklist COUNT:I = 0x3

.field public static final blacklist GET_POWER_MONITOR_READINGS_INTERRUPTED:I = 0x1

.field public static final blacklist GET_POWER_MONITOR_READINGS_TIMEOUT:I = 0x2

.field public static final blacklist NO_POWER_MONITORS:I
