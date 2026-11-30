.class public interface abstract annotation Lcom/motorola/android/enterprise/FirewallInfo$FirewallFilterType;
.super Ljava/lang/Object;
.source "FirewallInfo.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/android/enterprise/FirewallInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "FirewallFilterType"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final ALLOWLIST:I = 0x2

.field public static final BLOCKLIST:I = 0x1

.field public static final DEACTIVATED:I
