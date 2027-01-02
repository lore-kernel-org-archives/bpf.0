Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798864782;
	b=UwFO0/9Bz3ghe5mCP9lmfXbL+Iz70sy9y3ugpFcOVOGi0rRGDzArACu93WdfLNu+upBx
	 0rsytWdQUFr2VkK9AwEuU7FD0yDvnFdmIgVwXrnSuwipa9R1UO4e+gRsbHzW6yJbV4IO7
	 s85vvkwMdRnYoFVL3K19xKLVgOCGPNjojYo2j5y1XnYx8HWrxTpp2yqoebqy+Jx6cP9vG
	 zw0B+4m/0sbRsOIGxFJWP8bzT+LsW+23Blet98ojo/qBClpwpkDBjnjk8F1vsF51Aa+Sw
	 9yikq+9SQJYcQUqusmJsF8EWCIifN08uJc4vJ9DpkYCMwruYwcA1Ly0E9cBWxqoUY2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798864782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3Yp6+H1qZQRTngMmNa1sDp7+tbHhVSgrKaZLTkuxoJo=;
	b=JtmJRphYMpFbW4X3KC8l5JJ1VfAjJGGwPlQfxAt5AGIhYdBSCl4AkTxuqi2j/RRdFSdE
	 da9NP6Bz+mSQWitoygZjvC4sbj6FADf3QU2CJoU4lWvAgy+apSLiMt/coi0BZp6MshTDL
	 VsJd3MEHd2jotENFo5Yjv98Ww8MmWHXaM9C1Td60JwC0EdhMfaM4MT9IUBlQphnc+haZy
	 iQoYxRVwLhsZ7WFALMpYshUPeQTwlDJp6wFBEV9w3HSGakDIEABTcqwP90kBKLqyjEOB1
	 R8DsL+Jrb+k9aH6i7U+jQUfHfane6+2tl5KxBjajQ4EHU0xuWCvaWPspTID4mv8k2Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SnZH5+Ed;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D14A7606A683
	for <bpf@vger.kernel.org>; Sat,  2 Jan 2027 04:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D14A7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SnZH5+Ed
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38af265f23cso20370312eec.1
        for <bpf@vger.kernel.org>; Fri, 01 Jan 2027 20:39:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798864781; x=1799469581; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Yp6+H1qZQRTngMmNa1sDp7+tbHhVSgrKaZLTkuxoJo=;
        b=SnZH5+EdO9fNK+uxO34oxLvlVcZkcXPLPN3P0/2Gi+xUBYsxV+6O23OnC6ruQ0iEIc
         yzKYYYvrelB9N0R0LWM5szTu1ZWQZYjKEdoh2NmPVS4iudm1K73EQQa5VeuPHCNdF3yT
         wL2UoP7NoXFNq6KN2LY5PNbjoz70howKEN04OsV6ECiyoKyUDNmR46/cgOEVpUD9WhHG
         jquITU7KxbvtZY1vvE2+phmiTUh5/SB0ZcvgC+rSErBZQHlRgQAwDFdcMpBPksBN/VSK
         Z106T224K7f8vZs88tOvVVWutL7QXmWBykYHde4hZZuQmo8QnVtFqXrgU27PlRHkKsAA
         aptQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798864781; x=1799469581;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3Yp6+H1qZQRTngMmNa1sDp7+tbHhVSgrKaZLTkuxoJo=;
        b=TfPX7IFmH7fox+TPwYWoELBJtrFcSqTwQmakywThjZcG1JJbiRfnPNzx1xeHxxRRDY
         XvcPtYxj04zUi+1lIRo7D4MrDMKeQzuKcMmazclFE9spJOfs4YEf0jUsphc3U1/re9Ga
         pdA96aP0Ez81HzWZmq10/yu/luMf7EO8/tnksp+y5aAKVTXeMxR3rJiM7O/KvVNENZqW
         ohXHUVM+DuENctHcptny4uv3w5OeW+dhviTlnjsn0EGRP16wQJYsstBlsbVfP+9imjTv
         y0eYRyJpVyrco5Xc+SRF5EDyo6VfbNnoFsMU8+wvF3I7HjAfUlFYQ76TrNdBXx7zUSfX
         Epaw==
X-Forwarded-Encrypted: i=1; AL+hErFEeORRDPp4FNfQ0s0h1zO/5WWc25FOxHJi4jG3qT+BZdF17knDXrCq6D8a1bKQ+Hqryrw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3b6y789g52oDiZBsOGHDHJUze/W9vRdf016v9JiCWt6lovcaQ
	B4jY51vrRV+96m+Mrgrhq2nEUBF1Sbnvl0T3oZ5jkn4Moo9SUjc+bghb
X-Gm-Gg: AZFdTZfBBqFZTXTIvJVbdy8/HCfzUuz6+LOAGvHNObhBYWE6MHY6oGU1ZIIGqKE0zS+
	PsoAZwAXqJK1rA/p5RhDu33gk2WiIcpQF0lHVPyfiptrghiQmG58fEdItDxbZRWmHp5S8NJz/ib
	0bATYPCYpN2ciOcGfArjwfwW1iDG0v9aoDMGSPkceAWFKlrJxIkZ8s/KEXGiaMsXhVgkfQ3E4Kp
	qbmZAeoV5fr/QcfQDfEUx1NUI39up+lfxrwQsSsAzSXSOJXhE5NVqXm0uHAXq5CuGw9+uw0XaTP
	4he/oJswRaKA5lzvwqGsoxYcsoZTdbX8cpIORczezI9S88KQ5/p/88a1ad5ai6c6oZlqRY8YkFB
	yY35JPUJKkJiQlVy6Bz7k2i4qFV0zVOyUKZbkjMdDNhZN40kMJ7PoiQmXprXJPRxyH+9JB8xbil
	9CECu+44MST4UqctyQJIHPO8MrboIzqGloLnUype+cB4+ELZlKxknI7Pdrw/olf+GflLXoSRlIc
	JobDJLZ2mjVQTV/tR3cJpMZrFXKobsCldSRpbKteCwskTsPJRIDMizMXWtlGXwr6tMfkx2Cs9Yw
	d5zhV/Vid5Zp9sJtG6DhVO4H8Z3w26jogkQo4+CQ3OumICnQQAYAMR8cDPUnd7yyDp/EQ84zVRx
	hzvL/yA4eZTq9RhU9v93teWclj4A=
X-Received: by 2002:a05:693c:37cb:b0:38d:6a0e:32d4 with SMTP id 5a478bee46e88-38d6a0e3492mr18294371eec.31.1798864780882;
        Fri, 01 Jan 2027 20:39:40 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm67648468eec.18.2027.01.01.20.39.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 20:39:40 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: John Fastabend <john.fastabend@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Shuah Khan <shuah@kernel.org>,
	Joanne Koong <joannelkoong@gmail.com>,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH bpf 2/2] selftests/bpf: Test buffer types passed to bpf_dynptr_slice(_rdwr)()
Date: Sat,  2 Jan 2027 12:39:18 +0800
Message-Id: <20270102043918.65126-3-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
In-Reply-To: <20270102043918.65126-1-fanjingbo1@gmail.com>
References: <20270102043918.65126-1-fanjingbo1@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add load-time verifier selftests in progs/dynptr_fail.c covering
fallback buffer validation for bpf_dynptr_slice() and
bpf_dynptr_slice_rdwr():

- Reject ringbuf reservations passed to bpf_dynptr_slice(),
  bpf_dynptr_slice_rdwr(), and file dynptr slices.
- Reject data slices from a ringbuf dynptr or another skb dynptr whose
  lifetime does not match the target dynptr.
- Reject bpf_obj_new() allocations passed as a slice buffer.
- Accept map values, chained slices of the same dynptr, and direct
  packet pointers for packet dynptrs.

Compiled dynptr_fail.bpf.o with clang -Wall -Werror
-Wno-compare-distinct-pointer-types and ran all 126 dynptr_fail
subtests via test_loader.c in QEMU on bpf/bpf (204d9a62039b): before
patch 1, all 6 new negative tests unexpectedly load (120/126 pass);
after patch 1, all 126/126 pass.

Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
 .../testing/selftests/bpf/progs/dynptr_fail.c | 205 ++++++++++++++++++
 1 file changed, 205 insertions(+)

diff --git a/tools/testing/selftests/bpf/progs/dynptr_fail.c b/tools/testing/selftests/bpf/progs/dynptr_fail.c
index 186be986d..1f85eed07 100644
--- a/tools/testing/selftests/bpf/progs/dynptr_fail.c
+++ b/tools/testing/selftests/bpf/progs/dynptr_fail.c
@@ -7,6 +7,7 @@
 #include <linux/bpf.h>
 #include <bpf/bpf_helpers.h>
 #include <bpf/bpf_tracing.h>
+#include <bpf/bpf_core_read.h>
 #include <linux/if_ether.h>
 #include "bpf_misc.h"
 #include "bpf_kfuncs.h"
@@ -1559,6 +1560,210 @@ int slice_buf_dynptr_arg(struct __sk_buff *skb)
 	return slice_buf_global(&ptr);
 }
 
+struct slice_buf_obj {
+	__u64 data;
+};
+
+int bpf_dynptr_file_discard(struct bpf_dynptr *ptr) __weak __ksym;
+void *bpf_obj_new_impl(__u64 local_type_id, void *meta) __weak __ksym;
+void bpf_obj_drop_impl(void *kptr, void *meta) __weak __ksym;
+
+/* A ringbuf reservation cannot be passed as a dynptr slice fallback buffer */
+SEC("?tc")
+__failure __msg("R3 type=ringbuf_mem is not allowed as dynptr slice buffer")
+int slice_buf_ringbuf(struct __sk_buff *skb)
+{
+	struct bpf_dynptr ptr;
+	__u64 *rb, *p;
+
+	rb = bpf_ringbuf_reserve(&ringbuf, sizeof(*rb), 0);
+	if (!rb)
+		return SK_DROP;
+
+	bpf_dynptr_from_skb(skb, 0, &ptr);
+	p = bpf_dynptr_slice(&ptr, 0, rb, sizeof(*rb));
+	if (p)
+		val = *p;
+	bpf_ringbuf_discard(rb, 0);
+	return SK_PASS;
+}
+
+SEC("?tc")
+__failure __msg("R3 type=ringbuf_mem is not allowed as dynptr slice buffer")
+int slice_buf_ringbuf_rdwr(struct __sk_buff *skb)
+{
+	struct bpf_dynptr ptr;
+	__u64 *rb, *p;
+
+	rb = bpf_ringbuf_reserve(&ringbuf, sizeof(*rb), 0);
+	if (!rb)
+		return SK_DROP;
+
+	bpf_dynptr_from_skb(skb, 0, &ptr);
+	p = bpf_dynptr_slice_rdwr(&ptr, 0, rb, sizeof(*rb));
+	if (p)
+		*p = 1;
+	bpf_ringbuf_discard(rb, 0);
+	return SK_PASS;
+}
+
+/* A data slice from a ringbuf dynptr cannot be used as a slice buffer for another dynptr */
+SEC("?tc")
+__failure __msg("R3 lifetime does not match dynptr for slice buffer")
+int slice_buf_ringbuf_dynptr(struct __sk_buff *skb)
+{
+	struct bpf_dynptr skb_ptr, rb_ptr;
+	__u64 *rb_data, *p;
+
+	if (bpf_ringbuf_reserve_dynptr(&ringbuf, sizeof(*rb_data), 0, &rb_ptr)) {
+		bpf_ringbuf_discard_dynptr(&rb_ptr, 0);
+		return SK_DROP;
+	}
+
+	rb_data = bpf_dynptr_data(&rb_ptr, 0, sizeof(*rb_data));
+	if (!rb_data) {
+		bpf_ringbuf_discard_dynptr(&rb_ptr, 0);
+		return SK_DROP;
+	}
+
+	bpf_dynptr_from_skb(skb, 0, &skb_ptr);
+	p = bpf_dynptr_slice_rdwr(&skb_ptr, 0, rb_data, sizeof(*rb_data));
+	if (p)
+		*p = 1;
+	bpf_ringbuf_discard_dynptr(&rb_ptr, 0);
+	return SK_PASS;
+}
+
+/* A slice from one skb dynptr cannot be used as the buffer for a different skb dynptr */
+SEC("?tc")
+__failure __msg("R3 lifetime does not match dynptr for slice buffer")
+int slice_buf_other_dynptr(struct __sk_buff *skb)
+{
+	struct bpf_dynptr ptr1, ptr2;
+	__u64 buf = 0, *s1, *s2;
+
+	bpf_dynptr_from_skb(skb, 0, &ptr1);
+	bpf_dynptr_from_skb(skb, 0, &ptr2);
+
+	s1 = bpf_dynptr_slice_rdwr(&ptr1, 0, &buf, sizeof(buf));
+	if (!s1)
+		return SK_DROP;
+
+	s2 = bpf_dynptr_slice_rdwr(&ptr2, 0, s1, sizeof(buf));
+	if (!s2)
+		return SK_DROP;
+
+	*s2 = 1;
+	return SK_PASS;
+}
+
+/* A bpf_obj_new() allocation cannot be passed as a dynptr slice fallback buffer */
+SEC("?tc")
+__failure __msg("R3 type=ptr_ is not allowed as dynptr slice buffer")
+int slice_buf_alloc_obj(struct __sk_buff *skb)
+{
+	struct slice_buf_obj *obj;
+	struct bpf_dynptr ptr;
+	__u64 *p;
+
+	obj = bpf_obj_new_impl(bpf_core_type_id_local(struct slice_buf_obj), NULL);
+	if (!obj)
+		return SK_DROP;
+
+	bpf_dynptr_from_skb(skb, 0, &ptr);
+	p = bpf_dynptr_slice_rdwr(&ptr, 0, obj, sizeof(*obj));
+	if (p)
+		*p = 1;
+	bpf_obj_drop_impl(obj, NULL);
+	return SK_PASS;
+}
+
+/* A file dynptr slice also rejects ringbuf memory as its fallback buffer */
+SEC("?lsm.s/file_open")
+__failure __msg("R3 type=ringbuf_mem is not allowed as dynptr slice buffer")
+int BPF_PROG(slice_buf_file_ringbuf, struct file *file)
+{
+	struct bpf_dynptr ptr;
+	__u64 *rb, *p;
+
+	rb = bpf_ringbuf_reserve(&ringbuf, sizeof(*rb), 0);
+	if (!rb)
+		return 0;
+
+	bpf_dynptr_from_file(file, 0, &ptr);
+	p = bpf_dynptr_slice(&ptr, 0, rb, sizeof(*rb));
+	if (p)
+		val = *p;
+	bpf_ringbuf_discard(rb, 0);
+	bpf_dynptr_file_discard(&ptr);
+	return 0;
+}
+
+/* A map value is allowed as a dynptr slice fallback buffer */
+SEC("?tc")
+__success
+int slice_buf_map_value(struct __sk_buff *skb)
+{
+	struct bpf_dynptr ptr;
+	__u32 key = 0;
+	__u64 *map_val, *p;
+
+	map_val = bpf_map_lookup_elem(&array_map4, &key);
+	if (!map_val)
+		return SK_DROP;
+
+	bpf_dynptr_from_skb(skb, 0, &ptr);
+	p = bpf_dynptr_slice_rdwr(&ptr, 0, map_val, sizeof(*map_val));
+	if (!p)
+		return SK_DROP;
+
+	*p = 1;
+	return SK_PASS;
+}
+
+/* Chaining slices of the same dynptr is allowed */
+SEC("?tc")
+__success
+int slice_buf_same_dynptr(struct __sk_buff *skb)
+{
+	struct bpf_dynptr ptr;
+	__u64 buf = 0, *s1, *s2;
+
+	bpf_dynptr_from_skb(skb, 0, &ptr);
+	s1 = bpf_dynptr_slice_rdwr(&ptr, 0, &buf, sizeof(buf));
+	if (!s1)
+		return SK_DROP;
+
+	s2 = bpf_dynptr_slice_rdwr(&ptr, 0, s1, sizeof(buf));
+	if (!s2)
+		return SK_DROP;
+
+	*s2 = 1;
+	return SK_PASS;
+}
+
+/* A direct packet pointer is allowed as a slice buffer for a packet dynptr */
+SEC("?tc")
+__success
+int slice_buf_pkt(struct __sk_buff *skb)
+{
+	void *data = (void *)(long)skb->data;
+	void *data_end = (void *)(long)skb->data_end;
+	struct bpf_dynptr ptr;
+	__u64 *p;
+
+	if (data + sizeof(*p) > data_end)
+		return SK_PASS;
+
+	bpf_dynptr_from_skb(skb, 0, &ptr);
+	p = bpf_dynptr_slice(&ptr, 0, data, sizeof(*p));
+	if (!p)
+		return SK_DROP;
+
+	val = *p;
+	return SK_PASS;
+}
+
 /* Read-only skb data slice is invalidated on write to skb metadata */
 SEC("?tc")
 __failure __msg("invalid mem access 'scalar'")
-- 
2.53.0

