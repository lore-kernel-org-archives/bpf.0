Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798785575;
	b=SGv3i3zw6olqxQIZagffdP8T+h+mqiuTLU53VtwcSzisyYVWR1kL4UbWgiSHEQIhAS0/
	 ukMrjCTqXU3z62MBTYpQeyvG5kj62Nl7n7OheRYFgUqsWckQc3RqxT5vfOMkjRgDkBNcN
	 E7msiJ/mmWHJj+7fUvBR0tLMUQf8DpX7jK7yfTmuRWuG4N0Kbs/2eVWnrfTNVqSXnaHzG
	 aN5yS41kjP0DAOmZ+GgEjRBWwJqkX4kTVrlYp96l0xRRHb8yvtAAqNAe6PyXG+n83CDfZ
	 J/qjpS/c5ffNLOIwuYF1mx2fa7rafgfolu+DEgG/rnSf+2IihZrz9tSrXN842RrgHqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798785575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XEMfcnBy6db7Bgc33ymnV0SHTqloNB8b2gjcWz5P6dU=;
	b=jpKnWUP1zFFoVlrAyOugzBgLGS7DVI6hEPjOmx4DxGZk+NK51MJMkUWiiH93HtdC+CnY
	 90AA4ADB5Kg+PcMeJbpxxupNjv3n7COZEMWguLlVc4KlzlOvMXubn9UUqn/nsqWipO9kC
	 wA9R8eVkT/VgZ4C7RrvZhNpFWqx9jsW0oz2LywgoN743ldGxxkSAMJ3kroMKAJ9zACEEK
	 9lFn6IVtVrRzv5IFyiuTdZW/KMk320Khon7ng/rji7/X0hBqii21AWDI5K4I5ACM6rajr
	 gowD0ZPRDeBDohoGjD2nPmsneHG9cxnSDxUofsnlgayX/uRNqhXCNOz8KmMprpJFqpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eofQiCEJ;
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10FFF606A683
	for <bpf@vger.kernel.org>; Fri,  1 Jan 2027 06:39:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10FFF606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eofQiCEJ
Received: by mail-pj2-f6.google.com with SMTP id 98e67ed59e1d1-3bca033a6aaso1510387a91.1
        for <bpf@vger.kernel.org>; Thu, 31 Dec 2026 22:39:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798785574; x=1799390374; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XEMfcnBy6db7Bgc33ymnV0SHTqloNB8b2gjcWz5P6dU=;
        b=eofQiCEJHGygRYhj3cdiS543CwlYAInt8NTHnS45OlY4+K4z5zoU0IXSQ5+QWCe9nR
         2Hc/Fpz8MqipId1dn7MQN3j/MsTMNbnGCxe2yKx0rePDLX0PvUs1+bnzSLGzyYxxd7fK
         E023SyEECSfOdUNdg+d1t/pP8oKeHPy4e+Msn68c8IW3s6HjYfr8t+pY5yzvV1EDs1B9
         MyXTLvAoW4VkMJiOR8SXx3dG8hgwjcjMtv5Rtqbd+fAyVx6P43e1XC2am1JvBFY0WofK
         quq+2mYvYWnSdGjSTIcAvVlqHZfqFhWu3XpSBr21igJiYwTrCj98IqDf8G3WDxp18iyX
         9v1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798785574; x=1799390374;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XEMfcnBy6db7Bgc33ymnV0SHTqloNB8b2gjcWz5P6dU=;
        b=I0qF6ap2tZlOQjMnC/Q4AfbYENBaNIuiMeIFIjQEV9NhN/OMLr85bQrcWD8cmkxP7C
         Ip7cFv7696HUzXbOMXnC9qq3qHFwyV0Sw+nSYNM7P9TXRhi1/6TLUT/ew+/XGOuOKcCG
         Gvy7Z8EhriE4gaZj1gC5MuncVNaswLnZhH/dvJccnICIex2925MRFL2bApNZzi9QQD9U
         rdh3hhDRxP7FimqbKkO7B4bzP4lxjbsQJttre8y9yvgS30QxIR+UOgIbDltCWzIac8Ov
         TWAeayI3CZ5pLRXigg73UrkGTTu5QybXjRLW4jKsGDcdrwceepBHPqiNfOIRPI4WKMt5
         taWQ==
X-Gm-Message-State: AB4q+uHyqBbujXd4R+RMtOlhNt3SKxX/QaWNVFHIrultKnBjBtWKAruA
	Duy4ApGBBycQzh+Fed6Htaswi+0K6yWjW9H3OOQhlHU2y0nccA+4UkF9sn1T4E0i4C2VSg==
X-Gm-Gg: AZFdTZdY9jaPAgSCVFPQE6qkn8tDqSKeWuIEANepslEj3AGOpQHheHh3RMRe2D3Yrt0
	S84eaoGtOhMZv+j9mjd9UaX/fq3oFeIVen/bphBlm0CatKe4fx7pH3pe0xgncR7vssKY8ybUuA3
	8oDfjsLU9AJyyJYxCq/eb//gG6VpzaUe7UwVoLafJmkBjXJ0S+6Hy8rVQDxQ0RxrfETqajEHdYO
	1ItO4E6hazRBhHqQT8bhBxkmnF4Nh85zLcJbgkp85lsON7mdeQ/6UnE4k6KpxABqM9V6FosQe17
	jjc7W0fmlLD9TJTlkgjtSs8XvgswRAHTZhOAlmMdAsf2LVkOnmuagFV8rj4Vqqzs8bF0zR5JLaP
	yUn9OaiIs6PB667dXEN5PU3cfRhbqaCCf1kBK/tcpt3LAWtv8vFzdFgPLQCWSebvP4FC28aS5/G
	+L3oxkCa8u9p1F60CXlQeWKlIVyWzVLxZ9Nj9VUPnjr/c+wusiKM5fGrgKlw3y9mXoQkG9LL0rh
	I43fD6ETBtSeNcaWisqTLSt1VgfkdgDLhdcokMH65Umz6byhD7FS5tUXgbGvwPayDUK9sJCUzta
	5ucTtGgR0e0PXBvA8S6E/sbb5iQllcM2YmHb/Q7arZMadmddTsJJuG3u2g8=
X-Received: by 2002:a17:90b:2644:b0:3b8:b73b:7333 with SMTP id 98e67ed59e1d1-3bbbb8de833mr24913897a91.54.1798785574174;
        Thu, 31 Dec 2026 22:39:34 -0800 (PST)
Received: from VM-0-12-ubuntu.. ([111.231.166.127])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc3cbbeca6sm37585983a91.0.2026.12.31.22.39.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 22:39:33 -0800 (PST)
From: JT Wang <ewilde1311@gmail.com>
To: bpf@vger.kernel.org
Cc: JT Wang <skyman-wftw@hotmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf v2 2/2] selftests/bpf: Test bpf_throw() in a subprog of an async callback
Date: Fri,  1 Jan 2027 14:39:15 +0800
Message-ID: <20270101063916.3698679-2-ewilde1311@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101063916.3698679-1-ewilde1311@gmail.com>
References: <20270101063916.3698679-1-ewilde1311@gmail.com>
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

From: JT Wang <skyman-wftw@hotmail.com>

A bpf_timer callback of a cgroup_skb/egress program calls a static
subprog that throws 99, which is not a valid return value of the
program. Accept it, also when a recursive subprog makes the call. Reject
it when the main program calls the same subprog.

Without the previous patch the first two are rejected:

  At program exit the register R1 has smin=99 smax=99 should have been in [0, 3]

This patch and its commit message were prepared and tested with AI
assistance; I reviewed the code change, commit message, and test results.

Signed-off-by: JT Wang <skyman-wftw@hotmail.com>
---
 .../selftests/bpf/progs/exceptions_fail.c     | 84 +++++++++++++++++++
 1 file changed, 84 insertions(+)

diff --git a/tools/testing/selftests/bpf/progs/exceptions_fail.c b/tools/testing/selftests/bpf/progs/exceptions_fail.c
index 9481ee977..53086d0e7 100644
--- a/tools/testing/selftests/bpf/progs/exceptions_fail.c
+++ b/tools/testing/selftests/bpf/progs/exceptions_fail.c
@@ -447,4 +447,88 @@ int reject_subprog_throw_irq_lock(void *ctx)
 	return 0;
 }
 
+struct async_throw_timer_elem {
+	struct bpf_timer t;
+};
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, __u32);
+	__type(value, struct async_throw_timer_elem);
+} async_throw_timer_map SEC(".maps");
+
+int async_throw_sink;
+
+static __noinline int throw_99(int x)
+{
+	if (x > 5)
+		bpf_throw(99);
+	async_throw_sink += x;
+	return x;
+}
+
+static __noinline int throw_99_recursive(int n)
+{
+	int r;
+
+	if (n <= 0)
+		return 0;
+	throw_99(n);
+	r = throw_99_recursive(n - 1);
+	barrier_var(r);
+	async_throw_sink += r;
+	return r ^ n;
+}
+
+static int throw_99_timer_cb(void *map, int *key, struct bpf_timer *timer)
+{
+	throw_99(bpf_get_prandom_u32());
+	return 0;
+}
+
+static int throw_99_recursive_timer_cb(void *map, int *key, struct bpf_timer *timer)
+{
+	throw_99_recursive(bpf_get_prandom_u32());
+	return 0;
+}
+
+SEC("?cgroup_skb/egress")
+__success
+int async_cb_subprog_throw(struct __sk_buff *skb)
+{
+	struct async_throw_timer_elem *v;
+
+	v = bpf_map_lookup_elem(&async_throw_timer_map, &(__u32){0});
+	if (v)
+		bpf_timer_set_callback(&v->t, throw_99_timer_cb);
+	return 1;
+}
+
+SEC("?cgroup_skb/egress")
+__success
+int async_cb_recursive_subprog_throw(struct __sk_buff *skb)
+{
+	struct async_throw_timer_elem *v;
+
+	v = bpf_map_lookup_elem(&async_throw_timer_map, &(__u32){0});
+	if (v)
+		bpf_timer_set_callback(&v->t, throw_99_recursive_timer_cb);
+	return 1;
+}
+
+/* the value is checked when the main program calls the same subprog */
+SEC("?cgroup_skb/egress")
+__failure __msg("At program exit the register R1 has smin=99 smax=99 should have been in [0, 3]")
+int reject_async_cb_and_main_subprog_throw(struct __sk_buff *skb)
+{
+	struct async_throw_timer_elem *v;
+
+	v = bpf_map_lookup_elem(&async_throw_timer_map, &(__u32){0});
+	if (v)
+		bpf_timer_set_callback(&v->t, throw_99_timer_cb);
+	throw_99(bpf_get_prandom_u32());
+	return 1;
+}
+
 char _license[] SEC("license") = "GPL";
-- 
2.53.0

