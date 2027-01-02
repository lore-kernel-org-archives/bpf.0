Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798864924;
	b=CZ23DIZb+uLqjPCBA4tt6pzL/r+vxm2TYCIpMa44P2vsKQUh/JMpLx1wMVA/70vhXKXL
	 FE5K1NSLMMC3J0I27KFCtj3Uskur8PfpQCLoyma01F/0QKm8H3kwWZY1wDEkP7nb5llM1
	 Ybc2k+f7re+FU4NTy8z/n5fZbWASgdsX+qyQsMizo6F8IxiAsZx3Xye3SDzMGWh6osxm5
	 4li+lKv5LflDhMRwo1XnxeWCaelnPSmSgTD/i5f8mRPub+TOKjeLAWY9YKStmU/Xbm0f6
	 sPmb37fgPqlMl3tTERsXLHh+/C4iXdJb9TpoginFOFDVkvYKMqCyEVA8rig7a8tV1kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798864924;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hjeO7QF8nIS8KkYSZiqRDOWQYUIqHavUFRhm74ck+j0=;
	b=tlxz/WUHQe53cGCUhTClt9qaZa1GyOa858gGqRy2zU4QTvrSgTUvZrwlw6SEXSiP0XaY
	 /dfmfgquiKVRmEIcSuSJCvM5qDAmGP9gidAVyh4yClt97lO4oVPdjBP3EvT9o1fUbUqNQ
	 4qeZPYuQe+hpFTky5YddO1nPwYvcDMO5yVVqvB2jp4rPZRzn8cfO+0yUxY1qVOd86RUmJ
	 rwsTyQqeEjukW14qV1jCNIhyCZPn++MuocKHkU9xgRoo8c27mJPKgPpLNHmIMpGxuwLFz
	 7OsZbyJwzWAYONxHA9QCqQ1W2lfFTvNzNQFUQUzGDpKEROke6gwnC158ig1f1NiOy9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d3KxXgHJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55C41606A31F;
	Sat,  2 Jan 2027 04:42:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d3KxXgHJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798864924;
	b=y08zL2sMC72fzGgdrU84UxvLvbVBoBBa9TNHH3rS/zHLcgV2PjKrxWFtGXs3Uw0G/rAF
	 NBfgWrSG0nIbiwgk4107EdWsDLEq4ei60z0fmtlK8/lrPOEXW6BodFiDn9sZ9/C0Q3PQ0
	 ezJzAL/HjbsFAxH2z4sJt/aUB9Kxswd0rpEBV7UbMcX4/iMP3zFOwgVwNN60esWK5D90a
	 l6cZljS8WGKfEqSeEJSo67zUy31pgtUaySt/hiFMdFaBg9D9/Kt3LHxcfi6vwIBJSM/CB
	 PDVuZ6DMRIQBMrbK+1bi9tBSsHjG9DkNbSSUAzFN/ngpIBp8nv6vjVkh4Sz6YQ5rusg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798864924;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=hjeO7QF8nIS8KkYSZiqRDOWQYUIqHavUFRhm74ck+j0=;
	b=REJ+qUOo5C1N7qg0ON8MtE486bYBK6F1Z9IAk5qakjxqnv30cbvpSw5uah56I0gYEavE
	 I3rDJ6/iTAqqaMOqcRj6cEUpvWCoo1sP4AFKp/pbzOcNYXT52LJpwoYhgAaNTTM4+4XVB
	 gjC3X6ZsB6vdrIn2rIyCQ8CVERLNjEnOBUYztAGxK+l4piI7nDG1ZuKjEHTMGDCWUmxLI
	 Y08KtBzwhhuKuaBd19wRLbs/GZsuY1rm6lLnczK4M2lJIOV2/AQEmOAf105aRHnTwoYSK
	 zQKiV2/YCDfvdnDcFZo3N5FF0jzpbo7c+Mdq3mLziFR1wK/4StcAkA4oXCP9tuD5MVQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A19751F000CA;
	Sat,  2 Jan 2027 04:42:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798864924;
	bh=hjeO7QF8nIS8KkYSZiqRDOWQYUIqHavUFRhm74ck+j0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=d3KxXgHJJcde1UJLfnieCgzkb8ILdc4db8eswjcP54LIDRBVLKE0agOBwWngtNWx8
	 +iFtZlr3+3OfTOdR+XXD+Wm0+H0OERdt39uWBIekoTzbx5KUQIEAeojXtcvYwoKPPo
	 GqO68Q361gJfnQLla82lTO/AkcwNREIWhQYORiXnqlvjQoWiXv2q+lu/dS4Zkgd2aD
	 BpnUmHndtWakfmOYhY3sOkCajwcStf0DZZWiN/pcbNsJFfQjawjkKWarPZwkTsDcUM
	 zN2OdzNFdHva33SYhfjBmSekZNWoBWUwft/HOnbaR6Oyxwrzn+jqq5cyhGIvXtLiKE
	 OJ9T6GqhDQh8w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2EDF359441;
	Sat,  2 Jan 2027 04:42:03 +0000 (UTC)
From: Fedor Truntsev via B4 Relay <devnull+ftruncev.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 22:42:03 -0600
Subject: [PATCH bpf v2] bpf, rhash: drop broken rhtab_hashfn_long() causing
 -EBUSY and HashDoS
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270101-bpf-rhash-fix-v2-1-95137450dc56@gmail.com>
X-B4-Tracking: v=1; b=H4sIABqAOGsC/x2MwQqAIBBEfyX23IJaVPQr0UFrzb2YKEQg/ntLl
 4E3vJkKhTJTgbWrkOnhwncUMH0HR7DxIuRTGIwys9JKo0sec7AloOcXl3GYnNNaUoFsUiap/78
 NRIW9tQ/TUMN4ZAAAAA==
To: daniel@iogearbox.net, andrii@kernel.org, martin.lau@linux.dev, 
 ast@kernel.org
Cc: song@kernel.org, yatsenko@meta.com, linux-kernel@vger.kernel.org, 
 yonghong.song@linux.dev, eddyz87@gmail.com, bpf@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798864922; l=4466;
 i=ftruncev@gmail.com; s=20270101; h=from:subject:message-id;
 bh=YuIBtdDxrFHMx8z8R0oqVO7+VAu1LIFXpKW1VUG4iuE=;
 b=BWDglwjAh5sR7w27J7cmjeZoDsrGURO0W65AHCeT2drfPoLRNxfPFk3TmZigh6CPZ78gdo1pG
 gEHzeLVquEQA5v/6uJb1B7hjD25kuGuP4Tza73cB0IcLm2tyccCBSMW
X-Developer-Key: i=ftruncev@gmail.com; a=ed25519;
 pk=gOiF6ZDBg7UvEnd2gP8u7/MWbBAQrRWPdd7GOrA51t4=
X-Endpoint-Received: by B4 Relay for ftruncev@gmail.com/20270101 with
 auth_id=2089
X-Original-From: Fedor Truntsev <ftruncev@gmail.com>
Reply-To: ftruncev@gmail.com
Content-Transfer-Encoding: 7bit

From: Fedor Truntsev <ftruncev@gmail.com>

BPF_MAP_TYPE_RHASH specializes key_size == sizeof(long) using
rhtab_hashfn_long():

    return (u32)(k ^ (k >> 32)) ^ seed;

Because rhashtable indexes buckets directly via (hash & (size - 1)) with
no post-mixing, and enforces RHT_ELASTICITY (16) by rehashing with a new
random seed, XORing seed after folding breaks both hash distribution and
rehash recovery:

1. Single-threaded bpf_get_current_pid_tgid() keys ((u64)tgid << 32 | pid)
   have pid == tgid, so (k ^ (k >> 32)) == 0 for every single-threaded
   process. 100% of these keys hash to the exact same bucket regardless
   of table size or seed.
2. Aligned kernel pointers (e.g. 64B-4KB aligned addresses within the
   same 4 GiB range) share (k >> 32) and have zeroed low bits, similarly
   collapsing into a single bucket.
3. Because seed is only XORed after folding, changing tbl->hash_rnd
   during an elasticity rehash is a bijection on bucket indices that
   preserves every collision identically across all 2^32 seeds. Once a
   bucket reaches 16 entries, rhashtable triggers repeated futile
   elasticity rehashes and concurrent bpf_map_update_elem() calls fail
   with -EBUSY (as well as enabling trivial unkeyed HashDoS).

Remove rhtab_hashfn_long() and leave .hashfn unset in rhtab_params_long
(and rhtab_map_alloc()), keeping .key_len = sizeof(long) and
.obj_cmpfn = rhtab_key_cmp_long. With key_len a compile-time multiple of
4 and .hashfn == NULL, rht_key_get_hash() still avoids indirect calls by
constant-folding directly to inlined jhash2(key, sizeof(long) / 4,
tbl->hash_rnd), matching rhashtable_init()'s slow-path rhashtable_jhash2.

Tested on Linux 7.4.0 x86_64 KVM (AMD Ryzen 9 7950X, 4 vCPU, LOCKDEP=y)
creating a BPF_MAP_TYPE_RHASH (key_size=8, value_size=8,
BPF_F_NO_PREALLOC) and inserting 2,000 keys followed by 2,000 lookups:

  Before:
    pid_tgid (pid == tgid): ok=361,  ebusy=1639 (first fail #66),
                            insert=33.16 ms, lookup=5.71 ms (found=361)
    4KB-aligned kptrs:      ok=406,  ebusy=1594 (first fail #68),
                            insert=35.81 ms, lookup=5.21 ms (found=406)

  After:
    pid_tgid (pid == tgid): ok=2000, ebusy=0,
                            insert=11.98 ms, lookup=5.27 ms (found=2000)
    4KB-aligned kptrs:      ok=2000, ebusy=0,
                            insert=8.55 ms,  lookup=5.05 ms (found=2000)

Fixes: 9dcbb5045fe5 ("bpf: Optimize word-sized keys for resizable hashtable")
Signed-off-by: Fedor Truntsev <ftruncev@gmail.com>
---
Changes since v1:
- Resend via b4 to prevent Gmail line-wrapping of diff hunk headers.
---
 kernel/bpf/hashtab.c | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/kernel/bpf/hashtab.c b/kernel/bpf/hashtab.c
index 5b86366b3..fddd12a85 100644
--- a/kernel/bpf/hashtab.c
+++ b/kernel/bpf/hashtab.c
@@ -3026,7 +3026,7 @@ static inline void *rhtab_elem_value(struct rhtab_elem *l, u32 key_size)
 	return l->data + round_up(key_size, 8);
 }
 
-/* Specialize hash function and objcmp for long sized key */
+/* Specialize key_len and obj_cmpfn for long sized key */
 static __always_inline int rhtab_key_cmp_long(struct rhashtable_compare_arg *arg,
 					      const void *ptr)
 {
@@ -3036,18 +3036,10 @@ static __always_inline int rhtab_key_cmp_long(struct rhashtable_compare_arg *arg
 	return key1 != *(const unsigned long *)key2->data;
 }
 
-static __always_inline u32 rhtab_hashfn_long(const void *data, u32 len, u32 seed)
-{
-	u64 k = *(const unsigned long *)data;
-
-	return (u32)(k ^ (k >> 32)) ^ seed;
-}
-
 static const struct rhashtable_params rhtab_params_long = {
 	.head_offset = offsetof(struct rhtab_elem, node),
 	.key_offset  = offsetof(struct rhtab_elem, data),
 	.key_len     = sizeof(long),
-	.hashfn      = rhtab_hashfn_long,
 	.obj_cmpfn   = rhtab_key_cmp_long,
 };
 
@@ -3076,10 +3068,8 @@ static struct bpf_map *rhtab_map_alloc(union bpf_attr *attr)
 	params.nelem_hint = (u32)attr->map_extra;
 	params.automatic_shrinking = true;
 
-	if (rhtab->map.key_size == sizeof(long)) {
-		params.hashfn = rhtab_hashfn_long;
+	if (rhtab->map.key_size == sizeof(long))
 		params.obj_cmpfn = rhtab_key_cmp_long;
-	}
 
 	err = rhashtable_init(&rhtab->ht, &params);
 	if (err)

---
base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
change-id: 20270101-bpf-rhash-fix-8436bb1136b0

Best regards,
-- 
Fedor Truntsev <ftruncev@gmail.com>


