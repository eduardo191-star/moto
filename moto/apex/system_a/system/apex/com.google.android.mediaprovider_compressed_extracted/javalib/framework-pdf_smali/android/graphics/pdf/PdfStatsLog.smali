.class public final Landroid/graphics/pdf/PdfStatsLog;
.super Ljava/lang/Object;
.source "PdfStatsLog.java"


# static fields
.field public static final blacklist ANNOTATION_ID_DEFAULT_STATE:B = 0x6t

.field public static final blacklist ANNOTATION_ID_EXCLUSIVE_STATE:B = 0x4t

.field public static final blacklist ANNOTATION_ID_IS_UID:B = 0x1t

.field public static final blacklist ANNOTATION_ID_PRIMARY_FIELD:B = 0x3t

.field public static final blacklist ANNOTATION_ID_PRIMARY_FIELD_FIRST_UID:B = 0x5t

.field public static final blacklist ANNOTATION_ID_STATE_NESTED:B = 0x8t

.field public static final blacklist ANNOTATION_ID_TRIGGER_STATE_RESET:B = 0x7t

.field public static final blacklist ANNOTATION_ID_TRUNCATE_TIMESTAMP:B = 0x2t

.field public static final blacklist BACKUP_SETUP_STATUS_REPORTED:I = 0x311

.field public static final blacklist BACKUP_SETUP_STATUS_REPORTED__STATUS__ATTEMPTED:I = 0x1

.field public static final blacklist BACKUP_SETUP_STATUS_REPORTED__STATUS__FAILURE:I = 0x3

.field public static final blacklist BACKUP_SETUP_STATUS_REPORTED__STATUS__SUCCESS:I = 0x2

.field public static final blacklist BACKUP_SETUP_STATUS_REPORTED__STATUS__UNKNOWN:I = 0x0

.field public static final blacklist BACKUP_SETUP_STATUS_REPORTED__VOLUME__EXTERNAL_PRIMARY:I = 0x2

.field public static final blacklist BACKUP_SETUP_STATUS_REPORTED__VOLUME__INTERNAL:I = 0x1

.field public static final blacklist BACKUP_SETUP_STATUS_REPORTED__VOLUME__PUBLIC:I = 0x3

.field public static final blacklist BACKUP_SETUP_STATUS_REPORTED__VOLUME__UNKNOWN_VOLUME:I = 0x0

.field public static final blacklist DEVICE_STORAGE_STATE_PER_UID_REPORTED:I = 0x45b

.field public static final blacklist DEVICE_STORAGE_STATE_REPORTED:I = 0x45a

.field public static final blacklist EMBEDDED_PHOTOPICKER_INFO_REPORTED:I = 0x383

.field public static final blacklist FILE_ACCESS_ATTRIBUTES_QUERY_REPORTED:I = 0x425

.field public static final blacklist GENERAL_EXTERNAL_STORAGE_ACCESS_STATS:I = 0x2765

.field public static final blacklist MEDIA_CONTENT_DELETED:I = 0xea

.field public static final blacklist MEDIA_CONTENT_DELETED__VOLUME_TYPE__EXTERNAL_OTHER:I = 0x3

.field public static final blacklist MEDIA_CONTENT_DELETED__VOLUME_TYPE__EXTERNAL_PRIMARY:I = 0x2

.field public static final blacklist MEDIA_CONTENT_DELETED__VOLUME_TYPE__INTERNAL:I = 0x1

.field public static final blacklist MEDIA_CONTENT_DELETED__VOLUME_TYPE__UNKNOWN:I = 0x0

.field public static final blacklist MEDIA_METADATA_EXTRACTION_REPORTED:I = 0x42a

.field public static final blacklist MEDIA_PROVIDER_DATABASE_ROLLBACK_REPORTED:I = 0x310

.field public static final blacklist MEDIA_PROVIDER_DATABASE_ROLLBACK_REPORTED__DATABASE_NAME__EXTERNAL:I = 0x2

.field public static final blacklist MEDIA_PROVIDER_DATABASE_ROLLBACK_REPORTED__DATABASE_NAME__INTERNAL:I = 0x1

.field public static final blacklist MEDIA_PROVIDER_DATABASE_ROLLBACK_REPORTED__DATABASE_NAME__UNKNOWN:I = 0x0

.field public static final blacklist MEDIA_PROVIDER_IDLE_MAINTENANCE_FINISHED:I = 0xed

.field public static final blacklist MEDIA_PROVIDER_IDLE_MAINTENANCE_FINISHED__VOLUME_TYPE__EXTERNAL_OTHER:I = 0x3

.field public static final blacklist MEDIA_PROVIDER_IDLE_MAINTENANCE_FINISHED__VOLUME_TYPE__EXTERNAL_PRIMARY:I = 0x2

.field public static final blacklist MEDIA_PROVIDER_IDLE_MAINTENANCE_FINISHED__VOLUME_TYPE__INTERNAL:I = 0x1

.field public static final blacklist MEDIA_PROVIDER_IDLE_MAINTENANCE_FINISHED__VOLUME_TYPE__UNKNOWN:I = 0x0

.field public static final blacklist MEDIA_PROVIDER_OP_REPORTED:I = 0x458

.field public static final blacklist MEDIA_PROVIDER_OP_REPORTED__OP_TYPE__APPLY_BATCH:I = 0xa

.field public static final blacklist MEDIA_PROVIDER_OP_REPORTED__OP_TYPE__ATTACH_VOLUME:I = 0xb

.field public static final blacklist MEDIA_PROVIDER_OP_REPORTED__OP_TYPE__BULK_INSERT:I = 0x2

.field public static final blacklist MEDIA_PROVIDER_OP_REPORTED__OP_TYPE__BULK_UPDATE_OEM_METADATA_CALL:I = 0x22

.field public static final blacklist MEDIA_PROVIDER_OP_REPORTED__OP_TYPE__CREATE_DELETE_REQUEST_CALL:I = 0x1e

.field public static final blacklist MEDIA_PROVIDER_OP_REPORTED__OP_TYPE__CREATE_FAVORITE_REQUEST_CALL:I = 0x1c

.field public static final blacklist MEDIA_PROVIDER_OP_REPORTED__OP_TYPE__CREATE_TRASH_REQUEST_CALL:I = 0x1d

.field public static final blacklist MEDIA_PROVIDER_OP_REPORTED__OP_TYPE__CREATE_WRITE_REQUEST_CALL:I = 0x1b

.field public static final blacklist MEDIA_PROVIDER_OP_REPORTED__OP_TYPE__DELETE:I = 0x4

.field public static final blacklist MEDIA_PROVIDER_OP_REPORTED__OP_TYPE__DETACH_VOLUME:I = 0xc

.field public static final blacklist MEDIA_PROVIDER_OP_REPORTED__OP_TYPE__GET_DOCUMENT_URI_CALL:I = 0x17

.field public static final blacklist MEDIA_PROVIDER_OP_REPORTED__OP_TYPE__GET_GENERATION_CALL:I = 0x16

.field public static final blacklist MEDIA_PROVIDER_OP_REPORTED__OP_TYPE__GET_MEDIA_URI_CALL:I = 0x18

.field public static final blacklist MEDIA_PROVIDER_OP_REPORTED__OP_TYPE__GET_REDACTED_MEDIA_URI_CALL:I = 0x19

.field public static final blacklist MEDIA_PROVIDER_OP_REPORTED__OP_TYPE__GET_REDACTED_MEDIA_URI_LIST_CALL:I = 0x1a

.field public static final blacklist MEDIA_PROVIDER_OP_REPORTED__OP_TYPE__GET_VERSION_CALL:I = 0x15

.field public static final blacklist MEDIA_PROVIDER_OP_REPORTED__OP_TYPE__INSERT:I = 0x3

.field public static final blacklist MEDIA_PROVIDER_OP_REPORTED__OP_TYPE__MARK_MEDIA_AS_FAVORITE:I = 0x1f

.field public static final blacklist MEDIA_PROVIDER_OP_REPORTED__OP_TYPE__MEDIA_PROVIDER_OP_UNSPECIFIED:I = 0x0

.field public static final blacklist MEDIA_PROVIDER_OP_REPORTED__OP_TYPE__ON_CREATE:I = 0x1

.field public static final blacklist MEDIA_PROVIDER_OP_REPORTED__OP_TYPE__OPEN_ASSET_FILE_ASYNC:I = 0x9

.field public static final blacklist MEDIA_PROVIDER_OP_REPORTED__OP_TYPE__OPEN_FILE:I = 0x6

.field public static final blacklist MEDIA_PROVIDER_OP_REPORTED__OP_TYPE__OPEN_FILE_ASYNC:I = 0x8

.field public static final blacklist MEDIA_PROVIDER_OP_REPORTED__OP_TYPE__OPEN_TYPED_ASSET_FILE:I = 0x7

.field public static final blacklist MEDIA_PROVIDER_OP_REPORTED__OP_TYPE__PICKER_TRANSCODE_CALL:I = 0x20

.field public static final blacklist MEDIA_PROVIDER_OP_REPORTED__OP_TYPE__RESOLVE_PLAYLIST_MEMBERS_CALL:I = 0x14

.field public static final blacklist MEDIA_PROVIDER_OP_REPORTED__OP_TYPE__SYNC_PROVIDERS_CALL:I = 0x21

.field public static final blacklist MEDIA_PROVIDER_OP_REPORTED__OP_TYPE__UPDATE:I = 0x5

.field public static final blacklist MEDIA_PROVIDER_OP_REPORTED__URI_TYPE__URI_MEDIA:I = 0x1

.field public static final blacklist MEDIA_PROVIDER_OP_REPORTED__URI_TYPE__URI_MEDIA_DOCUMENT:I = 0x4

.field public static final blacklist MEDIA_PROVIDER_OP_REPORTED__URI_TYPE__URI_MEDIA_PICKER:I = 0x2

.field public static final blacklist MEDIA_PROVIDER_OP_REPORTED__URI_TYPE__URI_MEDIA_REDACTED:I = 0x3

.field public static final blacklist MEDIA_PROVIDER_OP_REPORTED__URI_TYPE__URI_UNSPECIFIED:I = 0x0

.field public static final blacklist MEDIA_PROVIDER_OP_REPORTED__VOLUME__EXTERNAL_OTHER:I = 0x3

.field public static final blacklist MEDIA_PROVIDER_OP_REPORTED__VOLUME__EXTERNAL_PRIMARY:I = 0x2

.field public static final blacklist MEDIA_PROVIDER_OP_REPORTED__VOLUME__INTERNAL:I = 0x1

.field public static final blacklist MEDIA_PROVIDER_OP_REPORTED__VOLUME__UNKNOWN:I = 0x0

.field public static final blacklist MEDIA_PROVIDER_PERMISSION_REQUESTED:I = 0xeb

.field public static final blacklist MEDIA_PROVIDER_PERMISSION_REQUESTED__RESULT__AUTO_DENIED:I = 0x5

.field public static final blacklist MEDIA_PROVIDER_PERMISSION_REQUESTED__RESULT__AUTO_GRANTED:I = 0x2

.field public static final blacklist MEDIA_PROVIDER_PERMISSION_REQUESTED__RESULT__UNKNOWN:I = 0x0

.field public static final blacklist MEDIA_PROVIDER_PERMISSION_REQUESTED__RESULT__USER_DENIED:I = 0x3

.field public static final blacklist MEDIA_PROVIDER_PERMISSION_REQUESTED__RESULT__USER_DENIED_WITH_PREJUDICE:I = 0x4

.field public static final blacklist MEDIA_PROVIDER_PERMISSION_REQUESTED__RESULT__USER_GRANTED:I = 0x1

.field public static final blacklist MEDIA_PROVIDER_PERMISSION_REQUESTED__VOLUME_TYPE__EXTERNAL_OTHER:I = 0x3

.field public static final blacklist MEDIA_PROVIDER_PERMISSION_REQUESTED__VOLUME_TYPE__EXTERNAL_PRIMARY:I = 0x2

.field public static final blacklist MEDIA_PROVIDER_PERMISSION_REQUESTED__VOLUME_TYPE__INTERNAL:I = 0x1

.field public static final blacklist MEDIA_PROVIDER_PERMISSION_REQUESTED__VOLUME_TYPE__UNKNOWN:I = 0x0

.field public static final blacklist MEDIA_PROVIDER_SCAN_OCCURRED:I = 0xe9

.field public static final blacklist MEDIA_PROVIDER_SCAN_OCCURRED__REASON__DEMAND:I = 0x2

.field public static final blacklist MEDIA_PROVIDER_SCAN_OCCURRED__REASON__IDLE:I = 0x3

.field public static final blacklist MEDIA_PROVIDER_SCAN_OCCURRED__REASON__MOUNTED:I = 0x1

.field public static final blacklist MEDIA_PROVIDER_SCAN_OCCURRED__REASON__UNKNOWN:I = 0x0

.field public static final blacklist MEDIA_PROVIDER_SCAN_OCCURRED__VOLUME_TYPE__EXTERNAL_OTHER:I = 0x3

.field public static final blacklist MEDIA_PROVIDER_SCAN_OCCURRED__VOLUME_TYPE__EXTERNAL_PRIMARY:I = 0x2

.field public static final blacklist MEDIA_PROVIDER_SCAN_OCCURRED__VOLUME_TYPE__INTERNAL:I = 0x1

.field public static final blacklist MEDIA_PROVIDER_SCAN_OCCURRED__VOLUME_TYPE__UNKNOWN:I = 0x0

.field public static final blacklist MEDIA_PROVIDER_SCHEMA_CHANGED:I = 0xec

.field public static final blacklist MEDIA_PROVIDER_SCHEMA_CHANGED__VOLUME_TYPE__EXTERNAL_OTHER:I = 0x3

.field public static final blacklist MEDIA_PROVIDER_SCHEMA_CHANGED__VOLUME_TYPE__EXTERNAL_PRIMARY:I = 0x2

.field public static final blacklist MEDIA_PROVIDER_SCHEMA_CHANGED__VOLUME_TYPE__INTERNAL:I = 0x1

.field public static final blacklist MEDIA_PROVIDER_SCHEMA_CHANGED__VOLUME_TYPE__UNKNOWN:I = 0x0

.field public static final blacklist MEDIA_PROVIDER_VOLUME_RECOVERY_REPORTED:I = 0x24a

.field public static final blacklist MEDIA_PROVIDER_VOLUME_RECOVERY_REPORTED__STATUS__BACKUP_MISSING:I = 0x2

.field public static final blacklist MEDIA_PROVIDER_VOLUME_RECOVERY_REPORTED__STATUS__FUSE_DAEMON_TIMEOUT:I = 0x4

.field public static final blacklist MEDIA_PROVIDER_VOLUME_RECOVERY_REPORTED__STATUS__GET_BACKUP_DATA_FAILURE:I = 0x5

.field public static final blacklist MEDIA_PROVIDER_VOLUME_RECOVERY_REPORTED__STATUS__OTHER_ERROR:I = 0x6

.field public static final blacklist MEDIA_PROVIDER_VOLUME_RECOVERY_REPORTED__STATUS__STATUS_UNKNOWN:I = 0x0

.field public static final blacklist MEDIA_PROVIDER_VOLUME_RECOVERY_REPORTED__STATUS__SUCCESS:I = 0x1

.field public static final blacklist MEDIA_PROVIDER_VOLUME_RECOVERY_REPORTED__STATUS__VOLUME_NOT_ATTACHED:I = 0x3

.field public static final blacklist MEDIA_PROVIDER_VOLUME_RECOVERY_REPORTED__VOLUME__EXTERNAL_PRIMARY:I = 0x2

.field public static final blacklist MEDIA_PROVIDER_VOLUME_RECOVERY_REPORTED__VOLUME__INTERNAL:I = 0x1

.field public static final blacklist MEDIA_PROVIDER_VOLUME_RECOVERY_REPORTED__VOLUME__PUBLIC:I = 0x3

.field public static final blacklist MEDIA_PROVIDER_VOLUME_RECOVERY_REPORTED__VOLUME__UNKNOWN:I = 0x0

.field public static final blacklist OWNED_PHOTOS_REVOKED_FROM_APP_REPORTED:I = 0x429

.field public static final blacklist PDF_API_USAGE_REPORTED:I = 0x35c

.field public static final blacklist PDF_API_USAGE_REPORTED__API_RESPONSE_STATUS__RESPONSE_FAILURE:I = 0x2

.field public static final blacklist PDF_API_USAGE_REPORTED__API_RESPONSE_STATUS__RESPONSE_SUCCESS:I = 0x1

.field public static final blacklist PDF_API_USAGE_REPORTED__API_RESPONSE_STATUS__RESPONSE_UNKNOWN:I = 0x0

.field public static final blacklist PDF_API_USAGE_REPORTED__API_TYPE__API_TYPE_FREE_TEXT_ANNOTATION:I = 0x5

.field public static final blacklist PDF_API_USAGE_REPORTED__API_TYPE__API_TYPE_HIGHLIGHT_ANNOTATION:I = 0x6

.field public static final blacklist PDF_API_USAGE_REPORTED__API_TYPE__API_TYPE_IMAGE_PAGE_OBJECT:I = 0x3

.field public static final blacklist PDF_API_USAGE_REPORTED__API_TYPE__API_TYPE_PATH_PAGE_OBJECT:I = 0x4

.field public static final blacklist PDF_API_USAGE_REPORTED__API_TYPE__API_TYPE_SELECT_CONTENT:I = 0x1

.field public static final blacklist PDF_API_USAGE_REPORTED__API_TYPE__API_TYPE_STAMP_ANNOTATION:I = 0x7

.field public static final blacklist PDF_API_USAGE_REPORTED__API_TYPE__API_TYPE_TEXT_PAGE_OBJECT:I = 0x2

.field public static final blacklist PDF_API_USAGE_REPORTED__API_TYPE__API_TYPE_UNKNOWN:I = 0x0

.field public static final blacklist PDF_API_USAGE_REPORTED__OPERATION_TYPE__OPERATION_TYPE_ADD:I = 0x1

.field public static final blacklist PDF_API_USAGE_REPORTED__OPERATION_TYPE__OPERATION_TYPE_GET_TOP_PAGE_OBJECT_AT_POS:I = 0x5

.field public static final blacklist PDF_API_USAGE_REPORTED__OPERATION_TYPE__OPERATION_TYPE_LIST:I = 0x4

.field public static final blacklist PDF_API_USAGE_REPORTED__OPERATION_TYPE__OPERATION_TYPE_REMOVE:I = 0x2

.field public static final blacklist PDF_API_USAGE_REPORTED__OPERATION_TYPE__OPERATION_TYPE_UNKNOWN:I = 0x0

.field public static final blacklist PDF_API_USAGE_REPORTED__OPERATION_TYPE__OPERATION_TYPE_UPDATE:I = 0x3

.field public static final blacklist PDF_LOAD_REPORTED:I = 0x35b

.field public static final blacklist PDF_LOAD_REPORTED__LOAD_RESULT__RESULT_ERROR:I = 0x2

.field public static final blacklist PDF_LOAD_REPORTED__LOAD_RESULT__RESULT_LOADED:I = 0x1

.field public static final blacklist PDF_LOAD_REPORTED__LOAD_RESULT__RESULT_UNKNOWN:I = 0x0

.field public static final blacklist PDF_LOAD_REPORTED__LOAD_RESULT__RESULT_WRONG_PASSWORD:I = 0x3

.field public static final blacklist PDF_LOAD_REPORTED__TYPE__LINEARIZED_TYPE:I = 0x1

.field public static final blacklist PDF_LOAD_REPORTED__TYPE__NON_LINEARIZED_TYPE:I = 0x2

.field public static final blacklist PDF_LOAD_REPORTED__TYPE__UNKNOWN_TYPE:I = 0x0

.field public static final blacklist PDF_SEARCH_REPORTED:I = 0x35d

.field public static final blacklist PDF_SEARCH_REPORTED__API_RESPONSE_STATUS__RESPONSE_FAILURE:I = 0x2

.field public static final blacklist PDF_SEARCH_REPORTED__API_RESPONSE_STATUS__RESPONSE_SUCCESS:I = 0x1

.field public static final blacklist PDF_SEARCH_REPORTED__API_RESPONSE_STATUS__RESPONSE_UNKNOWN:I = 0x0

.field public static final blacklist PHOTOPICKER_ALBUM_SYNC_INFO_REPORTED:I = 0x380

.field public static final blacklist PHOTOPICKER_API_INFO_REPORTED:I = 0x377

.field public static final blacklist PHOTOPICKER_API_INFO_REPORTED__MEDIA_FILTER__GIF:I = 0x3

.field public static final blacklist PHOTOPICKER_API_INFO_REPORTED__MEDIA_FILTER__LIVE_PHOTO:I = 0x4

.field public static final blacklist PHOTOPICKER_API_INFO_REPORTED__MEDIA_FILTER__OTHER:I = 0x5

.field public static final blacklist PHOTOPICKER_API_INFO_REPORTED__MEDIA_FILTER__PHOTO:I = 0x0

.field public static final blacklist PHOTOPICKER_API_INFO_REPORTED__MEDIA_FILTER__PHOTO_VIDEO:I = 0x2

.field public static final blacklist PHOTOPICKER_API_INFO_REPORTED__MEDIA_FILTER__UNSET_MEDIA_TYPE:I = 0x6

.field public static final blacklist PHOTOPICKER_API_INFO_REPORTED__MEDIA_FILTER__VIDEO:I = 0x1

.field public static final blacklist PHOTOPICKER_API_INFO_REPORTED__PICKER_INTENT_ACTION__ACTION_GET_CONTENT:I = 0x1

.field public static final blacklist PHOTOPICKER_API_INFO_REPORTED__PICKER_INTENT_ACTION__ACTION_PICK_IMAGES:I = 0x0

.field public static final blacklist PHOTOPICKER_API_INFO_REPORTED__PICKER_INTENT_ACTION__ACTION_USER_SELECT:I = 0x2

.field public static final blacklist PHOTOPICKER_API_INFO_REPORTED__PICKER_INTENT_ACTION__UNSET_PICKER_INTENT_ACTION:I = 0x3

.field public static final blacklist PHOTOPICKER_API_INFO_REPORTED__QUERY_HIGHLIGHT_TYPE__HIGHLIGHT_QUERY_ALBUM:I = 0x2

.field public static final blacklist PHOTOPICKER_API_INFO_REPORTED__QUERY_HIGHLIGHT_TYPE__HIGHLIGHT_QUERY_SEARCH:I = 0x1

.field public static final blacklist PHOTOPICKER_API_INFO_REPORTED__QUERY_HIGHLIGHT_TYPE__HIGHLIGHT_QUERY_UNKNOWN:I = 0x0

.field public static final blacklist PHOTOPICKER_API_INFO_REPORTED__SCREEN_SIZE__COLLAPSED:I = 0x0

.field public static final blacklist PHOTOPICKER_API_INFO_REPORTED__SCREEN_SIZE__EXPANDED:I = 0x1

.field public static final blacklist PHOTOPICKER_API_INFO_REPORTED__SCREEN_SIZE__UNSET_PICKER_SIZE:I = 0x2

.field public static final blacklist PHOTOPICKER_API_INFO_REPORTED__SELECTED_ALBUM__CAMERA:I = 0x1

.field public static final blacklist PHOTOPICKER_API_INFO_REPORTED__SELECTED_ALBUM__DOWNLOADS:I = 0x2

.field public static final blacklist PHOTOPICKER_API_INFO_REPORTED__SELECTED_ALBUM__FAVORITES:I = 0x0

.field public static final blacklist PHOTOPICKER_API_INFO_REPORTED__SELECTED_ALBUM__SCREENSHOTS:I = 0x3

.field public static final blacklist PHOTOPICKER_API_INFO_REPORTED__SELECTED_ALBUM__UNDEFINED_CLOUD:I = 0x6

.field public static final blacklist PHOTOPICKER_API_INFO_REPORTED__SELECTED_ALBUM__UNDEFINED_LOCAL:I = 0x5

.field public static final blacklist PHOTOPICKER_API_INFO_REPORTED__SELECTED_ALBUM__UNSET_SELECTED_ALBUM:I = 0x7

.field public static final blacklist PHOTOPICKER_API_INFO_REPORTED__SELECTED_ALBUM__VIDEOS:I = 0x4

.field public static final blacklist PHOTOPICKER_API_INFO_REPORTED__SELECTED_TAB__ALBUMS:I = 0x1

.field public static final blacklist PHOTOPICKER_API_INFO_REPORTED__SELECTED_TAB__COLLECTIONS:I = 0x2

.field public static final blacklist PHOTOPICKER_API_INFO_REPORTED__SELECTED_TAB__PHOTOS:I = 0x0

.field public static final blacklist PHOTOPICKER_API_INFO_REPORTED__SELECTED_TAB__UNSET_SELECTED_TAB:I = 0x3

.field public static final blacklist PHOTOPICKER_APP_MEDIA_CAPABILITIES_REPORTED:I = 0x413

.field public static final blacklist PHOTOPICKER_APP_MEDIA_CAPABILITIES_REPORTED__SUPPORTED_HDR_TYPES__TYPE_DOLBY_VISION:I = 0x1

.field public static final blacklist PHOTOPICKER_APP_MEDIA_CAPABILITIES_REPORTED__SUPPORTED_HDR_TYPES__TYPE_HDR10:I = 0x2

.field public static final blacklist PHOTOPICKER_APP_MEDIA_CAPABILITIES_REPORTED__SUPPORTED_HDR_TYPES__TYPE_HDR10_PLUS:I = 0x3

.field public static final blacklist PHOTOPICKER_APP_MEDIA_CAPABILITIES_REPORTED__SUPPORTED_HDR_TYPES__TYPE_HLG:I = 0x4

.field public static final blacklist PHOTOPICKER_APP_MEDIA_CAPABILITIES_REPORTED__SUPPORTED_HDR_TYPES__TYPE_UNSPECIFIED:I = 0x0

.field public static final blacklist PHOTOPICKER_APP_MEDIA_CAPABILITIES_REPORTED__UNSUPPORTED_HDR_TYPES__TYPE_DOLBY_VISION:I = 0x1

.field public static final blacklist PHOTOPICKER_APP_MEDIA_CAPABILITIES_REPORTED__UNSUPPORTED_HDR_TYPES__TYPE_HDR10:I = 0x2

.field public static final blacklist PHOTOPICKER_APP_MEDIA_CAPABILITIES_REPORTED__UNSUPPORTED_HDR_TYPES__TYPE_HDR10_PLUS:I = 0x3

.field public static final blacklist PHOTOPICKER_APP_MEDIA_CAPABILITIES_REPORTED__UNSUPPORTED_HDR_TYPES__TYPE_HLG:I = 0x4

.field public static final blacklist PHOTOPICKER_APP_MEDIA_CAPABILITIES_REPORTED__UNSUPPORTED_HDR_TYPES__TYPE_UNSPECIFIED:I = 0x0

.field public static final blacklist PHOTOPICKER_BANNER_INTERACTION_LOGGED:I = 0x37c

.field public static final blacklist PHOTOPICKER_BANNER_INTERACTION_LOGGED__BANNER_TYPE__ACCOUNT_UPDATED:I = 0x1

.field public static final blacklist PHOTOPICKER_BANNER_INTERACTION_LOGGED__BANNER_TYPE__CHOOSE_ACCOUNT:I = 0x2

.field public static final blacklist PHOTOPICKER_BANNER_INTERACTION_LOGGED__BANNER_TYPE__CHOOSE_APP:I = 0x3

.field public static final blacklist PHOTOPICKER_BANNER_INTERACTION_LOGGED__BANNER_TYPE__CLOUD_MEDIA_AVAILABLE:I = 0x0

.field public static final blacklist PHOTOPICKER_BANNER_INTERACTION_LOGGED__BANNER_TYPE__UNSET_BANNER_TYPE:I = 0x4

.field public static final blacklist PHOTOPICKER_BANNER_INTERACTION_LOGGED__USER_BANNER_INTERACTION__CLICK_BANNER:I = 0x2

.field public static final blacklist PHOTOPICKER_BANNER_INTERACTION_LOGGED__USER_BANNER_INTERACTION__CLICK_BANNER_ACTION_BUTTON:I = 0x0

.field public static final blacklist PHOTOPICKER_BANNER_INTERACTION_LOGGED__USER_BANNER_INTERACTION__CLICK_BANNER_DISMISS_BUTTON:I = 0x1

.field public static final blacklist PHOTOPICKER_BANNER_INTERACTION_LOGGED__USER_BANNER_INTERACTION__UNSET_USER_BANNER_INTERACTION:I = 0x3

.field public static final blacklist PHOTOPICKER_MEDIA_GRID_SYNC_INFO_REPORTED:I = 0x37f

.field public static final blacklist PHOTOPICKER_MEDIA_ITEM_STATUS_REPORTED:I = 0x379

.field public static final blacklist PHOTOPICKER_MEDIA_ITEM_STATUS_REPORTED__MEDIA_LOCATION__ALBUM:I = 0x1

.field public static final blacklist PHOTOPICKER_MEDIA_ITEM_STATUS_REPORTED__MEDIA_LOCATION__CATEGORY:I = 0x4

.field public static final blacklist PHOTOPICKER_MEDIA_ITEM_STATUS_REPORTED__MEDIA_LOCATION__GROUP:I = 0x2

.field public static final blacklist PHOTOPICKER_MEDIA_ITEM_STATUS_REPORTED__MEDIA_LOCATION__HIGHLIGHT_GRID:I = 0x6

.field public static final blacklist PHOTOPICKER_MEDIA_ITEM_STATUS_REPORTED__MEDIA_LOCATION__MAIN_GRID:I = 0x0

.field public static final blacklist PHOTOPICKER_MEDIA_ITEM_STATUS_REPORTED__MEDIA_LOCATION__SEARCH_GRID:I = 0x5

.field public static final blacklist PHOTOPICKER_MEDIA_ITEM_STATUS_REPORTED__MEDIA_LOCATION__UNSET_MEDIA_LOCATION:I = 0x3

.field public static final blacklist PHOTOPICKER_MEDIA_ITEM_STATUS_REPORTED__MEDIA_STATUS__SELECTED:I = 0x0

.field public static final blacklist PHOTOPICKER_MEDIA_ITEM_STATUS_REPORTED__MEDIA_STATUS__UNSELECTED:I = 0x1

.field public static final blacklist PHOTOPICKER_MEDIA_ITEM_STATUS_REPORTED__MEDIA_STATUS__UNSET_MEDIA_STATUS:I = 0x2

.field public static final blacklist PHOTOPICKER_MEDIA_ITEM_STATUS_REPORTED__MEDIA_TYPE__GIF:I = 0x3

.field public static final blacklist PHOTOPICKER_MEDIA_ITEM_STATUS_REPORTED__MEDIA_TYPE__LIVE_PHOTO:I = 0x4

.field public static final blacklist PHOTOPICKER_MEDIA_ITEM_STATUS_REPORTED__MEDIA_TYPE__OTHER:I = 0x5

.field public static final blacklist PHOTOPICKER_MEDIA_ITEM_STATUS_REPORTED__MEDIA_TYPE__PHOTO:I = 0x0

.field public static final blacklist PHOTOPICKER_MEDIA_ITEM_STATUS_REPORTED__MEDIA_TYPE__PHOTO_VIDEO:I = 0x2

.field public static final blacklist PHOTOPICKER_MEDIA_ITEM_STATUS_REPORTED__MEDIA_TYPE__UNSET_MEDIA_TYPE:I = 0x6

.field public static final blacklist PHOTOPICKER_MEDIA_ITEM_STATUS_REPORTED__MEDIA_TYPE__VIDEO:I = 0x1

.field public static final blacklist PHOTOPICKER_MEDIA_ITEM_STATUS_REPORTED__PICKER_SIZE__COLLAPSED:I = 0x0

.field public static final blacklist PHOTOPICKER_MEDIA_ITEM_STATUS_REPORTED__PICKER_SIZE__EXPANDED:I = 0x1

.field public static final blacklist PHOTOPICKER_MEDIA_ITEM_STATUS_REPORTED__PICKER_SIZE__UNSET_PICKER_SIZE:I = 0x2

.field public static final blacklist PHOTOPICKER_MEDIA_ITEM_STATUS_REPORTED__SELECTED_ALBUM__CAMERA:I = 0x1

.field public static final blacklist PHOTOPICKER_MEDIA_ITEM_STATUS_REPORTED__SELECTED_ALBUM__DOWNLOADS:I = 0x2

.field public static final blacklist PHOTOPICKER_MEDIA_ITEM_STATUS_REPORTED__SELECTED_ALBUM__FAVORITES:I = 0x0

.field public static final blacklist PHOTOPICKER_MEDIA_ITEM_STATUS_REPORTED__SELECTED_ALBUM__SCREENSHOTS:I = 0x3

.field public static final blacklist PHOTOPICKER_MEDIA_ITEM_STATUS_REPORTED__SELECTED_ALBUM__UNDEFINED_CLOUD:I = 0x6

.field public static final blacklist PHOTOPICKER_MEDIA_ITEM_STATUS_REPORTED__SELECTED_ALBUM__UNDEFINED_LOCAL:I = 0x5

.field public static final blacklist PHOTOPICKER_MEDIA_ITEM_STATUS_REPORTED__SELECTED_ALBUM__UNSET_SELECTED_ALBUM:I = 0x7

.field public static final blacklist PHOTOPICKER_MEDIA_ITEM_STATUS_REPORTED__SELECTED_ALBUM__VIDEOS:I = 0x4

.field public static final blacklist PHOTOPICKER_MEDIA_LIBRARY_INFO_LOGGED:I = 0x37d

.field public static final blacklist PHOTOPICKER_MENU_INTERACTION_LOGGED:I = 0x37b

.field public static final blacklist PHOTOPICKER_MENU_INTERACTION_LOGGED__MENU_ITEM_SELECTED__BROWSE:I = 0x0

.field public static final blacklist PHOTOPICKER_MENU_INTERACTION_LOGGED__MENU_ITEM_SELECTED__CLOUD_SETTINGS:I = 0x1

.field public static final blacklist PHOTOPICKER_MENU_INTERACTION_LOGGED__MENU_ITEM_SELECTED__UNSET_MENU_ITEM_SELECTED:I = 0x2

.field public static final blacklist PHOTOPICKER_PAGE_INFO_LOGGED:I = 0x37e

.field public static final blacklist PHOTOPICKER_PREVIEW_INFO_LOGGED:I = 0x37a

.field public static final blacklist PHOTOPICKER_PREVIEW_INFO_LOGGED__MEDIA_TYPE__GIF:I = 0x3

.field public static final blacklist PHOTOPICKER_PREVIEW_INFO_LOGGED__MEDIA_TYPE__LIVE_PHOTO:I = 0x4

.field public static final blacklist PHOTOPICKER_PREVIEW_INFO_LOGGED__MEDIA_TYPE__OTHER:I = 0x5

.field public static final blacklist PHOTOPICKER_PREVIEW_INFO_LOGGED__MEDIA_TYPE__PHOTO:I = 0x0

.field public static final blacklist PHOTOPICKER_PREVIEW_INFO_LOGGED__MEDIA_TYPE__PHOTO_VIDEO:I = 0x2

.field public static final blacklist PHOTOPICKER_PREVIEW_INFO_LOGGED__MEDIA_TYPE__UNSET_MEDIA_TYPE:I = 0x6

.field public static final blacklist PHOTOPICKER_PREVIEW_INFO_LOGGED__MEDIA_TYPE__VIDEO:I = 0x1

.field public static final blacklist PHOTOPICKER_PREVIEW_INFO_LOGGED__PREVIEW_MODE_ENTRY__LONG_PRESS:I = 0x1

.field public static final blacklist PHOTOPICKER_PREVIEW_INFO_LOGGED__PREVIEW_MODE_ENTRY__UNSET_PREVIEW_MODE_ENTRY:I = 0x2

.field public static final blacklist PHOTOPICKER_PREVIEW_INFO_LOGGED__PREVIEW_MODE_ENTRY__VIEW_SELECTED:I = 0x0

.field public static final blacklist PHOTOPICKER_PREVIEW_INFO_LOGGED__VIDEO_INTERACTIONS__MUTE:I = 0x2

.field public static final blacklist PHOTOPICKER_PREVIEW_INFO_LOGGED__VIDEO_INTERACTIONS__PAUSE:I = 0x1

.field public static final blacklist PHOTOPICKER_PREVIEW_INFO_LOGGED__VIDEO_INTERACTIONS__PLAY:I = 0x0

.field public static final blacklist PHOTOPICKER_PREVIEW_INFO_LOGGED__VIDEO_INTERACTIONS__UNSET_VIDEO_PLAYBACK_INTERACTION:I = 0x3

.field public static final blacklist PHOTOPICKER_SEARCH_BAR_DISPLAYED:I = 0x46a

.field public static final blacklist PHOTOPICKER_SEARCH_BAR_DISPLAYED__SEARCH_BAR_STATE__SEARCH_STATE_DISABLED:I = 0x3

.field public static final blacklist PHOTOPICKER_SEARCH_BAR_DISPLAYED__SEARCH_BAR_STATE__SEARCH_STATE_ENABLED:I = 0x1

.field public static final blacklist PHOTOPICKER_SEARCH_BAR_DISPLAYED__SEARCH_BAR_STATE__SEARCH_STATE_ENABLED_IN_OTHER_PROFILES:I = 0x2

.field public static final blacklist PHOTOPICKER_SEARCH_BAR_DISPLAYED__SEARCH_BAR_STATE__SEARCH_STATE_UNKNOWN:I = 0x0

.field public static final blacklist PHOTOPICKER_SEARCH_INFO_REPORTED:I = 0x381

.field public static final blacklist PHOTOPICKER_SEARCH_INFO_REPORTED__SEARCH_METHOD__CATEGORY_SEARCH:I = 0x4

.field public static final blacklist PHOTOPICKER_SEARCH_INFO_REPORTED__SEARCH_METHOD__COLLECTION:I = 0x1

.field public static final blacklist PHOTOPICKER_SEARCH_INFO_REPORTED__SEARCH_METHOD__SEARCH_QUERY:I = 0x0

.field public static final blacklist PHOTOPICKER_SEARCH_INFO_REPORTED__SEARCH_METHOD__SUGGESTED_SEARCHES:I = 0x2

.field public static final blacklist PHOTOPICKER_SEARCH_INFO_REPORTED__SEARCH_METHOD__UNSET_SEARCH_METHOD:I = 0x3

.field public static final blacklist PHOTOPICKER_SESSION_INFO_REPORTED:I = 0x376

.field public static final blacklist PHOTOPICKER_SESSION_INFO_REPORTED__PICKER_CLOSE_METHOD__BACK_BUTTON:I = 0x2

.field public static final blacklist PHOTOPICKER_SESSION_INFO_REPORTED__PICKER_CLOSE_METHOD__CROSS_BUTTON:I = 0x1

.field public static final blacklist PHOTOPICKER_SESSION_INFO_REPORTED__PICKER_CLOSE_METHOD__PICKER_SELECTION_CONFIRMED:I = 0x3

.field public static final blacklist PHOTOPICKER_SESSION_INFO_REPORTED__PICKER_CLOSE_METHOD__SWIPE_DOWN:I = 0x0

.field public static final blacklist PHOTOPICKER_SESSION_INFO_REPORTED__PICKER_CLOSE_METHOD__UNSET_PICKER_CLOSE_METHOD:I = 0x4

.field public static final blacklist PHOTOPICKER_SESSION_INFO_REPORTED__PICKER_MODE__EMBEDDED_PICKER:I = 0x1

.field public static final blacklist PHOTOPICKER_SESSION_INFO_REPORTED__PICKER_MODE__PERMISSION_MODE_PICKER:I = 0x2

.field public static final blacklist PHOTOPICKER_SESSION_INFO_REPORTED__PICKER_MODE__REGULAR_PICKER:I = 0x0

.field public static final blacklist PHOTOPICKER_SESSION_INFO_REPORTED__PICKER_MODE__UNSET_PICKER_MODE:I = 0x3

.field public static final blacklist PHOTOPICKER_SESSION_INFO_REPORTED__PICKER_PERMITTED_SELECTION__MULTIPLE:I = 0x1

.field public static final blacklist PHOTOPICKER_SESSION_INFO_REPORTED__PICKER_PERMITTED_SELECTION__SINGLE:I = 0x0

.field public static final blacklist PHOTOPICKER_SESSION_INFO_REPORTED__PICKER_PERMITTED_SELECTION__UNSET_PICKER_PERMITTED_SELECTION:I = 0x2

.field public static final blacklist PHOTOPICKER_SESSION_INFO_REPORTED__PICKER_STATUS__CANCELED:I = 0x1

.field public static final blacklist PHOTOPICKER_SESSION_INFO_REPORTED__PICKER_STATUS__CONFIRMED:I = 0x2

.field public static final blacklist PHOTOPICKER_SESSION_INFO_REPORTED__PICKER_STATUS__OPENED:I = 0x0

.field public static final blacklist PHOTOPICKER_SESSION_INFO_REPORTED__PICKER_STATUS__UNSET_PICKER_STATUS:I = 0x3

.field public static final blacklist PHOTOPICKER_SESSION_INFO_REPORTED__USER_PROFILE__PERSONAL:I = 0x1

.field public static final blacklist PHOTOPICKER_SESSION_INFO_REPORTED__USER_PROFILE__PRIVATE_SPACE:I = 0x2

.field public static final blacklist PHOTOPICKER_SESSION_INFO_REPORTED__USER_PROFILE__UNKNOWN:I = 0x3

.field public static final blacklist PHOTOPICKER_SESSION_INFO_REPORTED__USER_PROFILE__UNSET_USER_PROFILE:I = 0x4

.field public static final blacklist PHOTOPICKER_SESSION_INFO_REPORTED__USER_PROFILE__WORK:I = 0x0

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__ACTION_BAR_HOME_BUTTON_CLICK:I = 0xc

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__ALBUM_CAMERA_OPEN:I = 0x11

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__ALBUM_DOWNLOADS_OPEN:I = 0x12

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__ALBUM_FAVOURITES_OPEN:I = 0x10

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__ALBUM_FROM_CLOUD_OPEN:I = 0x15

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__ALBUM_SCREENSHOTS_OPEN:I = 0x13

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__ALBUM_VIDEOS_OPEM:I = 0x14

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__CATEGORIES_MEDIA_SETS_OPEN:I = 0x26

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__CATEGORIES_PEOPLEPET_OPEN:I = 0x25

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__COLLAPSE_PICKER:I = 0xa

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__CREATE_SURFACE_CONTROLLER_END:I = 0x1a

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__CREATE_SURFACE_CONTROLLER_START:I = 0x19

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__ENTER_PICKER_PREVIEW_MODE:I = 0x1

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__ENTER_PICKER_SEARCH:I = 0x20

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__EXPAND_PICKER:I = 0x9

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__MAIN_GRID_OPEN:I = 0xf

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__PICKER_ALBUMS_INTERACTION:I = 0x5

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__PICKER_BACK_GESTURE_CLICK:I = 0xd

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__PICKER_BROWSE_DOCUMENTS_UI:I = 0x1f

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__PICKER_CATEGORIES_INTERACTION:I = 0x24

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__PICKER_CLICK_ADD_BUTTON:I = 0x6

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__PICKER_CLICK_VIEW_SELECTED:I = 0x7

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__PICKER_LONG_SELECT_MEDIA_ITEM:I = 0x8

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__PICKER_MAIN_GRID_INTERACTION:I = 0x4

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__PICKER_MENU_CLICK:I = 0xe

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__PICKER_MENU_CLICKED:I = 0x0

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__PICKER_PRELOADING_CANCELLED:I = 0x1e

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__PICKER_PRELOADING_FAILED:I = 0x1d

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__PICKER_PRELOADING_FINISHED:I = 0x1c

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__PICKER_PRELOADING_START:I = 0x1b

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__PICKER_SEARCH_BAR_STATE:I = 0x36

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__PICKER_SEARCH_SUGGESTION_TIMEOUT:I = 0x37

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__PICKER_SELECT_HSR_RESULT:I = 0x33

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__PICKER_SELECT_HSR_SEE_ALL:I = 0x34

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__PICKER_SELECT_HSR_SUGGESTION_CHIP:I = 0x35

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__PICKER_TRANSCODING_FAILED:I = 0x2f

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__PICKER_TRANSCODING_FINISHED:I = 0x2e

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__PICKER_TRANSCODING_STARTED:I = 0x2d

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__PROFILE_SWITCH_BUTTON_CLICK:I = 0xb

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__SELECT_SEARCH_CATEGORY:I = 0x21

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__SELECT_SEARCH_RESULT:I = 0x23

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__SWITCH_PICKER_TAB:I = 0x2

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__SWITCH_USER_PROFILE:I = 0x3

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__UI_LOADED_ALBUMS:I = 0x17

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__UI_LOADED_ALBUM_CONTENTS:I = 0x18

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__UI_LOADED_CATEGORIES_AND_ALBUMS:I = 0x27

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__UI_LOADED_EMPTY_STATE:I = 0x2c

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__UI_LOADED_HSR_RESULTS:I = 0x31

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__UI_LOADED_HSR_TIMEOUT:I = 0x32

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__UI_LOADED_MEDIA_SETS:I = 0x28

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__UI_LOADED_MEDIA_SETS_CONTENTS:I = 0x29

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__UI_LOADED_PHOTOS:I = 0x16

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__UI_LOADED_SEARCH_RESULTS:I = 0x2b

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__UI_LOADED_SEARCH_RESULT_TIMEOUT:I = 0x30

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__UI_LOADED_SEARCH_SUGGESTIONS:I = 0x2a

.field public static final blacklist PHOTOPICKER_UIEVENT_LOGGED__UI_EVENT__UNSET_UI_EVENT:I = 0x22

.field public static final blacklist PHOTOPICKER_UI_EVENT_LOGGED:I = 0x378

.field public static final blacklist PHOTOPICKER_VIDEO_TRANSCODING_DETAILS_LOGGED:I = 0x414

.field public static final blacklist PHOTOPICKER_VIDEO_TRANSCODING_DETAILS_LOGGED__MIME_TYPE__MIME_DOLBY:I = 0x1

.field public static final blacklist PHOTOPICKER_VIDEO_TRANSCODING_DETAILS_LOGGED__MIME_TYPE__MIME_HEVC:I = 0x2

.field public static final blacklist PHOTOPICKER_VIDEO_TRANSCODING_DETAILS_LOGGED__MIME_TYPE__MIME_UNSPECIFIED:I = 0x0

.field public static final blacklist RANKING_SELECTED:I = 0x104

.field public static final blacklist SEARCH_DATA_EXTRACTION_DETAILS_REPORTED:I = 0x382

.field public static final blacklist TRANSCODING_DATA:I = 0x14a

.field public static final blacklist TRANSCODING_DATA__ACCESS_REASON__APP_COMPAT:I = 0x4

.field public static final blacklist TRANSCODING_DATA__ACCESS_REASON__APP_EXTRA:I = 0x5

.field public static final blacklist TRANSCODING_DATA__ACCESS_REASON__APP_MANIFEST:I = 0x3

.field public static final blacklist TRANSCODING_DATA__ACCESS_REASON__SYSTEM_CONFIG:I = 0x2

.field public static final blacklist TRANSCODING_DATA__ACCESS_REASON__SYSTEM_DEFAULT:I = 0x1

.field public static final blacklist TRANSCODING_DATA__ACCESS_REASON__UNKNOWN:I = 0x0

.field public static final blacklist TRANSCODING_DATA__ACCESS_TYPE__AVC_WRITE:I = 0x6

.field public static final blacklist TRANSCODING_DATA__ACCESS_TYPE__HEVC_WRITE:I = 0x1

.field public static final blacklist TRANSCODING_DATA__ACCESS_TYPE__READ_CACHE:I = 0x3

.field public static final blacklist TRANSCODING_DATA__ACCESS_TYPE__READ_DIRECT:I = 0x2

.field public static final blacklist TRANSCODING_DATA__ACCESS_TYPE__READ_TRANSCODE:I = 0x4

.field public static final blacklist TRANSCODING_DATA__ACCESS_TYPE__WRITE_CACHE:I = 0x5

.field public static final blacklist TRANSCODING_DATA__FAILURE_CAUSE__CAUSE_UNKNOWN:I = 0x0

.field public static final blacklist TRANSCODING_DATA__FAILURE_CAUSE__TRANSCODING_CLIENT_TIMEOUT:I = 0x2

.field public static final blacklist TRANSCODING_DATA__FAILURE_CAUSE__TRANSCODING_SERVICE_ERROR:I = 0x1

.field public static final blacklist TRANSCODING_DATA__FAILURE_CAUSE__TRANSCODING_SESSION_CANCELED:I = 0x3

.field public static final blacklist TRANSCODING_DATA__TRANSCODE_RESULT__FAIL:I = 0x1

.field public static final blacklist TRANSCODING_DATA__TRANSCODE_RESULT__SUCCESS:I = 0x0

.field public static final blacklist TRANSCODING_DATA__TRANSCODE_RESULT__UNDEFINED:I = 0x2

.field public static final blacklist UI_EVENT_REPORTED:I = 0x5a


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist buildStatsEvent(IIIII[B)Landroid/util/StatsEvent;
    .registers 8
    .param p0, "code"    # I
    .param p1, "arg1"    # I
    .param p2, "arg2"    # I
    .param p3, "arg3"    # I
    .param p4, "arg4"    # I
    .param p5, "arg5"    # [B

    .line 1153
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 1154
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 1155
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1156
    const/16 v1, 0x2765

    if-ne v1, p0, :cond_12

    .line 1157
    const/4 v1, 0x1

    invoke-virtual {v0, v1, v1}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 1159
    :cond_12
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1160
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1161
    invoke-virtual {v0, p4}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1162
    if-nez p5, :cond_21

    const/4 v1, 0x0

    new-array v1, v1, [B

    goto :goto_22

    :cond_21
    move-object v1, p5

    :goto_22
    invoke-virtual {v0, v1}, Landroid/util/StatsEvent$Builder;->writeByteArray([B)Landroid/util/StatsEvent$Builder;

    .line 1164
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    return-object v1
.end method

.method public static blacklist write(II)V
    .registers 4
    .param p0, "code"    # I
    .param p1, "arg1"    # I

    .line 700
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 701
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 702
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 704
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 705
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 706
    return-void
.end method

.method public static blacklist write(IIFJJJJI)V
    .registers 14
    .param p0, "code"    # I
    .param p1, "arg1"    # I
    .param p2, "arg2"    # F
    .param p3, "arg3"    # J
    .param p5, "arg4"    # J
    .param p7, "arg5"    # J
    .param p9, "arg6"    # J
    .param p11, "arg7"    # I

    .line 1063
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 1064
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 1065
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1066
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeFloat(F)Landroid/util/StatsEvent$Builder;

    .line 1067
    invoke-virtual {v0, p3, p4}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 1068
    invoke-virtual {v0, p5, p6}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 1069
    invoke-virtual {v0, p7, p8}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 1070
    invoke-virtual {v0, p9, p10}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 1071
    invoke-virtual {v0, p11}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1073
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 1074
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 1075
    return-void
.end method

.method public static blacklist write(III)V
    .registers 5
    .param p0, "code"    # I
    .param p1, "arg1"    # I
    .param p2, "arg2"    # I

    .line 721
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 722
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 723
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 724
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 725
    const/16 v1, 0x429

    if-ne v1, p0, :cond_15

    .line 726
    const/4 v1, 0x1

    invoke-virtual {v0, v1, v1}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 729
    :cond_15
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 730
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 731
    return-void
.end method

.method public static blacklist write(IIII)V
    .registers 7
    .param p0, "code"    # I
    .param p1, "arg1"    # I
    .param p2, "arg2"    # I
    .param p3, "arg3"    # I

    .line 745
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 746
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 747
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 748
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 749
    const/16 v1, 0xea

    const/4 v2, 0x1

    if-ne v1, p0, :cond_15

    .line 750
    invoke-virtual {v0, v2, v2}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 752
    :cond_15
    const/16 v1, 0x378

    if-ne v1, p0, :cond_1c

    .line 753
    invoke-virtual {v0, v2, v2}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 755
    :cond_1c
    const/16 v1, 0x37b

    if-ne v1, p0, :cond_23

    .line 756
    invoke-virtual {v0, v2, v2}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 758
    :cond_23
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 760
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 761
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 762
    return-void
.end method

.method public static blacklist write(IIIII)V
    .registers 8
    .param p0, "code"    # I
    .param p1, "arg1"    # I
    .param p2, "arg2"    # I
    .param p3, "arg3"    # I
    .param p4, "arg4"    # I

    .line 765
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 766
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 767
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 768
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 769
    const/16 v1, 0xeb

    const/4 v2, 0x1

    if-ne v1, p0, :cond_15

    .line 770
    invoke-virtual {v0, v2, v2}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 772
    :cond_15
    const/16 v1, 0x37d

    if-ne v1, p0, :cond_1c

    .line 773
    invoke-virtual {v0, v2, v2}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 775
    :cond_1c
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 776
    invoke-virtual {v0, p4}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 778
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 779
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 780
    return-void
.end method

.method public static blacklist write(IIIIII)V
    .registers 8
    .param p0, "code"    # I
    .param p1, "arg1"    # I
    .param p2, "arg2"    # I
    .param p3, "arg3"    # I
    .param p4, "arg4"    # I
    .param p5, "arg5"    # I

    .line 797
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 798
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 799
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 800
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 801
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 802
    invoke-virtual {v0, p4}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 803
    invoke-virtual {v0, p5}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 805
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 806
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 807
    return-void
.end method

.method public static blacklist write(IIIIIIIII)V
    .registers 11
    .param p0, "code"    # I
    .param p1, "arg1"    # I
    .param p2, "arg2"    # I
    .param p3, "arg3"    # I
    .param p4, "arg4"    # I
    .param p5, "arg5"    # I
    .param p6, "arg6"    # I
    .param p7, "arg7"    # I
    .param p8, "arg8"    # I

    .line 849
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 850
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 851
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 852
    const/16 v1, 0x45b

    if-ne v1, p0, :cond_12

    .line 853
    const/4 v1, 0x1

    invoke-virtual {v0, v1, v1}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 855
    :cond_12
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 856
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 857
    invoke-virtual {v0, p4}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 858
    invoke-virtual {v0, p5}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 859
    invoke-virtual {v0, p6}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 860
    invoke-virtual {v0, p7}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 861
    invoke-virtual {v0, p8}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 863
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 864
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 865
    return-void
.end method

.method public static blacklist write(IIIIIIIIII)V
    .registers 12
    .param p0, "code"    # I
    .param p1, "arg1"    # I
    .param p2, "arg2"    # I
    .param p3, "arg3"    # I
    .param p4, "arg4"    # I
    .param p5, "arg5"    # I
    .param p6, "arg6"    # I
    .param p7, "arg7"    # I
    .param p8, "arg8"    # I
    .param p9, "arg9"    # I

    .line 893
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 894
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 895
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 896
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 897
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 898
    invoke-virtual {v0, p4}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 899
    invoke-virtual {v0, p5}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 900
    invoke-virtual {v0, p6}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 901
    invoke-virtual {v0, p7}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 902
    invoke-virtual {v0, p8}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 903
    invoke-virtual {v0, p9}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 905
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 906
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 907
    return-void
.end method

.method public static blacklist write(IIIIIIIIIZII)V
    .registers 15
    .param p0, "code"    # I
    .param p1, "arg1"    # I
    .param p2, "arg2"    # I
    .param p3, "arg3"    # I
    .param p4, "arg4"    # I
    .param p5, "arg5"    # I
    .param p6, "arg6"    # I
    .param p7, "arg7"    # I
    .param p8, "arg8"    # I
    .param p9, "arg9"    # Z
    .param p10, "arg10"    # I
    .param p11, "arg11"    # I

    .line 868
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 869
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 870
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 871
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 872
    const/4 v1, 0x1

    const/16 v2, 0x376

    if-ne v2, p0, :cond_15

    .line 873
    invoke-virtual {v0, v1, v1}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 875
    :cond_15
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 876
    invoke-virtual {v0, p4}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 877
    if-ne v2, p0, :cond_20

    .line 878
    invoke-virtual {v0, v1, v1}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 880
    :cond_20
    invoke-virtual {v0, p5}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 881
    invoke-virtual {v0, p6}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 882
    invoke-virtual {v0, p7}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 883
    invoke-virtual {v0, p8}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 884
    invoke-virtual {v0, p9}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    .line 885
    invoke-virtual {v0, p10}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 886
    invoke-virtual {v0, p11}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 888
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 889
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 890
    return-void
.end method

.method public static blacklist write(IIIIIIIIZZZZZZZI)V
    .registers 33
    .param p0, "code"    # I
    .param p1, "arg1"    # I
    .param p2, "arg2"    # I
    .param p3, "arg3"    # I
    .param p4, "arg4"    # I
    .param p5, "arg5"    # I
    .param p6, "arg6"    # I
    .param p7, "arg7"    # I
    .param p8, "arg8"    # Z
    .param p9, "arg9"    # Z
    .param p10, "arg10"    # Z
    .param p11, "arg11"    # Z
    .param p12, "arg12"    # Z
    .param p13, "arg13"    # Z
    .param p14, "arg14"    # Z
    .param p15, "arg15"    # I

    .line 826
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 827
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    move/from16 v1, p0

    invoke-virtual {v0, v1}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 828
    move/from16 v2, p1

    invoke-virtual {v0, v2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 829
    move/from16 v3, p2

    invoke-virtual {v0, v3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 830
    move/from16 v4, p3

    invoke-virtual {v0, v4}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 831
    move/from16 v5, p4

    invoke-virtual {v0, v5}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 832
    move/from16 v6, p5

    invoke-virtual {v0, v6}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 833
    move/from16 v7, p6

    invoke-virtual {v0, v7}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 834
    move/from16 v8, p7

    invoke-virtual {v0, v8}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 835
    move/from16 v9, p8

    invoke-virtual {v0, v9}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    .line 836
    move/from16 v10, p9

    invoke-virtual {v0, v10}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    .line 837
    move/from16 v11, p10

    invoke-virtual {v0, v11}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    .line 838
    move/from16 v12, p11

    invoke-virtual {v0, v12}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    .line 839
    move/from16 v13, p12

    invoke-virtual {v0, v13}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    .line 840
    move/from16 v14, p13

    invoke-virtual {v0, v14}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    .line 841
    move/from16 v15, p14

    invoke-virtual {v0, v15}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    .line 842
    move/from16 v1, p15

    invoke-virtual {v0, v1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 844
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 845
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 846
    return-void
.end method

.method public static blacklist write(IIIIIIIZI)V
    .registers 11
    .param p0, "code"    # I
    .param p1, "arg1"    # I
    .param p2, "arg2"    # I
    .param p3, "arg3"    # I
    .param p4, "arg4"    # I
    .param p5, "arg5"    # I
    .param p6, "arg6"    # I
    .param p7, "arg7"    # Z
    .param p8, "arg8"    # I

    .line 810
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 811
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 812
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 813
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 814
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 815
    invoke-virtual {v0, p4}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 816
    invoke-virtual {v0, p5}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 817
    invoke-virtual {v0, p6}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 818
    invoke-virtual {v0, p7}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    .line 819
    invoke-virtual {v0, p8}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 821
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 822
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 823
    return-void
.end method

.method public static blacklist write(IIIIIJ)V
    .registers 9
    .param p0, "code"    # I
    .param p1, "arg1"    # I
    .param p2, "arg2"    # I
    .param p3, "arg3"    # I
    .param p4, "arg4"    # I
    .param p5, "arg5"    # J

    .line 910
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 911
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 912
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 913
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 914
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 915
    invoke-virtual {v0, p4}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 916
    const/16 v1, 0x458

    if-ne v1, p0, :cond_1b

    .line 917
    const/4 v1, 0x1

    invoke-virtual {v0, v1, v1}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 919
    :cond_1b
    invoke-virtual {v0, p5, p6}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 921
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 922
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 923
    return-void
.end method

.method public static blacklist write(IIIIIZZ)V
    .registers 9
    .param p0, "code"    # I
    .param p1, "arg1"    # I
    .param p2, "arg2"    # I
    .param p3, "arg3"    # I
    .param p4, "arg4"    # I
    .param p5, "arg5"    # Z
    .param p6, "arg6"    # Z

    .line 783
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 784
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 785
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 786
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 787
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 788
    invoke-virtual {v0, p4}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 789
    invoke-virtual {v0, p5}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    .line 790
    invoke-virtual {v0, p6}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    .line 792
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 793
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 794
    return-void
.end method

.method public static blacklist write(IIIIJF)V
    .registers 9
    .param p0, "code"    # I
    .param p1, "arg1"    # I
    .param p2, "arg2"    # I
    .param p3, "arg3"    # I
    .param p4, "arg4"    # J
    .param p6, "arg5"    # F

    .line 926
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 927
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 928
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 929
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 930
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 931
    invoke-virtual {v0, p4, p5}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 932
    invoke-virtual {v0, p6}, Landroid/util/StatsEvent$Builder;->writeFloat(F)Landroid/util/StatsEvent$Builder;

    .line 934
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 935
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 936
    return-void
.end method

.method public static blacklist write(IIIJFFFF)V
    .registers 11
    .param p0, "code"    # I
    .param p1, "arg1"    # I
    .param p2, "arg2"    # I
    .param p3, "arg3"    # J
    .param p5, "arg4"    # F
    .param p6, "arg5"    # F
    .param p7, "arg6"    # F
    .param p8, "arg7"    # F

    .line 966
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 967
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 968
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 969
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 970
    invoke-virtual {v0, p3, p4}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 971
    invoke-virtual {v0, p5}, Landroid/util/StatsEvent$Builder;->writeFloat(F)Landroid/util/StatsEvent$Builder;

    .line 972
    invoke-virtual {v0, p6}, Landroid/util/StatsEvent$Builder;->writeFloat(F)Landroid/util/StatsEvent$Builder;

    .line 973
    invoke-virtual {v0, p7}, Landroid/util/StatsEvent$Builder;->writeFloat(F)Landroid/util/StatsEvent$Builder;

    .line 974
    invoke-virtual {v0, p8}, Landroid/util/StatsEvent$Builder;->writeFloat(F)Landroid/util/StatsEvent$Builder;

    .line 976
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 977
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 978
    return-void
.end method

.method public static blacklist write(IIIJIJIJIJIJIJIJIJIJ)V
    .registers 46
    .param p0, "code"    # I
    .param p1, "arg1"    # I
    .param p2, "arg2"    # I
    .param p3, "arg3"    # J
    .param p5, "arg4"    # I
    .param p6, "arg5"    # J
    .param p8, "arg6"    # I
    .param p9, "arg7"    # J
    .param p11, "arg8"    # I
    .param p12, "arg9"    # J
    .param p14, "arg10"    # I
    .param p15, "arg11"    # J
    .param p17, "arg12"    # I
    .param p18, "arg13"    # J
    .param p20, "arg14"    # I
    .param p21, "arg15"    # J
    .param p23, "arg16"    # I
    .param p24, "arg17"    # J
    .param p26, "arg18"    # I
    .param p27, "arg19"    # J

    .line 939
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 940
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    move/from16 v1, p0

    invoke-virtual {v0, v1}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 941
    move/from16 v2, p1

    invoke-virtual {v0, v2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 942
    move/from16 v3, p2

    invoke-virtual {v0, v3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 943
    move-wide/from16 v4, p3

    invoke-virtual {v0, v4, v5}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 944
    move/from16 v6, p5

    invoke-virtual {v0, v6}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 945
    move-wide/from16 v7, p6

    invoke-virtual {v0, v7, v8}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 946
    move/from16 v9, p8

    invoke-virtual {v0, v9}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 947
    move-wide/from16 v10, p9

    invoke-virtual {v0, v10, v11}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 948
    move/from16 v12, p11

    invoke-virtual {v0, v12}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 949
    move-wide/from16 v13, p12

    invoke-virtual {v0, v13, v14}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 950
    move/from16 v15, p14

    invoke-virtual {v0, v15}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 951
    move-wide/from16 v1, p15

    invoke-virtual {v0, v1, v2}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 952
    move/from16 v1, p17

    invoke-virtual {v0, v1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 953
    move-wide/from16 v1, p18

    invoke-virtual {v0, v1, v2}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 954
    move/from16 v1, p20

    invoke-virtual {v0, v1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 955
    move-wide/from16 v1, p21

    invoke-virtual {v0, v1, v2}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 956
    move/from16 v1, p23

    invoke-virtual {v0, v1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 957
    move-wide/from16 v1, p24

    invoke-virtual {v0, v1, v2}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 958
    move/from16 v1, p26

    invoke-virtual {v0, v1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 959
    move-wide/from16 v1, p27

    invoke-virtual {v0, v1, v2}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 961
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 962
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 963
    return-void
.end method

.method public static blacklist write(IIILjava/lang/String;ILjava/lang/String;)V
    .registers 8
    .param p0, "code"    # I
    .param p1, "arg1"    # I
    .param p2, "arg2"    # I
    .param p3, "arg3"    # Ljava/lang/String;
    .param p4, "arg4"    # I
    .param p5, "arg5"    # Ljava/lang/String;

    .line 981
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 982
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 983
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 984
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 985
    const/16 v1, 0x5a

    if-ne v1, p0, :cond_15

    .line 986
    const/4 v1, 0x1

    invoke-virtual {v0, v1, v1}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 988
    :cond_15
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeString(Ljava/lang/String;)Landroid/util/StatsEvent$Builder;

    .line 989
    invoke-virtual {v0, p4}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 990
    invoke-virtual {v0, p5}, Landroid/util/StatsEvent$Builder;->writeString(Ljava/lang/String;)Landroid/util/StatsEvent$Builder;

    .line 992
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 993
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 994
    return-void
.end method

.method public static blacklist write(IIIZ)V
    .registers 6
    .param p0, "code"    # I
    .param p1, "arg1"    # I
    .param p2, "arg2"    # I
    .param p3, "arg3"    # Z

    .line 734
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 735
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 736
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 737
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 738
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    .line 740
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 741
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 742
    return-void
.end method

.method public static blacklist write(IIJFFF)V
    .registers 9
    .param p0, "code"    # I
    .param p1, "arg1"    # I
    .param p2, "arg2"    # J
    .param p4, "arg3"    # F
    .param p5, "arg4"    # F
    .param p6, "arg5"    # F

    .line 1050
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 1051
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 1052
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1053
    invoke-virtual {v0, p2, p3}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 1054
    invoke-virtual {v0, p4}, Landroid/util/StatsEvent$Builder;->writeFloat(F)Landroid/util/StatsEvent$Builder;

    .line 1055
    invoke-virtual {v0, p5}, Landroid/util/StatsEvent$Builder;->writeFloat(F)Landroid/util/StatsEvent$Builder;

    .line 1056
    invoke-virtual {v0, p6}, Landroid/util/StatsEvent$Builder;->writeFloat(F)Landroid/util/StatsEvent$Builder;

    .line 1058
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 1059
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 1060
    return-void
.end method

.method public static blacklist write(IIJFIIIJ)V
    .registers 12
    .param p0, "code"    # I
    .param p1, "arg1"    # I
    .param p2, "arg2"    # J
    .param p4, "arg3"    # F
    .param p5, "arg4"    # I
    .param p6, "arg5"    # I
    .param p7, "arg6"    # I
    .param p8, "arg7"    # J

    .line 1032
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 1033
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 1034
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1035
    const/16 v1, 0x35b

    if-ne v1, p0, :cond_12

    .line 1036
    const/4 v1, 0x1

    invoke-virtual {v0, v1, v1}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 1038
    :cond_12
    invoke-virtual {v0, p2, p3}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 1039
    invoke-virtual {v0, p4}, Landroid/util/StatsEvent$Builder;->writeFloat(F)Landroid/util/StatsEvent$Builder;

    .line 1040
    invoke-virtual {v0, p5}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1041
    invoke-virtual {v0, p6}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1042
    invoke-virtual {v0, p7}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1043
    invoke-virtual {v0, p8, p9}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 1045
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 1046
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 1047
    return-void
.end method

.method public static blacklist write(IIJIII)V
    .registers 9
    .param p0, "code"    # I
    .param p1, "arg1"    # I
    .param p2, "arg2"    # J
    .param p4, "arg3"    # I
    .param p5, "arg4"    # I
    .param p6, "arg5"    # I

    .line 997
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 998
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 999
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1000
    const/16 v1, 0x35c

    if-ne v1, p0, :cond_12

    .line 1001
    const/4 v1, 0x1

    invoke-virtual {v0, v1, v1}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 1003
    :cond_12
    invoke-virtual {v0, p2, p3}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 1004
    invoke-virtual {v0, p4}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1005
    invoke-virtual {v0, p5}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1006
    invoke-virtual {v0, p6}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1008
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 1009
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 1010
    return-void
.end method

.method public static blacklist write(IIJIIIJII)V
    .registers 13
    .param p0, "code"    # I
    .param p1, "arg1"    # I
    .param p2, "arg2"    # J
    .param p4, "arg3"    # I
    .param p5, "arg4"    # I
    .param p6, "arg5"    # I
    .param p7, "arg6"    # J
    .param p9, "arg7"    # I
    .param p10, "arg8"    # I

    .line 1013
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 1014
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 1015
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1016
    const/16 v1, 0x35d

    if-ne v1, p0, :cond_12

    .line 1017
    const/4 v1, 0x1

    invoke-virtual {v0, v1, v1}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 1019
    :cond_12
    invoke-virtual {v0, p2, p3}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 1020
    invoke-virtual {v0, p4}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1021
    invoke-virtual {v0, p5}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1022
    invoke-virtual {v0, p6}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1023
    invoke-virtual {v0, p7, p8}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 1024
    invoke-virtual {v0, p9}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1025
    invoke-virtual {v0, p10}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1027
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 1028
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 1029
    return-void
.end method

.method public static blacklist write(IILjava/lang/String;IIZZ)V
    .registers 9
    .param p0, "code"    # I
    .param p1, "arg1"    # I
    .param p2, "arg2"    # Ljava/lang/String;
    .param p3, "arg3"    # I
    .param p4, "arg4"    # I
    .param p5, "arg5"    # Z
    .param p6, "arg6"    # Z

    .line 1078
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 1079
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 1080
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1081
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeString(Ljava/lang/String;)Landroid/util/StatsEvent$Builder;

    .line 1082
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1083
    invoke-virtual {v0, p4}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1084
    invoke-virtual {v0, p5}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    .line 1085
    invoke-virtual {v0, p6}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    .line 1087
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 1088
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 1089
    return-void
.end method

.method public static blacklist write(IIZII)V
    .registers 7
    .param p0, "code"    # I
    .param p1, "arg1"    # I
    .param p2, "arg2"    # Z
    .param p3, "arg3"    # I
    .param p4, "arg4"    # I

    .line 709
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 710
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 711
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 712
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    .line 713
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 714
    invoke-virtual {v0, p4}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 716
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 717
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 718
    return-void
.end method

.method public static blacklist write(II[I[I)V
    .registers 7
    .param p0, "code"    # I
    .param p1, "arg1"    # I
    .param p2, "arg2"    # [I
    .param p3, "arg3"    # [I

    .line 1094
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 1095
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 1096
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1097
    const/4 v1, 0x0

    if-nez p2, :cond_10

    new-array v2, v1, [I

    goto :goto_11

    :cond_10
    move-object v2, p2

    :goto_11
    invoke-virtual {v0, v2}, Landroid/util/StatsEvent$Builder;->writeIntArray([I)Landroid/util/StatsEvent$Builder;

    .line 1098
    if-nez p3, :cond_19

    new-array v1, v1, [I

    goto :goto_1a

    :cond_19
    move-object v1, p3

    :goto_1a
    invoke-virtual {v0, v1}, Landroid/util/StatsEvent$Builder;->writeIntArray([I)Landroid/util/StatsEvent$Builder;

    .line 1100
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 1101
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v1

    invoke-static {v1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 1102
    return-void
.end method

.method public static blacklist write(IJIIIIIIIIIIIIIIIIII)V
    .registers 38
    .param p0, "code"    # I
    .param p1, "arg1"    # J
    .param p3, "arg2"    # I
    .param p4, "arg3"    # I
    .param p5, "arg4"    # I
    .param p6, "arg5"    # I
    .param p7, "arg6"    # I
    .param p8, "arg7"    # I
    .param p9, "arg8"    # I
    .param p10, "arg9"    # I
    .param p11, "arg10"    # I
    .param p12, "arg11"    # I
    .param p13, "arg12"    # I
    .param p14, "arg13"    # I
    .param p15, "arg14"    # I
    .param p16, "arg15"    # I
    .param p17, "arg16"    # I
    .param p18, "arg17"    # I
    .param p19, "arg18"    # I
    .param p20, "arg19"    # I

    .line 1105
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 1106
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    move/from16 v1, p0

    invoke-virtual {v0, v1}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 1107
    move-wide/from16 v2, p1

    invoke-virtual {v0, v2, v3}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 1108
    move/from16 v4, p3

    invoke-virtual {v0, v4}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1109
    move/from16 v5, p4

    invoke-virtual {v0, v5}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1110
    move/from16 v6, p5

    invoke-virtual {v0, v6}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1111
    move/from16 v7, p6

    invoke-virtual {v0, v7}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1112
    move/from16 v8, p7

    invoke-virtual {v0, v8}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1113
    move/from16 v9, p8

    invoke-virtual {v0, v9}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1114
    move/from16 v10, p9

    invoke-virtual {v0, v10}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1115
    move/from16 v11, p10

    invoke-virtual {v0, v11}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1116
    move/from16 v12, p11

    invoke-virtual {v0, v12}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1117
    move/from16 v13, p12

    invoke-virtual {v0, v13}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1118
    move/from16 v14, p13

    invoke-virtual {v0, v14}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1119
    move/from16 v15, p14

    invoke-virtual {v0, v15}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1120
    move/from16 v1, p15

    invoke-virtual {v0, v1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1121
    move/from16 v1, p16

    invoke-virtual {v0, v1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1122
    move/from16 v1, p17

    invoke-virtual {v0, v1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1123
    move/from16 v1, p18

    invoke-virtual {v0, v1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1124
    move/from16 v1, p19

    invoke-virtual {v0, v1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1125
    move/from16 v1, p20

    invoke-virtual {v0, v1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1127
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 1128
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 1129
    return-void
.end method

.method public static blacklist write(ILjava/lang/String;IJIJJJIJJZIJ)V
    .registers 38
    .param p0, "code"    # I
    .param p1, "arg1"    # Ljava/lang/String;
    .param p2, "arg2"    # I
    .param p3, "arg3"    # J
    .param p5, "arg4"    # I
    .param p6, "arg5"    # J
    .param p8, "arg6"    # J
    .param p10, "arg7"    # J
    .param p12, "arg8"    # I
    .param p13, "arg9"    # J
    .param p15, "arg10"    # J
    .param p17, "arg11"    # Z
    .param p18, "arg12"    # I
    .param p19, "arg13"    # J

    .line 1132
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 1133
    .local v0, "builder":Landroid/util/StatsEvent$Builder;
    move/from16 v1, p0

    invoke-virtual {v0, v1}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 1134
    move-object/from16 v2, p1

    invoke-virtual {v0, v2}, Landroid/util/StatsEvent$Builder;->writeString(Ljava/lang/String;)Landroid/util/StatsEvent$Builder;

    .line 1135
    move/from16 v3, p2

    invoke-virtual {v0, v3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1136
    move-wide/from16 v4, p3

    invoke-virtual {v0, v4, v5}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 1137
    move/from16 v6, p5

    invoke-virtual {v0, v6}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1138
    move-wide/from16 v7, p6

    invoke-virtual {v0, v7, v8}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 1139
    move-wide/from16 v9, p8

    invoke-virtual {v0, v9, v10}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 1140
    move-wide/from16 v11, p10

    invoke-virtual {v0, v11, v12}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 1141
    move/from16 v13, p12

    invoke-virtual {v0, v13}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1142
    move-wide/from16 v14, p13

    invoke-virtual {v0, v14, v15}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 1143
    move-wide/from16 v1, p15

    invoke-virtual {v0, v1, v2}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 1144
    move/from16 v1, p17

    invoke-virtual {v0, v1}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    .line 1145
    move/from16 v2, p18

    invoke-virtual {v0, v2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1146
    move-wide/from16 v1, p19

    invoke-virtual {v0, v1, v2}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 1148
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 1149
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 1150
    return-void
.end method
