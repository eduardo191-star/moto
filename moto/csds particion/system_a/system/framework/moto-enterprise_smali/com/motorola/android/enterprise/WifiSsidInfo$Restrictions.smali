.class public interface abstract annotation Lcom/motorola/android/enterprise/WifiSsidInfo$Restrictions;
.super Ljava/lang/Object;
.source "WifiSsidInfo.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/android/enterprise/WifiSsidInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "Restrictions"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final WIFI_RESTRICTION_ALLOWLIST_ACTIVATED:I = 0x1

.field public static final WIFI_RESTRICTION_BLOCKLIST_ACTIVATED:I = 0x2

.field public static final WIFI_RESTRICTION_DEACTIVATED:I
