.class public interface abstract Landroid/widget/RemoteViewsService$RemoteViewsFactory;
.super Ljava/lang/Object;
.source "RemoteViewsService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/widget/RemoteViewsService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "RemoteViewsFactory"
.end annotation


# virtual methods
.method public abstract whitelist getCount()I
.end method

.method public abstract whitelist getItemId(I)J
.end method

.method public abstract whitelist getLoadingView()Landroid/widget/RemoteViews;
.end method

.method public blacklist getRemoteCollectionItems(I)Landroid/widget/RemoteViews$RemoteCollectionItems;
    .registers 12
    .param p1, "capSize"    # I

    .line 132
    new-instance v0, Landroid/widget/RemoteViews$RemoteCollectionItems$Builder;

    invoke-direct {v0}, Landroid/widget/RemoteViews$RemoteCollectionItems$Builder;-><init>()V

    .line 133
    invoke-virtual {v0}, Landroid/widget/RemoteViews$RemoteCollectionItems$Builder;->build()Landroid/widget/RemoteViews$RemoteCollectionItems;

    move-result-object v0

    .line 134
    .local v0, "items":Landroid/widget/RemoteViews$RemoteCollectionItems;
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 136
    .local v1, "capSizeTestParcel":Landroid/os/Parcel;
    invoke-virtual {v1}, Landroid/os/Parcel;->allowSquashing()Z

    move-result v2

    .line 139
    .local v2, "prevAllowSquashing":Z
    :try_start_11
    new-instance v3, Landroid/widget/RemoteViews$RemoteCollectionItems$Builder;

    invoke-direct {v3}, Landroid/widget/RemoteViews$RemoteCollectionItems$Builder;-><init>()V

    .line 141
    .local v3, "itemsBuilder":Landroid/widget/RemoteViews$RemoteCollectionItems$Builder;
    invoke-interface {p0}, Landroid/widget/RemoteViewsService$RemoteViewsFactory;->onDataSetChanged()V

    .line 143
    invoke-interface {p0}, Landroid/widget/RemoteViewsService$RemoteViewsFactory;->hasStableIds()Z

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/RemoteViews$RemoteCollectionItems$Builder;->setHasStableIds(Z)Landroid/widget/RemoteViews$RemoteCollectionItems$Builder;

    .line 144
    invoke-interface {p0}, Landroid/widget/RemoteViewsService$RemoteViewsFactory;->getCount()I

    move-result v4

    .line 146
    .local v4, "numOfEntries":I
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_25
    if-ge v5, v4, :cond_41

    .line 147
    invoke-interface {p0, v5}, Landroid/widget/RemoteViewsService$RemoteViewsFactory;->getItemId(I)J

    move-result-wide v6

    .line 148
    .local v6, "currentItemId":J
    invoke-interface {p0, v5}, Landroid/widget/RemoteViewsService$RemoteViewsFactory;->getViewAt(I)Landroid/widget/RemoteViews;

    move-result-object v8

    .line 149
    .local v8, "currentView":Landroid/widget/RemoteViews;
    const/4 v9, 0x0

    invoke-virtual {v8, v1, v9}, Landroid/widget/RemoteViews;->writeToParcel(Landroid/os/Parcel;I)V

    .line 150
    invoke-virtual {v1}, Landroid/os/Parcel;->dataSize()I

    move-result v9

    if-le v9, p1, :cond_3a

    .line 151
    goto :goto_41

    .line 153
    :cond_3a
    invoke-virtual {v3, v6, v7, v8}, Landroid/widget/RemoteViews$RemoteCollectionItems$Builder;->addItem(JLandroid/widget/RemoteViews;)Landroid/widget/RemoteViews$RemoteCollectionItems$Builder;

    .line 146
    nop

    .end local v6    # "currentItemId":J
    .end local v8    # "currentView":Landroid/widget/RemoteViews;
    add-int/lit8 v5, v5, 0x1

    goto :goto_25

    .line 156
    .end local v5    # "i":I
    :cond_41
    :goto_41
    invoke-virtual {v3}, Landroid/widget/RemoteViews$RemoteCollectionItems$Builder;->build()Landroid/widget/RemoteViews$RemoteCollectionItems;

    move-result-object v5
    :try_end_45
    .catchall {:try_start_11 .. :try_end_45} :catchall_4e

    move-object v0, v5

    .line 158
    .end local v3    # "itemsBuilder":Landroid/widget/RemoteViews$RemoteCollectionItems$Builder;
    .end local v4    # "numOfEntries":I
    invoke-virtual {v1, v2}, Landroid/os/Parcel;->restoreAllowSquashing(Z)V

    .line 160
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 161
    nop

    .line 162
    return-object v0

    .line 158
    :catchall_4e
    move-exception v3

    invoke-virtual {v1, v2}, Landroid/os/Parcel;->restoreAllowSquashing(Z)V

    .line 160
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 161
    throw v3
.end method

.method public abstract whitelist getViewAt(I)Landroid/widget/RemoteViews;
.end method

.method public abstract whitelist getViewTypeCount()I
.end method

.method public abstract whitelist hasStableIds()Z
.end method

.method public abstract whitelist onCreate()V
.end method

.method public abstract whitelist onDataSetChanged()V
.end method

.method public abstract whitelist onDestroy()V
.end method
