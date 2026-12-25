// SPDX-License-Identifier: GPL-3.0-only
//
//  CacheTokenAccess.h
//  Splork - FeatureFlags experimental extension

#ifndef CacheTokenAccess_h
#define CacheTokenAccess_h

#import <Foundation/Foundation.h>

NSDictionary *hd_cache_read_info(void);
NSDictionary *hd_cache_rw_test(void);
NSDictionary *hd_cache_write_region(NSString *code);
NSDictionary *hd_cache_restore_backup(void);

// Eksperimen Feature Flags (read-only probe & write-revert)
NSDictionary *hd_featureflags_probe_readonly(void);
NSDictionary *hd_featureflags_write_and_revert(NSString *jsonText);

#endif /* CacheTokenAccess_h */
