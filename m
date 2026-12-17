Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478795;
	b=fyoZAIOETvxDQQMBrmkKfKfO/ho5AyPD9Zo2CWSrEaQNmR7BnEMip6AdZYoESrDyRFsC
	 hyJ0H52YKs+5wEmZBgjQxr6XI88y+3kLSrppeQvKvycM3bcp4zmt4+cGxGLRAKIG38mD6
	 bcZq5k0xKegm2l2iI4jA8lDVYOs2rpHdIwdX8nP4VqSrK5DGanIc1I3N70Ajh2yMO4xNi
	 obKi6BRLbjcthrxlPRcrZiSoU/cBTecWF0UANlHndAcYqNrZ5RUHzWRTah72NRaS+dEBp
	 vHqK0Smjfjk/AtQZCyS4ZN5pGgPGeJx8PvP/uih49cbx0mHe9qdrHb9C1OfbVZb55TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=r4QcIqrkH96VvSDuVVLohkoSlKWuxv1M2C/v2MHwaak=;
	b=qogg1c6pPQpTwzBzGtxNei9vP+8Wur5piuAzEA3vT+vBqywJhzYB1xJEJO+kR54nj65m
	 AsE3wupKzhMgCnwiFNikbJN0uw8NJ6G6IynUGkm5KZiz4rqOzMIopOLYgutHhQCdeAhJp
	 Lnd84XtLCMNQllwMUgj4fZdT1l6TWaf5s9+iiv14xHz4BCzlba0sbPVXVKOafy1JDheVw
	 JXtAS8MAeDap8Y6U+FXqtHeZUMrXyuIjwSzgkgwmZmJ41IaX0aiQLCx1YH87qcIkVk0Pr
	 d77ElrxE5PVECZ9ZxEz71eiBJM90mLdIKaJphBAP81YNF7DqusyK/jtgqJNHEbbvebg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Xc/hFUOA";
	arc=none smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ADAB606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 03:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ADAB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xc/hFUOA
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f04986986aso76192e0c.2
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 19:39:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797478793; x=1798083593; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r4QcIqrkH96VvSDuVVLohkoSlKWuxv1M2C/v2MHwaak=;
        b=Xc/hFUOAg7anxZHAq0vPEUnovTYIacyye+FcOHX4ijE8ng1UZSRhReQd7k8en0n5yE
         ZDu+YRAKtCKmkkMlHPoUTM5jlaA3sFtZ0/embPFfTgDIdpabN2CI8yC7UCSL9IJaL9CX
         +riei7rFO2ZutjPsPF3w0c1wIGPpJKtsXDOEtLHmdLmNQI5BW4c2DO1u6rxSehSvP9Cg
         zQnG3QeI5LVwPGXtHC7xV8DxSjTdCZhsQCWxSRa0EfiGklSf5TQPU2+tFNtuMM+0AJji
         S/TG5gboKFYbIEx8Veqpm4tBYpQE8y9RMuHWIUG8YzgJUbfbxeh8WBpJCUPEiu4wS/Pp
         LZ6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478793; x=1798083593;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r4QcIqrkH96VvSDuVVLohkoSlKWuxv1M2C/v2MHwaak=;
        b=RnJL5X4yKHtznLgJg3b7cpAn0jY3jCabPHdTiRM/QYDPAiwfBQuRK3eUuAb6pBKIWj
         ZZTgE9SVFRdevOz8FniGMuHx5EyQilOt3/UY6pIifVJWoZc1L2icVlJ2pPxWbHHGNRbS
         QeO1t+Z2MZuW0qdq4DC/JuDpKBlpzy4snIKOlKyfwo2jh0KhFx3AyfxlHqGKXsU6Prlr
         bkVB7IsdZfyAoLbkhk9rsYQke0ZBuXk0QAkUSJs6s+io42D1Va0pQW41K+hpPkdHPPw3
         GYurTwh2vogPVgPARNy2qnkTZdJu1AFb0KhokCVfCFCa3RHyTuKuP9LkWYf00VB22JCQ
         s+7Q==
X-Forwarded-Encrypted: i=1; AL+hErH5uSi71rNTB/a8WedwNYOf6fnHWYpmWTBJ/mSq6r7vz+OYHVLzSo6wUM31Mr/2ylG9sQA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVO56MwhpNmHa40/YnfS/L2StcmXH/f2n3RIevwZIfFUWZlMAW
	I0jqCMoekgNqsc8rhNGVYPI9MjJYMjzybWvIf2u/BiPQg1Bv4LtZmIde
X-Gm-Gg: AZFdTZfZYWoQQuO5SDRiLMwveLY350eZYeJn1i/w4YNgE+SJS8egHz30aosN71nHJaj
	v508cqWJTuu77oYRM9PsU1NeTZRf8Fq74SfiHjX8uHt1dQcERWXt/LtSU0WnjdZIGWw3otm9PDC
	zpwuo3f7nz5181EmLk4BjZupDrtlDLC1J3okD7D9k/uCQps2jgYjvSidZWGvuDkvLxvCrw+B1W/
	Y/CLNmtIFivFjPQh7kfNGKtscG5Rg3c0UPnTaDupujPTKjJ4U7Ei3HzSZZ6+SrCKQxuk4o+MLoK
	bDBzb4XomiuN8Jsc/cbG9e4LgJHp7IeJ/MjugtltjbnvQazZoILFillIZGIV+OBA1xmkFRKMuFv
	p5JVhbLeF3AUF6ArOi5SvcmylPzaPyxy7IQ7S3IrYD0M6mwrICvgmWDMSVHFb+sro9DfV5zthAB
	OYAXQwBeXZqomaOROsOSfZlFPY5aNTC6a7Mv1I/bLhmhjzOubM6VF7+DEV0ePBgQq0xZPv+Mf7j
	EY+V5YuLG6UNiByPb3Fa0YunE0BH2NGpQ8Wf2qp/nNHVC/1+NxFAIKXM8zIa56OONFoFuhK7aGg
	pcJ0HxPa01G3inGhoy/shNaSE6AlLDQu100mv0UOOpZVV8676XYzoqhQH3H9uwQ94xjcqGJfmz4
	DbqoDyo/d/hK28XlWakCJuTnmklYlHWQ18N/79zIVXz2jyDYRdIMOeMcwzFhn8WKABqJXOl0hs4
	7+
X-Received: by 2002:a05:6122:80a1:b0:5f1:7ddb:bee6 with SMTP id 71dfb90a1353d-5f1bfb4b92bmr133565e0c.13.1797478793177;
        Wed, 16 Dec 2026 19:39:53 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1ab0e5c5dsm1457081e0c.6.2026.12.16.19.39.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:39:52 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 19:39:50 -0800
Message-Id: <DNMP1WNCSEFE.1BKXS031PQJPO@gmail.com>
Cc: "Mykyta Yatsenko" <yatsenko@meta.com>
Subject: Re: [PATCH bpf-next v2 0/4] libbpf: Fix feature detection with a
 narrow BPF token
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Mykyta Yatsenko" <mykyta.yatsenko5@gmail.com>, <bpf@vger.kernel.org>,
 <andrii@kernel.org>, <daniel@iogearbox.net>, <kernel-team@meta.com>,
 <eddyz87@gmail.com>
In-Reply-To: <20261216-token_narrow-v2-0-fdee7a31c2ae@meta.com>
References: <20261216-token_narrow-v2-0-fdee7a31c2ae@meta.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 16, 2026 at 04:21 AM Mykyta Yatsenko <mykyta.yatsenko5@gmail.com> wrote:
> Patch 1 adds per-CPU data, fd_array and arena features to enum
> bpf_features of the kernel BTF. With patch 2, libbpf does not probe the
> features that are older than BPF tokens. With patch 3, libbpf looks for
> a feature in enum bpf_features if its probe fails with -EPERM. Patch 4
> adds selftests.

Patch 3 is quite heavy, and it helps only the kernels with patch 1.
7.3 and 7.4 have per-CPU data, but skb_percpu from patch 4 still
doesn't load there:

  feat_probe_token(FEAT_PERCPU_DATA)
    probe_kern_percpu_data()     token denies SOCKET_FILTER, -EPERM
    feat_in_kern_enum()          no BPF_FEAT_PERCPU_DATA in BTF, false
  map->autocreate = false        no .percpu

can we drop the enum ?

For fd_array_cnt -EPERM is the answer. bpf_prog_load() in the kernel
checks the attr before the token:

  CHECK_ATTR(BPF_PROG_LOAD)      unknown fd_array_cnt, -EINVAL
  bpf_token_capable()            known fd_array_cnt, -EPERM

Per-CPU data doesn't need a probe prog. array_map_check_btf() takes
DATASEC for PERCPU_ARRAY only since
commit 6e61f4f8b043 ("bpf: Introduce global percpu data").

The first kernel where libbpf finds the feature after -EPERM:

  feature                      added in  series  diff below
  ---------------------------  --------  ------  ----------
  FEAT_FD_ARRAY_CNT            6.14      7.5     6.14
  FEAT_PERCPU_DATA             7.3       7.5     7.3
  FEAT_LDIMM64_FULL_RANGE_OFF  7.0       7.5     none
  FEAT_EXCL_MAP_FD_ARRAY_CNT   7.4       7.5     none

libbpf has a fallback for the last two.
Like the enum, the map probe doesn't check the JIT.

Then no need for the kernel change, kern_enum, feat_in_kern_enum()
and its cache. Pls respin patches 2 and 4 with something like below.
I compiled it, but didn't run it:

diff --git a/tools/lib/bpf/features.c b/tools/lib/bpf/features.c
index adb5d2e..20f2856 100644
--- a/tools/lib/bpf/features.c
+++ b/tools/lib/bpf/features.c
@@ -111,6 +111,9 @@ static int probe_kern_fd_array_cnt(int token_fd)
 	prog_opts.fd_array = &map;
 	ret = bpf_prog_load(BPF_PROG_TYPE_SOCKET_FILTER, NULL, "GPL", insns, insn_cnt, &prog_opts);
 	close(map);
+	/* The kernel rejects an unknown attribute before it checks the token */
+	if (token_fd && ret == -EPERM)
+		return 1;
 	return probe_fd(ret);
 }
 
@@ -696,6 +699,27 @@ static int probe_bpf_syscall_common_attrs(int token_fd)
 	return probe_sys_bpf_ext();
 }
 
+/* PERCPU_ARRAY takes DATASEC as the value only in a kernel with percpu data */
+static int probe_percpu_datasec(struct bpf_map_create_opts *opts)
+{
+	static const char strs[] = "\0.percpu";
+	__u32 types[] = {
+		BTF_TYPE_ENC(1, BTF_INFO_ENC(BTF_KIND_DATASEC, 0, 0), 8),
+	};
+	int btf_fd, map;
+
+	btf_fd = libbpf__load_raw_btf((char *)types, sizeof(types),
+				      strs, sizeof(strs), opts->token_fd);
+	if (btf_fd < 0)
+		return 0;
+
+	opts->btf_fd = btf_fd;
+	opts->btf_value_type_id = 1;
+	map = bpf_map_create(BPF_MAP_TYPE_PERCPU_ARRAY, "libbpf_percpu", sizeof(int), 8, 1, opts);
+	close(btf_fd);
+	return probe_fd(map);
+}
+
 static int probe_kern_percpu_data(int token_fd)
 {
 	struct bpf_insn insns[] = {
@@ -725,6 +749,8 @@ static int probe_kern_percpu_data(int token_fd)
 
 	ret = bpf_prog_load(BPF_PROG_TYPE_SOCKET_FILTER, NULL, "GPL", insns, insn_cnt, &prog_opts);
 	close(map);
+	if (token_fd && ret == -EPERM)
+		return probe_percpu_datasec(&map_opts);
 	return probe_fd(ret);
 }
 

pw-bot: cr
